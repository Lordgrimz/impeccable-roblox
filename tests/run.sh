#!/usr/bin/env bash
# Tests for ui-check.sh and ui-check-hook.sh. Run from anywhere: bash tests/run.sh
# Prints one line per failed check and a summary line. Exits 1 when any check fails.
set -u

tests_dir=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$tests_dir/.." && pwd)
scripts="$repo/plugin/skills/impeccable-roblox/scripts"
check="$scripts/ui-check.sh"
hook="$scripts/ui-check-hook.sh"
fixtures="$tests_dir/fixtures"
# Run the scripts with the same bash that runs this file (CI runs macOS /bin/bash 3.2).
sh="${BASH:-bash}"

passed=0
failed=0
out=""
err=""
status=0
scratch=$(mktemp -d 2>/dev/null || mktemp -d -t ui-check)
trap 'rm -rf "$scratch"' EXIT

# run DIR CMD...: runs CMD in DIR, keeps stdout, stderr and the exit status.
run() {
	local dir=$1
	shift
	(cd "$dir" && "$@") >"$scratch/out" 2>"$scratch/err"
	status=$?
	out=$(cat "$scratch/out")
	err=$(cat "$scratch/err")
}

# run_hook DIR JSON [ENV=VALUE]: feeds JSON to the hook on stdin.
run_hook() {
	local dir=$1 json=$2
	shift 2
	(cd "$dir" && printf '%s' "$json" | env "$@" "$sh" "$hook") >"$scratch/out" 2>"$scratch/err"
	status=$?
	out=$(cat "$scratch/out")
	err=$(cat "$scratch/err")
}

pass() { passed=$((passed + 1)); }
fail() {
	failed=$((failed + 1))
	echo "FAIL: $1"
	[ -n "$out" ] && printf '  stdout: %s\n' "$out"
	[ -n "$err" ] && printf '  stderr: %s\n' "$err"
}

expect_status() { # NAME WANT
	if [ "$status" -eq "$2" ]; then pass; else fail "$1: exit $status, want $2"; fi
}
expect_out_has() { # NAME TEXT
	case "$out" in *"$2"*) pass ;; *) fail "$1: stdout lacks: $2" ;; esac
}
expect_out_lacks() { # NAME TEXT
	case "$out" in *"$2"*) fail "$1: stdout has: $2" ;; *) pass ;; esac
}
expect_err_has() { # NAME TEXT
	case "$err" in *"$2"*) pass ;; *) fail "$1: stderr lacks: $2" ;; esac
}
expect_out_empty() { # NAME
	if [ -z "$out" ]; then pass; else fail "$1: stdout not empty"; fi
}
expect_err_empty() { # NAME
	if [ -z "$err" ]; then pass; else fail "$1: stderr not empty"; fi
}

# json_path PATH: a path as Claude Code writes it in hook JSON (Windows form on Git Bash).
json_path() {
	local p=$1
	if command -v cygpath >/dev/null 2>&1; then
		p=$(cygpath -w "$p" | sed 's#\\#\\\\#g')
	fi
	printf '%s' "$p"
}
hook_json() { # FILE CWD
	printf '{"session_id":"t","hook_event_name":"PostToolUse","tool_name":"Edit","tool_input":{"file_path":"%s","old_string":"a","new_string":"b"},"tool_response":{"filePath":"x"},"cwd":"%s"}' \
		"$(json_path "$1")" "$(json_path "$2")"
}

# --- Rules and allow comments -------------------------------------------------------------

run "$fixtures/rules" "$sh" "$check" Rules.luau
expect_status "rules: findings exit" 1
if [ "$out" = "$(cat "$fixtures/rules/expected.txt")" ]; then pass; else
	fail "rules: output differs from expected.txt"
	printf '%s\n' "$out" | diff - "$fixtures/rules/expected.txt"
fi
for rule in legacy-font text-scaled raw-color rich-color touch-enabled text-stroke border-pixel legacy-wait; do
	case "$out" in *": $rule: "*) pass ;; *) fail "rules: no $rule finding" ;; esac
done
expect_err_has "rules: summary on stderr" "ui-check: 11 finding(s)"
expect_out_lacks "rules: markup built with ToHex and .. is fine" "Rules.luau:37:"
expect_out_lacks "rules: markup built with ToHex in a template string is fine" "Rules.luau:38:"
expect_out_lacks "rules: same-line allow" "Rules.luau:22:"
expect_out_lacks "rules: line-above allow" "Rules.luau:25:"
expect_out_lacks "rules: comma allow" "Rules.luau:27:"
expect_out_has "rules: allow for another rule does not cover" "Rules.luau:29: legacy-wait:"
expect_out_has "rules: allow does not reach past a blank line" "Rules.luau:33: touch-enabled:"
expect_out_lacks "rules: BorderSizePixel = 0 is fine" "Rules.luau:15:"
expect_out_lacks "rules: task.wait is fine" "Rules.luau:16:"
expect_out_lacks "rules: CFrame.new is fine" "Rules.luau:17:"
expect_out_lacks "rules: comment lines are skipped" "Rules.luau:18:"
expect_out_lacks "rules: trailing comments are skipped" "Rules.luau:19:"

run "$fixtures/rules" "$sh" "$check" Clean.luau
expect_status "clean file exit" 0
expect_out_empty "clean file output"
expect_err_has "clean file summary" "ui-check: clean"

run "$fixtures/rules" "$sh" "$check" ./Rules.luau
expect_out_has "./ prefix is dropped from paths" "Rules.luau:6: legacy-font:"
expect_out_lacks "./ prefix is dropped from paths (no ./)" "./Rules.luau"

# --- --theme --------------------------------------------------------------------------------

run "$fixtures/rules" "$sh" "$check" --theme Rules.luau Rules.luau
expect_status "--theme: other findings remain" 1
expect_out_lacks "--theme: raw-color exempt in theme" "raw-color"
expect_out_lacks "--theme: rich-color exempt in theme" "rich-color"
run "$fixtures/rules" "$sh" "$check" --theme Clean.luau --theme ./Rules.luau Rules.luau
expect_out_lacks "--theme repeated: matches ./ spelling" "raw-color"
run "$fixtures/rules" "$sh" "$check" --theme=Clean.luau Rules.luau
expect_out_has "--theme: other files still flagged" "Rules.luau:8: raw-color:"
expect_out_has "--theme: message names the theme" "(Clean.luau)"

# --- No-config default --------------------------------------------------------------------

run "$fixtures/default" "$sh" "$check"
expect_status "default: findings exit" 1
expect_out_has "default: scans src for UI files" "src/client/UI/Hud.luau:6: legacy-font:"
expect_out_has "default: raw color in a UI file" "src/client/UI/Hud.luau:7: raw-color:"
expect_out_lacks "default: Theme.luau exempt from raw-color" "Theme.luau"
expect_out_lacks "default: skips spec files" "Hud.spec.luau"
expect_out_lacks "default: skips Packages" "Packages"
expect_out_lacks "default: skips non-UI files" "Rounds.luau"

run "$fixtures/default/src/server" "$sh" "$check"
expect_status "default: no src/ scans . and finds no UI" 0

run "$fixtures/default" "$sh" "$check" src/server
expect_status "explicit folder: no UI filter" 1
expect_out_has "explicit folder: flags server file" "src/server/Rounds.luau:4: legacy-wait:"

run "$fixtures/default" "$sh" "$check" src/client/UI/Hud.spec.luau
expect_out_has "explicit file: scanned even if spec" "Hud.spec.luau:3: legacy-font:"

# --- .ui-check config ---------------------------------------------------------------------

run "$fixtures/configured" "$sh" "$check"
expect_status "config: findings exit" 1
expect_out_has "config: scans configured paths" "ui/Button.luau:3: raw-color:"
expect_out_has "config: Theme.luau is not the configured theme" "ui/Theme.luau:4: raw-color:"
expect_out_lacks "config: configured theme exempt" "Palette.luau:"
expect_out_lacks "config: paths outside config not scanned" "other/Shop.luau"
expect_out_has "config: message names the theme" "(ui/Palette.luau)"

run "$fixtures/configured" "$sh" "$check" other
expect_out_has "config: CLI paths replace config paths" "other/Shop.luau:3: border-pixel:"
expect_out_lacks "config: CLI paths replace config paths (ui not scanned)" "ui/Button.luau"

run "$fixtures/configured" "$sh" "$check" ui/Palette.luau
expect_status "config: theme still applies with CLI paths" 0

run "$fixtures" "$sh" "$check" --config configured/.ui-check
expect_status "--config: findings exit" 1
expect_out_has "--config: paths relative to the config file" "configured/ui/Button.luau:3: raw-color:"
expect_out_lacks "--config: theme relative to the config file" "Palette.luau:"

run "$fixtures/configured" "$sh" "$check" --config bad.ui-check
expect_status "bad config key: exit 64" 64
expect_err_has "bad config key: names the key" "unknown key: colour"

# --- Bad usage ----------------------------------------------------------------------------

run "$fixtures/rules" "$sh" "$check" --frobnicate
expect_status "unknown option: exit 64" 64
expect_err_has "unknown option: usage line" "usage: ui-check.sh"
run "$fixtures/rules" "$sh" "$check" no-such-file.luau
expect_status "missing path: exit 64" 64
run "$fixtures/rules" "$sh" "$check" --config
expect_status "--config without a file: exit 64" 64
run "$fixtures/rules" "$sh" "$check" --config missing.ui-check
expect_status "--config missing file: exit 64" 64
run "$fixtures/rules" "$sh" "$check" --theme
expect_status "--theme without a file: exit 64" 64
run "$fixtures/rules" "$sh" "$check" --help
expect_status "--help: exit 0" 0
expect_out_has "--help: prints usage" "Usage: ui-check.sh"

# --- Hook -----------------------------------------------------------------------------------

proj="$fixtures/configured"
run_hook "$proj" "$(hook_json "$proj/ui/Palette.luau" "$proj")"
expect_status "hook: clean file exit 0" 0
expect_err_empty "hook: clean file is quiet"

run_hook "$proj" "$(hook_json "$proj/ui/Button.luau" "$proj")"
expect_status "hook: flagged file exit 2" 2
expect_err_has "hook: findings on stderr" "ui/Button.luau:3: raw-color:"
expect_out_empty "hook: nothing on stdout"

run_hook "$fixtures" "$(hook_json "$proj/ui/Button.luau" "$proj")"
expect_status "hook: uses cwd from the JSON" 2

run_hook "$proj" "$(hook_json "$proj/ui/Button.luau" "$proj")" IMPECCABLE_ROBLOX_HOOK=0
expect_status "hook: env opt-out exit 0" 0
expect_err_empty "hook: env opt-out is quiet"

run_hook "$proj" "$(hook_json "$proj/other/Shop.luau" "$proj")"
expect_status "hook: file outside configured paths exit 0" 0

run_hook "$proj" "$(hook_json "$proj/.ui-check" "$proj")"
expect_status "hook: non-Luau path exit 0" 0
expect_err_empty "hook: non-Luau path is quiet"

run_hook "$fixtures/hook-off" "$(hook_json "$fixtures/hook-off/ui/Button.luau" "$fixtures/hook-off")"
expect_status "hook: hook = off exit 0" 0
expect_err_empty "hook: hook = off is quiet"

dflt="$fixtures/default"
run_hook "$dflt" "$(hook_json "$dflt/src/client/UI/Hud.luau" "$dflt")"
expect_status "hook: no config, UI file exit 2" 2
expect_err_has "hook: no config, UI findings" "src/client/UI/Hud.luau:6: legacy-font:"
run_hook "$dflt" "$(hook_json "$dflt/src/server/Rounds.luau" "$dflt")"
expect_status "hook: no config, non-UI file exit 0" 0
run_hook "$dflt" "$(hook_json "$dflt/src/client/UI/Hud.spec.luau" "$dflt")"
expect_status "hook: spec file exit 0" 0

run_hook "$proj" "not json at all"
expect_status "hook: bad input exit 0" 0
expect_err_empty "hook: bad input is quiet"
run_hook "$proj" "$(hook_json "$proj/ui/Missing.luau" "$proj")"
expect_status "hook: missing file exit 0" 0

pretty=$(printf '{\n  "tool_input": {\n    "file_path": "%s"\n  },\n  "cwd": "%s"\n}\n' \
	"$(json_path "$proj/ui/Button.luau")" "$(json_path "$proj")")
run_hook "$proj" "$pretty"
expect_status "hook: pretty-printed JSON" 2

echo "tests: $passed passed, $failed failed"
[ "$failed" -eq 0 ]
