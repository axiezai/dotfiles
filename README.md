My Dotfiles
---

### For new setups:
```
cd ~/dotfiles
chmod +x setup.sh
./setup.sh
```

### Ghostty + Starship + Fish:
```
fish/install_fish.sh
ghostty/install_ghostty.sh
```
 - Ghostty config lives at `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` (symlinked from `ghostty/`).
 - Starship config lives at `~/.config/starship.toml` (symlinked from `starship/`).
 - Needs a Nerd Font (`install_configs.sh` installs `font-hack-nerd-font`) and `~/Pictures/ghostty_background.png` for the background image (not tracked).
