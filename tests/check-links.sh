#!/usr/bin/env bash
# Checks that relative Markdown links in plugin/ and the root docs point at files that exist.
# Skips web links, mailto links, same-page anchors and links inside fenced code blocks.
# Prints "file:line: missing link target: target" per broken link. Exits 1 when any is broken.
set -u

repo=$(cd "$(dirname "$0")/.." && pwd)
cd "$repo" || exit 1

missing=0
while IFS= read -r doc; do
	doc=${doc#./}
	dir=$(dirname "$doc")
	while IFS=$'\t' read -r line target; do
		[ -n "$target" ] || continue
		case "$target" in
		http://* | https://* | mailto:* | '#'*) continue ;;
		esac
		path=${target%%#*}
		path=${path%%\?*}
		[ -n "$path" ] || continue
		case "$path" in
		/*) resolved=".$path" ;;
		*) resolved="$dir/$path" ;;
		esac
		if [ ! -e "$resolved" ]; then
			echo "$doc:$line: missing link target: $target"
			missing=$((missing + 1))
		fi
	done < <(awk '
		{ sub(/\r$/, "") }
		/^[ \t]*(```|~~~)/ { fenced = !fenced; next }
		fenced { next }
		{
			line = $0
			gsub(/`[^`]*`/, "", line) # links inside inline code are not links
			while (match(line, /\]\([^)]+\)/)) {
				target = substr(line, RSTART + 2, RLENGTH - 3)
				sub(/[ \t]+".*$/, "", target) # drop a link title
				sub(/^</, "", target); sub(/>$/, "", target)
				print FNR "\t" target
				line = substr(line, RSTART + RLENGTH)
			}
		}
	' "$doc")
done < <({
	find plugin -type f -name '*.md'
	find . -maxdepth 1 -type f -name '*.md'
} | LC_ALL=C sort)

if [ "$missing" -gt 0 ]; then
	echo "links: $missing missing target(s)"
	exit 1
fi
echo "links: all relative targets exist"
