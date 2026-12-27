#!/usr/bin/env bash
#
# Check whether the copied Catppuccin theme files have changed upstream.
#
# Each file names its source in a header comment, with the commit it was copied from:
#   https://github.com/catppuccin/<repo>/blob/<commit>/<path>
# The upstream file at that commit is compared with the one on the default branch, so
# local reformatting and unrelated upstream commits are not reported.
#
# Usage: ./check-theme-updates.sh [-d] [-u]
#   -d  show the upstream changes
#   -u  update the files, and the commits in their headers
#
# With -u, a file whose settings match the old upstream version is replaced, keeping its
# header. Otherwise the upstream changes are merged into it, and if they conflict with local
# ones the file is left alone.
#
# Exit status: 0 if everything is (now) up to date, 1 if there are updates, 2 on errors.

set -uo pipefail

show_diff=false
update=false
while getopts du opt; do
    case $opt in
    d) show_diff=true ;;
    u) update=true ;;
    *)
        echo "Usage: ${0##*/} [-d] [-u]" >&2
        exit 2
        ;;
    esac
done

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 2

tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT

pattern='https://github\.com/catppuccin/[A-Za-z0-9._-]+/blob/[0-9a-f]{7,40}/[A-Za-z0-9._/-]+'
sources=$(git grep -EIo "$pattern") || {
    echo "No theme sources found" >&2
    exit 2
}

# Print a diff, using delta if it is installed and the output is a terminal.
show() {
    if [[ -t 1 ]] && command -v delta >/dev/null; then
        delta --paging=never
    else
        cat
    fi
}

# Print a theme's settings without comments, whitespace, letter case or quote style.
settings() {
    grep -vE '^[[:space:]]*(#|--|/\*)' "$1" | tr -d '[:space:]' | tr "A-Z'" 'a-z"'
}

# Update $file from $tmp/old to $tmp/new. Uses the variables set in the loop below.
update_file() {
    if [[ $(settings "$file") == "$(settings "$tmp/old")" ]]; then
        {
            # Keep our header, unless upstream's own one has the link (kitty).
            if ! grep -qF "catppuccin/$repo/blob/" "$tmp/new"; then
                awk '/^[[:space:]]*$/ { print; exit } !/^(#|--|\/\*)/ { exit } { print }' "$file"
            fi
            cat "$tmp/new"
        } >"$tmp/result"
    else
        git merge-file -p "$file" "$tmp/old" "$tmp/new" >"$tmp/result" 2>/dev/null || return 1
    fi

    sed -i "s|\(catppuccin/$repo/blob/\)[^/]*/$path|\1${head:0:7}/$path|" "$tmp/result"
    grep -qF "catppuccin/$repo/blob/${head:0:7}/$path" "$tmp/result" || return 1

    # Replace the file in one step, since Hyprland reloads as soon as it changes.
    cat "$tmp/result" >"$file.new" && mv "$file.new" "$file"
}

updates=0
errors=0

while IFS=: read -r file url; do
    IFS=/ read -r repo _ pinned path <<<"${url#https://github.com/catppuccin/}"
    raw=https://raw.githubusercontent.com/catppuccin/$repo

    head=$(git ls-remote "https://github.com/catppuccin/$repo" HEAD | cut -f1)

    if [[ -z $head ]] ||
        ! curl -fsSL --max-time 30 -o "$tmp/old" "$raw/$pinned/$path" ||
        ! curl -fsSL --max-time 30 -o "$tmp/new" "$raw/$head/$path"; then
        echo "error       $file: could not fetch $path from catppuccin/$repo (moved upstream?)" >&2
        errors=$((errors + 1))
        continue
    fi

    # Our delta theme only has the Mocha section of the upstream file.
    if [[ $repo == delta ]]; then
        for version in old new; do
            awk '/^\[/ { keep = /"catppuccin-mocha"/ } keep' "$tmp/$version" >"$tmp/section"
            mv "$tmp/section" "$tmp/$version"
        done
    fi

    if cmp -s "$tmp/old" "$tmp/new"; then
        echo "up to date  $file"
    else
        echo "update      $file"
        echo "            https://github.com/catppuccin/$repo/compare/$pinned...${head:0:7}"
        if $show_diff; then
            diff -u --label "$path ($pinned)" --label "$path (${head:0:7})" "$tmp/old" "$tmp/new" | show
        fi
        if ! $update; then
            updates=$((updates + 1))
        elif update_file; then
            echo "updated     $file"
        else
            echo "error       $file: could not apply the changes, update it by hand" >&2
            errors=$((errors + 1))
        fi
    fi
done <<<"$sources"

((errors == 0)) || exit 2
((updates == 0))
