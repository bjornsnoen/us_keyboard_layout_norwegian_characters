.PHONY: install reapply

install:
	sudo install -D -m 644 no_custom /etc/xkb/symbols/no_custom

reapply:
	# Changing layouts forces Hyprland to rebuild the keymap; reload alone may not.
	hyprctl eval "hl.config({ input = { kb_layout = 'us' } })"
	hyprctl eval "hl.config({ input = { kb_layout = 'no_custom' } })"
