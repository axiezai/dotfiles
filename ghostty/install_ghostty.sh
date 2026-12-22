#!/bin/bash
# Symlinks ghostty + starship configs from this repo into place.
# Existing files are moved to ~/dotfiles_old (never overwritten).

dir=~/dotfiles
olddir=~/dotfiles_old/ghostty
ghostty_dir="$HOME/Library/Application Support/com.mitchellh.ghostty"

mkdir -p "$olddir" "$ghostty_dir" ~/.config

link() { # link <repo path> <target path>
	local src=$1 dest=$2
	if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
		echo "already linked: $dest"
		return
	fi
	if [ -e "$dest" ] || [ -L "$dest" ]; then
		echo "backing up $dest -> $olddir"
		mv "$dest" "$olddir/$(basename "$dest")"
	fi
	ln -s "$src" "$dest"
	echo "linked $dest -> $src"
}

link $dir/ghostty/config.ghostty "$ghostty_dir/config.ghostty"
link $dir/starship/starship.toml ~/.config/starship.toml
