#!/usr/bin/env bash
# Scans Roblox UI code (Luau) for broken UI conventions.
#
# Usage: ui-check.sh [--config FILE] [--theme FILE]... [PATH...]
#   PATH          files or folders to scan. Folders are searched for *.luau and *.lua files,
#                 skipping *.spec.luau, *.spec.lua and the Packages, ServerPackages,
#                 DevPackages and _Index folders. Files named on the command line are
#                 always scanned.
#   --config FILE read settings from FILE instead of .ui-check in the current folder.
#   --theme FILE  a theme module: raw-color does not apply in it. Repeat for several.
#   -h, --help    print this text.
#
# With no PATH, it scans the "paths" from the config. With no config either, it scans src/
# (or the current folder when there is no src/) and reports only files that look like UI
# code (GUI class names or React-Lua elements).
#
# Config (.ui-check, key = value, "#" starts a comment; paths are relative to the file):
#   paths = src/client/UI src/client/Hooks
#   theme = src/client/UI/Theme.luau
#   hook = on            # off disables the PostToolUse hook for this project
# With no theme set, files named Theme.luau or Theme.lua count as theme modules.
#
# Output: one finding per line, "path:line: rule: message", then a summary line on stderr.
# Exit codes: 0 clean, 1 findings, 64 bad usage or bad config.
#
# To allow a finding, put "-- ui-check: allow <rule> <reason>" at the end of that line or
# on a comment line just above it. Several rules: "allow rule-a,rule-b <reason>". Use it for
# permanent exceptions only, never for a fix you mean to make later.
#
# Rules:
#   legacy-font    Enum.Font.Gotham* or Enum.Font.Arial*: use Builder Sans.
#   text-scaled    TextScaled = true: use a fixed TextSize from the type scale.
#                  World UI (SurfaceGui, BillboardGui) may allow it with a comment.
#   raw-color      Color3.fromRGB/new/fromHex/fromHSV outside the theme module:
#                  read the color from the theme.
#   rich-color     a literal color in rich-text markup (<font color="#ff0000">, "rgb(255,0,0)",
#                  also <stroke> and <mark>) outside the theme module: build the tag from a
#                  theme color, '<font color="#' .. color:ToHex() .. '">'.
#   touch-enabled  TouchEnabled: use UserInputService.PreferredInput.
#   text-stroke    TextStrokeTransparency or TextStrokeColor3: use UIStroke.
#   border-pixel   BorderSizePixel above 0: use UIStroke. BorderSizePixel = 0 is fine.
#   legacy-wait    bare wait(, spawn(, delay(: use task.wait, task.spawn, task.delay.
set -uo pipefail
set -f

usage_error() {
	echo "ui-check: $1" >&2
	echo "usage: ui-check.sh [--config FILE] [--theme FILE]... [PATH...]" >&2
	exit 64
}

trim() {
	local s=$1
	s="${s#"${s%%[![:space:]]*}"}"
	s="${s%"${s##*[![:space:]]}"}"
	printf '%s' "$s"
}

# Prints the absolute physical path of an existing file.
abspath() {
	(cd "$(dirname "$1")" 2>/dev/null && printf '%s/%s\n' "$(pwd -P)" "$(basename "$1")")
}

config=""
config_given=0
cli_themes=()
cli_paths=()
while [ $# -gt 0 ]; do
	case "$1" in
	-h | --help)
		awk 'NR == 1 { next } !/^#/ { exit } { sub(/^# ?/, ""); print }' "$0"
		exit 0
		;;
	--config)
		[ $# -ge 2 ] || usage_error "--config needs a file"
		config=$2
		config_given=1
		shift 2
		;;
	--config=*)
		config=${1#--config=}
		config_given=1
		shift
		;;
	--theme)
		[ $# -ge 2 ] || usage_error "--theme needs a file"
		cli_themes+=("$2")
		shift 2
		;;
	--theme=*)
		cli_themes+=("${1#--theme=}")
		shift
		;;
	--)
		shift
		while [ $# -gt 0 ]; do
			cli_paths+=("$1")
			shift
		done
		;;
	-*)
		usage_error "unknown option: $1"
		;;
	*)
		cli_paths+=("$1")
		shift
		;;
	esac
done

for path in ${cli_paths[@]+"${cli_paths[@]}"}; do
	[ -e "$path" ] || usage_error "no such file or folder: $path"
done

cfg_paths=()
cfg_themes=()
if [ $config_given -eq 1 ]; then
	[ -f "$config" ] || usage_error "no such config file: $config"
elif [ -f .ui-check ]; then
	config=.ui-check
fi

if [ -n "$config" ]; then
	config_dir=$(dirname "$config")
	line_number=0
	while IFS= read -r line || [ -n "$line" ]; do
		line_number=$((line_number + 1))
		line=${line%$'\r'}
		line=${line%%#*}
		[ -z "$(trim "$line")" ] && continue
		case "$line" in
		*=*) ;;
		*) usage_error "$config:$line_number: expected key = value" ;;
		esac
		key=$(trim "${line%%=*}")
		value=$(trim "${line#*=}")
		words=()
		read -r -a words <<<"$value"
		resolved=()
		for word in ${words[@]+"${words[@]}"}; do
			case "$word" in
			/* | [A-Za-z]:*) resolved+=("$word") ;;
			*) if [ "$config_dir" = "." ]; then resolved+=("$word"); else resolved+=("$config_dir/$word"); fi ;;
			esac
		done
		case "$key" in
		paths) cfg_paths+=(${resolved[@]+"${resolved[@]}"}) ;;
		theme) cfg_themes+=(${resolved[@]+"${resolved[@]}"}) ;;
		hook)
			case "$value" in
			on | off) ;;
			*) usage_error "$config:$line_number: hook must be on or off" ;;
			esac
			;;
		*) usage_error "$config:$line_number: unknown key: $key" ;;
		esac
	done <"$config"
fi

# Pick what to scan. ui_only: report only files that look like UI code.
ui_only=0
targets=()
explicit_files=()
if [ ${#cli_paths[@]} -gt 0 ]; then
	for path in "${cli_paths[@]}"; do
		if [ -d "$path" ]; then targets+=("$path"); else explicit_files+=("$path"); fi
	done
elif [ ${#cfg_paths[@]} -gt 0 ]; then
	for path in "${cfg_paths[@]}"; do
		if [ -d "$path" ]; then
			targets+=("$path")
		elif [ -f "$path" ]; then
			explicit_files+=("$path")
		else
			echo "ui-check: $config: no such path, skipped: $path" >&2
		fi
	done
else
	ui_only=1
	if [ -d src ]; then targets=(src); else targets=(.); fi
fi

here=$(pwd)
here_physical=$(pwd -P)
display() {
	local p=${1#./}
	case "$p" in
	"$here"/*) p=${p#"$here"/} ;;
	"$here_physical"/*) p=${p#"$here_physical"/} ;;
	esac
	printf '%s\n' "$p"
}

files=()
while IFS= read -r file; do
	[ -n "$file" ] && files+=("$file")
done < <(
	{
		for file in ${explicit_files[@]+"${explicit_files[@]}"}; do
			display "$file"
		done
		if [ ${#targets[@]} -gt 0 ]; then
			find "${targets[@]}" \
				\( -name Packages -o -name ServerPackages -o -name DevPackages -o -name _Index \
				-o -name .git -o -name node_modules \) -prune \
				-o -type f \( -name '*.luau' -o -name '*.lua' \) \
				! -name '*.spec.luau' ! -name '*.spec.lua' -print |
				while IFS= read -r file; do display "$file"; done
		fi
	} | LC_ALL=C sort -u
)

if [ ${#files[@]} -eq 0 ]; then
	echo "ui-check: clean (no Luau files to scan)" >&2
	exit 0
fi

# Theme modules: compare physical paths so ./x, x and absolute spellings all match.
themes=(${cfg_themes[@]+"${cfg_themes[@]}"} ${cli_themes[@]+"${cli_themes[@]}"})
theme_abs=()
for theme in ${themes[@]+"${themes[@]}"}; do
	if [ -f "$theme" ]; then
		theme_abs+=("$(abspath "$theme")")
	else
		echo "ui-check: theme file not found: $theme" >&2
	fi
done
theme_files=""
for file in "${files[@]}"; do
	if [ ${#themes[@]} -eq 0 ]; then
		case "$(basename "$file")" in
		Theme.luau | Theme.lua) theme_files="$theme_files$file"$'\n' ;;
		esac
		continue
	fi
	[ ${#theme_abs[@]} -eq 0 ] && break
	file_abs=""
	for theme in "${theme_abs[@]}"; do
		[ "$(basename "$file")" = "$(basename "$theme")" ] || continue
		[ -n "$file_abs" ] || file_abs=$(abspath "$file")
		if [ "$file_abs" = "$theme" ]; then
			theme_files="$theme_files$file"$'\n'
			break
		fi
	done
done
theme_hint=""
if [ ${#themes[@]} -gt 0 ]; then
	theme_hint=" (${themes[*]})"
fi

UI_CHECK_THEMES="$theme_files" UI_CHECK_THEME_HINT="$theme_hint" UI_CHECK_UI_ONLY="$ui_only" awk '
BEGIN {
	n = split(ENVIRON["UI_CHECK_THEMES"], list, "\n")
	for (i = 1; i <= n; i++) if (list[i] != "") is_theme[list[i]] = 1
	ui_only = ENVIRON["UI_CHECK_UI_ONLY"] == "1"
	theme_hint = ENVIRON["UI_CHECK_THEME_HINT"]
	split("legacy-font text-scaled raw-color rich-color touch-enabled text-stroke border-pixel legacy-wait", names, " ")
	for (i in names) known[names[i]] = 1
	current = ""
}

# Reads "-- ui-check: allow rule-a,rule-b reason" from s into dest.
function parse_allow(s, dest,    count, words, i) {
	split("", dest)
	if (!match(s, /--[ \t]*ui-check:[ \t]*allow[ \t]+/)) return
	count = split(substr(s, RSTART + RLENGTH), words, /[ \t,]+/)
	for (i = 1; i <= count; i++) {
		if (!(words[i] in known)) break
		dest[words[i]] = 1
	}
}

function flush(    i) {
	if (!ui_only || looks_ui)
		for (i = 1; i <= pending; i++) {
			print buffer[i]
			found++
		}
	pending = 0
}

function flag(rule, message) {
	if (rule in allow) return
	if (above_line == FNR - 1 && (rule in above)) return
	buffer[++pending] = FILENAME ":" FNR ": " rule ": " message
}

FILENAME != current {
	flush()
	current = FILENAME
	theme = (FILENAME in is_theme)
	looks_ui = 0
	above_line = 0
}

{ sub(/\r$/, "") }

/ScreenGui|BillboardGui|SurfaceGui|PlayerGui|StarterGui|TextLabel|TextButton|TextBox|ImageLabel|ImageButton|ScrollingFrame|ViewportFrame|CanvasGroup|UIStroke|UICorner|UIListLayout|UIGridLayout|UIPadding|UIGradient|"Frame"|createElement/ {
	looks_ui = 1
}

/^[ \t]*--/ {
	parse_allow($0, above)
	above_line = FNR
	next
}

{
	parse_allow($0, allow)
	code = $0
	sub(/--.*/, "", code) # match code only, not a trailing comment

	if (code ~ /Enum\.Font\.(Gotham|Arial)/)
		flag("legacy-font", "Gotham/Arial font: use Builder Sans (Enum.Font.BuilderSans, BuilderSansBold, BuilderSansExtraBold, or Font.fromEnum)")
	if (code ~ /TextScaled[ \t]*=[ \t]*true/)
		flag("text-scaled", "TextScaled ignores the player PreferredTextSize setting: use a fixed TextSize from the type scale (world UI may allow it with a comment)")
	if (!theme && code ~ /Color3\.(fromRGB|new|fromHex|fromHSV)[ \t]*\(/)
		flag("raw-color", "raw color: read it from the theme module" theme_hint)
	if (!theme && code ~ /<(font|stroke|mark)[^>]*color[ \t]*=[ \t]*\\?["'\''][ \t]*(#[0-9A-Fa-f]|rgb[ \t]*\([ \t]*[0-9])/)
		flag("rich-color", "color written into rich-text markup: build the tag from a theme color (Color3:ToHex())" theme_hint)
	if (code ~ /TouchEnabled/)
		flag("touch-enabled", "TouchEnabled says a touch screen exists, not what the player uses: use UserInputService.PreferredInput")
	if (code ~ /TextStroke(Transparency|Color3)/)
		flag("text-stroke", "legacy text stroke: use a UIStroke child (ApplyStrokeMode Contextual)")
	if (match(code, /BorderSizePixel[ \t]*=[ \t]*[0-9.]+/)) {
		size = substr(code, RSTART, RLENGTH)
		sub(/.*=[ \t]*/, "", size)
		if (size + 0 > 0)
			flag("border-pixel", "border drawn with BorderSizePixel: use a UIStroke child (BorderSizePixel = 0 is fine)")
	}
	if (code ~ /(^|[^A-Za-z0-9_.:])(wait|spawn|delay)[ \t]*\(/)
		flag("legacy-wait", "legacy scheduler call: use task.wait, task.spawn or task.delay")
}

END {
	flush()
	fflush()
	if (found > 0) {
		printf "ui-check: %d finding(s)\n", found > "/dev/stderr"
		exit 1
	}
	print "ui-check: clean" > "/dev/stderr"
}
' "${files[@]}"
