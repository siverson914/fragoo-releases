#!/bin/sh
# Plays Fragoo on Linux: downloads the newest version when there is one, then
# starts it. "play-fragoo.sh beta" plays the newest test version instead.
# Everything it makes is in the folder "fragoo" beside this file.
main() {
	repo=https://github.com/siverson914/fragoo-releases/releases
	from=$repo/latest/download name=current
	if [ "${1:-}" = beta ]; then from=$repo/download/beta name=beta; shift; fi
	home=$(cd "$(dirname "$0")" && pwd)/fragoo
	game=$home/$name
	mkdir -p "$home/user" || exit 1
	have=$(cat "$game/version.txt" 2>/dev/null)
	echo "Fragoo: looking for a new version ..."
	newest=$(curl -fsSL --max-time 15 "$from/version.txt" 2>/dev/null)
	if [ -z "$newest" ]; then
		echo "Fragoo: no answer from the internet."
	elif [ "$newest" != "$have" ]; then
		echo "Fragoo: downloading $newest ..."
		rm -rf "$game.new" && mkdir -p "$game.new"
		if curl -fL --progress-bar -o "$home/download.tar.gz" "$from/fragoo-linux.tar.gz" \
				&& tar -xzf "$home/download.tar.gz" -C "$game.new"; then
			rm -rf "$game" && mv "$game.new" "$game"
		else
			echo "Fragoo: the download failed."
		fi
		rm -rf "$home/download.tar.gz" "$game.new"
	fi
	if [ ! -x "$game/frag.x86_64" ]; then echo "Fragoo: there is no game here yet. Try again with internet."; exit 1; fi
	echo "Fragoo: starting $(cat "$game/version.txt")"
	cd "$game" && exec ./frag.x86_64 -- --play --user "$home/user" --settings-file "$home/user/settings.json" "$@"
}
main "$@"
