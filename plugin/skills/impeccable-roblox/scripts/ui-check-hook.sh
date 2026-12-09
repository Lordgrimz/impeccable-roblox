#!/usr/bin/env bash
# Claude Code PostToolUse hook for Edit, Write and MultiEdit.
#
# Reads the hook JSON on stdin, and when the edited file is Luau UI code (inside the
# "paths" of .ui-check, or, with no paths set, a file that looks like UI code), runs
# ui-check.sh on that one file. Findings go to stderr with exit code 2, which Claude Code
# shows to Claude after the edit. Every other case, including any failure of this script,
# exits 0 with no output, so the hook never gets in the way.
#
# Off switches: the environment variable IMPECCABLE_ROBLOX_HOOK=0, or "hook = off" in the
# project's .ui-check.
set -u
set -f

[ "${IMPECCABLE_ROBLOX_HOOK:-1}" = "0" ] && exit 0

script_dir=$(cd "$(dirname "$0")" 2>/dev/null && pwd) || exit 0
input=$(cat 2>/dev/null) || exit 0

# Prints the string value of the first "key": "..." in the JSON input, unescaped, with
# backslashes turned into forward slashes (Windows paths). No jq needed.
json_string() {
	printf '%s' "$input" | tr '\n\r' '  ' |
		grep -oE "\"$1\"[[:space:]]*:[[:space:]]*\"([^\"\\\\]|\\\\.)*\"" 2>/dev/null |
		head -n 1 |
		sed -E -e "s/^\"$1\"[[:space:]]*:[[:space:]]*\"//" -e 's/"$//' \
			-e 's#\\\\#/#g' -e 's#\\/#/#g' -e 's#\\"#"#g'
}

file=$(json_string file_path) || exit 0
[ -n "$file" ] || exit 0
case "$file" in
*.spec.luau | *.spec.lua) exit 0 ;;
*.luau | *.lua) ;;
*) exit 0 ;;
esac
case "/$file" in
*/Packages/* | */ServerPackages/* | */DevPackages/* | */_Index/*) exit 0 ;;
esac

cwd=$(json_string cwd) || exit 0
if [ -n "$cwd" ] && [ -d "$cwd" ]; then
	cd "$cwd" 2>/dev/null || exit 0
fi
[ -f "$file" ] || exit 0

# The file relative to the project root, when it is inside it.
file_dir=$(cd "$(dirname "$file")" 2>/dev/null && pwd -P) || exit 0
here=$(pwd -P) || exit 0
case "$file_dir/" in
"$here"/*)
	rel="${file_dir#"$here"}/$(basename "$file")"
	rel=${rel#/}
	;;
*) rel=$file ;;
esac

config_paths=()
if [ -f .ui-check ]; then
	while IFS= read -r line || [ -n "$line" ]; do
		line=${line%$'\r'}
		line=${line%%#*}
		key=$(printf '%s' "${line%%=*}" | tr -d '[:space:]')
		value=${line#*=}
		case "$line" in *=*) ;; *) continue ;; esac
		case "$key" in
		hook)
			[ "$(printf '%s' "$value" | tr -d '[:space:]')" = "off" ] && exit 0
			;;
		paths)
			words=()
			read -r -a words <<<"$value"
			config_paths+=(${words[@]+"${words[@]}"})
			;;
		esac
	done <.ui-check
fi

if [ ${#config_paths[@]} -gt 0 ]; then
	inside=0
	for path in "${config_paths[@]}"; do
		path=${path#./}
		path=${path%/}
		case "$rel" in
		"$path" | "$path"/*) inside=1 ;;
		esac
	done
	[ $inside -eq 1 ] || exit 0
else
	# Same test as ui-check.sh uses for its no-config scan.
	grep -qE 'ScreenGui|BillboardGui|SurfaceGui|PlayerGui|StarterGui|TextLabel|TextButton|TextBox|ImageLabel|ImageButton|ScrollingFrame|ViewportFrame|CanvasGroup|UIStroke|UICorner|UIListLayout|UIGridLayout|UIPadding|UIGradient|"Frame"|createElement' "$file" 2>/dev/null || exit 0
fi

output=$(bash "$script_dir/ui-check.sh" "$rel" 2>/dev/null)
status=$?
if [ $status -eq 1 ] && [ -n "$output" ]; then
	{
		echo "ui-check found UI convention issues in $rel (impeccable-roblox):"
		printf '%s\n' "$output"
		echo "Fix them, or mark a permanent exception with \"-- ui-check: allow <rule> <reason>\"."
	} >&2
	exit 2
fi
exit 0
