# WGDeck: install with `sudo make install`. Paths are fixed to /usr because the
# polkit policy and the systemd unit refer to them.
DESTDIR ?=
PREFIX  := /usr

FILES_PY := src/wgdeck src/wgdeck-helper

.PHONY: all check install uninstall

all: check

check:
	python3 -c 'import ast, sys; [ast.parse(open(f, encoding="utf-8").read(), f) for f in sys.argv[1:]]' $(FILES_PY)

install:
	install -Dm755 src/wgdeck                   $(DESTDIR)$(PREFIX)/bin/wgdeck
	install -Dm755 src/wgdeck-helper            $(DESTDIR)$(PREFIX)/lib/wgdeck/wgdeck-helper
	install -Dm644 data/ua.wgdeck.helper.policy $(DESTDIR)$(PREFIX)/share/polkit-1/actions/ua.wgdeck.helper.policy
	install -Dm644 data/49-wgdeck.rules         $(DESTDIR)$(PREFIX)/share/polkit-1/rules.d/49-wgdeck.rules
	install -Dm644 data/wgdeck-killswitch.service $(DESTDIR)$(PREFIX)/lib/systemd/system/wgdeck-killswitch.service
	install -Dm644 data/wgdeck.desktop          $(DESTDIR)$(PREFIX)/share/applications/wgdeck.desktop
	install -Dm644 data/wgdeck.svg              $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/wgdeck.svg
	install -Dm644 LICENSE                      $(DESTDIR)$(PREFIX)/share/licenses/wgdeck/LICENSE

uninstall:
	-systemctl disable wgdeck-killswitch.service 2>/dev/null
	-nft delete table inet wgdeck 2>/dev/null
	rm -f $(DESTDIR)/etc/polkit-1/rules.d/49-wgdeck.rules $(DESTDIR)/etc/wgdeck/killswitch.nft
	rm -f $(DESTDIR)$(PREFIX)/bin/wgdeck \
	      $(DESTDIR)$(PREFIX)/share/polkit-1/actions/ua.wgdeck.helper.policy \
	      $(DESTDIR)$(PREFIX)/share/polkit-1/rules.d/49-wgdeck.rules \
	      $(DESTDIR)$(PREFIX)/lib/systemd/system/wgdeck-killswitch.service \
	      $(DESTDIR)$(PREFIX)/share/applications/wgdeck.desktop \
	      $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/wgdeck.svg \
	      $(DESTDIR)$(PREFIX)/share/licenses/wgdeck/LICENSE
	rm -rf $(DESTDIR)$(PREFIX)/lib/wgdeck
