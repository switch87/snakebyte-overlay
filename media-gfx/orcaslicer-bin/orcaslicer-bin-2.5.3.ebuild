# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_PN="OrcaSlicer"

# Wonderprint-Orca is OrcaSlicer rebranded by Wondermaker. Its printer,
# process and filament profiles are far more complete than the WonderMaker
# set in OrcaSlicer itself, but they only ship inside the Windows and macOS
# installers (the GitHub source tree has none of them).
WP_TAG="V2.3.2-Pre"
WP_PV="2.3.2"

DESCRIPTION="G-code generator for 3D printers (Bambu, Prusa, Voron, Creality, WonderMaker)"
HOMEPAGE="
	https://www.orcaslicer.com/
	https://github.com/OrcaSlicer/OrcaSlicer
	https://github.com/Wondermaker/Wonderprint-Orca
"
SRC_URI="
	https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v${PV}/${MY_PN}_Linux_AppImage_Ubuntu2404_V${PV}.AppImage
		-> ${P}-amd64.AppImage
	wondermaker? (
		https://github.com/Wondermaker/Wonderprint-Orca/releases/download/${WP_TAG}/Wonderprint-Orca_Windows_Installer_V${WP_PV}.exe
			-> wonderprint-orca-${WP_PV}-windows.exe
	)
"
S="${WORKDIR}/${MY_PN}"

# OrcaSlicer is AGPL-3; the AppImage bundles FFmpeg (LGPL-2.1+), a Python
# 3.12 runtime (PSF-2) and fonts (OFL-1.1)
LICENSE="AGPL-3 LGPL-2.1+ OFL-1.1 PSF-2"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="wondermaker"
RESTRICT="bindist mirror strip"

# zlib, bzip2, xz, libmspack, sqlite, ncurses, FFmpeg and Python are bundled
# in lib/orca-runtime and lib/python. The bundled wxWidgets assumes X11
# (xvimagesink), so gst-plugins-base needs USE=X; gst-plugins-openh264 is
# for the Bambu camera feeds.
RDEPEND="
	app-accessibility/at-spi2-core:2
	app-crypt/libsecret
	app-misc/ca-certificates
	dev-libs/glib:2
	dev-libs/libffi
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/gst-plugins-base:1.0[X]
	media-libs/gst-plugins-good:1.0
	media-libs/gstreamer:1.0
	media-libs/harfbuzz
	media-libs/libglvnd
	media-libs/mesa
	media-plugins/gst-plugins-openh264:1.0
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1
	sys-apps/dbus
	sys-apps/util-linux
	sys-libs/libxcrypt
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libICE
	x11-libs/libSM
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/libdrm
	x11-libs/libxkbcommon
	x11-libs/pango
"
BDEPEND="
	app-arch/7zip
	dev-util/patchelf
"

QA_PREBUILT="*"

src_unpack() {
	# 7z reads the squashfs inside the AppImage, so nothing gets executed
	mkdir "${S}" || die
	cd "${S}" || die
	7z x -snl -y -bso0 -bsp0 "${DISTDIR}/${P}-amd64.AppImage" || die

	if use wondermaker; then
		mkdir "${WORKDIR}/wonderprint" || die
		cd "${WORKDIR}/wonderprint" || die
		7z x -y -bso0 -bsp0 "${DISTDIR}/wonderprint-orca-${WP_PV}-windows.exe" \
			resources/profiles/WonderMaker.json resources/profiles/WonderMaker || die
	fi
}

src_prepare() {
	default

	# Drop the RUNPATH entries that point into the CI build tree
	local f rpath new
	while IFS= read -r -d '' f; do
		rpath=$(patchelf --print-rpath "${f}" 2>/dev/null) || continue
		[[ ${rpath} == */home/runner/* ]] || continue
		new=$(tr ':' '\n' <<< "${rpath}" | grep -v -e '^/home/runner/' -e '^$' | paste -sd: -)
		if [[ -n ${new} ]]; then
			patchelf --set-rpath "${new}" "${f}" || die
		else
			patchelf --remove-rpath "${f}" || die
		fi
	done < <(find bin lib -type f -print0)
	patchelf --add-rpath '$ORIGIN/../lib/orca-runtime' bin/orca-slicer || die

	if use wondermaker; then
		local p=resources/profiles
		rm -r ${p}/WonderMaker ${p}/WonderMaker.opc || die
		cp -r "${WORKDIR}"/wonderprint/${p}/WonderMaker{,.json} ${p}/ || die
		# OrcaSlicer only replaces the profiles in a user's data dir when the
		# shipped vendor version is newer. Keep Wondermaker's set above any
		# upstream WonderMaker bundle of this OrcaSlicer series, so it also
		# wins for users who ran OrcaSlicer before without this flag.
		local ver
		ver=$(printf '%02d.%02d.99.99' "$(ver_cut 1)" "$(ver_cut 2)") || die
		sed -i -E "s/(\"version\"[[:space:]]*:[[:space:]]*\")[^\"]+\"/\1${ver}\"/" \
			${p}/WonderMaker.json || die
		grep -q "\"${ver}\"" ${p}/WonderMaker.json || die "version not set"
	fi
}

src_install() {
	local dir=/opt/${PN}

	# AppImage metadata, replaced by the desktop entry and icon below
	newicon -s 192 usr/share/icons/hicolor/192x192/apps/OrcaSlicer.png orca-slicer.png
	rm -r .DirIcon OrcaSlicer.png com.orcaslicer.OrcaSlicer.desktop share usr || die

	dodir /opt
	cp -a "${S}" "${ED}${dir}" || die

	dobin "${FILESDIR}"/orca-slicer
	make_desktop_entry "orca-slicer %F" "OrcaSlicer" "orca-slicer" "Graphics;3DGraphics;Engineering;" \
		"MimeType=model/stl;application/vnd.ms-3mfdocument;application/prs.wavefront-obj;application/x-amf;"
}

pkg_postinst() {
	xdg_pkg_postinst

	if use wondermaker; then
		elog "The WonderMaker printers (ZR, ZR Ultra, ZR Ultra S) come with the"
		elog "profiles from Wonderprint-Orca ${WP_PV}, including the Polymaker and"
		elog "3D Aura filaments. Add them in the setup wizard or under"
		elog "Printer > Add printer > WonderMaker."
	fi
}
