#!/bin/bash
# Symlinks the fish config in this repo into ~/.config.
# Existing files are moved to ~/dotfiles_old/fish (never overwritten).
# Not tracked: fish_variables (machine-specific universal vars, e.g. SSH agent sockets).

dir=~/dotfiles/fish
olddir=~/dotfiles_old/fish

mkdir -p "$olddir" ~/.config/fish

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

link $dir/config.fish ~/.config/fish/config.fish
link $dir/conf.d      ~/.config/fish/conf.d
link $dir/functions   ~/.config/fish/functions
link $dir/omf         ~/.config/omf
