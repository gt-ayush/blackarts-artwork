Version=1

PREFIX ?= /usr

ICONS = \
	$(wildcard icons/*.svg) \
	$(wildcard icons/*.png)

BACKGROUNDS = \
	$(wildcard backgrounds/*.jpg) \
	$(wildcard backgrounds/*.png)

GRUB_THEME = \
	$(wildcard blackarts-grub-theme/*.png) \
	blackarts-grub-theme/theme.txt \
	blackarts-grub-theme/unifont.pf2

GRUB_ICONS = \
	$(wildcard blackarts-grub-theme/icons/*.png)

SDDM_THEME = \
	$(wildcard blackarts-sddm-theme/*)

install_icons:
	install -dm0755 $(DESTDIR)$(PREFIX)/share/icons/blackarts
	install -m0644 ${ICONS} $(DESTDIR)$(PREFIX)/share/icons/blackarts

install_logo:
	install -dm0755 $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps
	install -m0644 icons/logo.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/blackartslinux-logo.svg

install_backgrounds:
	install -dm0755 $(DESTDIR)$(PREFIX)/share/backgrounds
	install -m0755 ${BACKGROUNDS} $(DESTDIR)$(PREFIX)/share/backgrounds
	install -dm0755 $(DESTDIR)$(PREFIX)/share/gnome-background-properties
	install -m0755 backgrounds/artworks.xml $(DESTDIR)$(PREFIX)/share/gnome-background-properties/artworks.xml

install_grub_theme:
	install -dm0755 $(DESTDIR)$(PREFIX)/share/grub/themes/blackarts
	install -m0644 $(GRUB_THEME) $(DESTDIR)$(PREFIX)/share/grub/themes/blackarts

	install -dm0755 $(DESTDIR)$(PREFIX)/share/grub/themes/blackarts/icons
	install -m0644 $(GRUB_ICONS) $(DESTDIR)$(PREFIX)/share/grub/themes/blackarts/icons

install_sddm_theme:
	install -dm0755 $(DESTDIR)$(PREFIX)/share/sddm/themes/breeze
	install -m0644 $(SDDM_THEME) $(DESTDIR)$(PREFIX)/share/sddm/themes/breeze

install: install_icons install_logo install_backgrounds install_grub_theme install_sddm_theme

.PHONY: install install_icons install_logo install_backgrounds install_grub_theme install_sddm_theme
