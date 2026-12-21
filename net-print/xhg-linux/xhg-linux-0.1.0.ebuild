# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-single-r1 udev xdg

DESCRIPTION="Driver for XP600 eco-solvent printers with the XHG board (USB 2408:0003)"
HOMEPAGE="https://github.com/switch87/xhg-linux"
SRC_URI="https://github.com/switch87/xhg-linux/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gui"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
# the tests need the printer's recorded jobs for the most part; upstream CI runs them
RESTRICT="test"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		gui? ( dev-python/pyside[widgets,${PYTHON_USEDEP}] )
	')
	app-text/poppler[utils]
	dev-libs/libusb:1
	gnome-base/librsvg
	net-print/cups
	gui? ( sys-auth/polkit )
"

src_install() {
	SERVERBIN="${EPREFIX}/usr/libexec/cups" CUPSDATA="${EPREFIX}/usr/share/cups" \
		UDEVDIR="$(get_udevdir)/rules.d" \
		./install.sh --destdir "${D}" --prefix "${EPREFIX}/usr" --no-queue || die
	rm -r "${ED}/usr/share/doc/xhg-linux" || die
	dodoc README.md docs/*.md
	if ! use gui; then
		rm "${ED}/usr/bin/xhgcal" "${ED}/usr/lib/xhg-linux/xhgcal" \
			"${ED}/usr/share/applications/xhg-linux-xhgcal.desktop" || die
	fi
	python_fix_shebang "${ED}/usr/lib/xhg-linux" "${ED}/usr/libexec/cups"
}

pkg_postinst() {
	udev_reload
	xdg_pkg_postinst
	elog "Restart CUPS so it reads xhg-linux.types, then make the print queue XP600:"
	elog "  sudo xhgprint queue"
	elog "Run it with sudo from your own account: it also takes the colour tables you"
	elog "measured and your media (~/.local/share/xhg-linux), and gives you the media"
	elog "folder in /etc/xhg-linux so xhgcal can change it."
}

pkg_postrm() {
	udev_reload
	xdg_pkg_postrm
}
