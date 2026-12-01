.PHONY: install reapply install-mac install-karabiner

install:
	sudo install -D -m 644 no_custom /etc/xkb/symbols/no_custom

reapply:
	# Changing layouts forces Hyprland to rebuild the keymap; reload alone may not.
	hyprctl eval "hl.config({ input = { kb_layout = 'us' } })"
	hyprctl eval "hl.config({ input = { kb_layout = 'no_custom' } })"

install-mac:
	mkdir -p ~/Library/Keyboard\ Layouts
	cp "US Norwegian.keylayout" ~/Library/Keyboard\ Layouts/
	@echo "Log out and back in, then add it in System Settings > Keyboard > Text Input > Edit > + > Others."

install-karabiner:
	mkdir -p ~/.config/karabiner
	cp karabiner/karabiner.json ~/.config/karabiner/karabiner.json
