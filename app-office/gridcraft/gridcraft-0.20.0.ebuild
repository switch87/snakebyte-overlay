# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[craft-appkit]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/atomic'
	[craft-behavior]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/behavior'
	[craft-cfb]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/cloud-ui'
	[craft-codepage]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/codepage'
	[craft-csv]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/csv'
	[craft-docpath]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/docpath'
	[craft-drawingml]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/drawingml'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/font-catalog'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/fonts-build'
	[craft-gridcraft-format]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/gridcraft-format'
	[craft-host]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/i18n'
	[craft-keymap]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/keymap'
	[craft-math]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/math'
	[craft-mcp-server]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/mcp-server'
	[craft-odf]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/odf'
	[craft-ods]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ods'
	[craft-offcrypto]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/offcrypto'
	[craft-opc]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/opc'
	[craft-pdf]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/platform'
	[craft-print]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/print'
	[craft-quit]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/quit'
	[craft-settings]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/settings'
	[craft-sheet]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/sheet'
	[craft-stream-codecs]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/stream-codecs'
	[craft-svg]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/svg'
	[craft-theme]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/theme'
	[craft-tracked]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/update'
	[craft-web-api]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/web-api'
	[craft-web-host]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/web-host'
	[craft-win32]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;64e7afd4d1483512385012c340ecaaaf0f3beb7f;winprint.rs-%commit%/crates/gdi'
	[craft-xls]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/xls'
	[craft-xlsx]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/xlsx'
	[craft-xml]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/crates/zip'
	[ecolor]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;b9770908e0f304896f9658d239a7b29cf8af1564;egui-%commit%/crates/epaint_default_fonts'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;8fa4db64a9bb943520259ea95331a303ba788f21;craft-libs-%commit%/vendor/hayro-jbig2'
	[vectorcraft-geom]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/geom'
	[vectorcraft-pathops]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/pathops'
	[winit]='https://github.com/storytold/winit;a517b3846ee8457d84ee4975110bfda6797c44dc;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;8ae097ef941b432b0e7671b1ec3a506800e65e57;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source spreadsheet application, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/gridcraft https://github.com/storytold/gridcraft"
SRC_URI="
	https://github.com/storytold/gridcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/switch87/snakebyte-overlay/releases/download/distfiles/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( MIT Apache-2.0 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
RDEPEND="
	!app-office/gridcraft-bin
	media-libs/libglvnd
	media-libs/vulkan-loader
	sys-apps/dbus
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	dev-libs/wayland
"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/gridcraft usr/bin/gridcraft-cli"

src_prepare() {
	default
	# Cargo.toml's [patch.crates-io] points crates at git; the eclass only patches the
	# git URLs, so send those crates to the unpacked GIT_CRATES too (the cargo config's
	# [patch] wins over Cargo.toml's). pycargoebuild only lists the git crates the app
	# itself uses, but cargo loads every patched crate the workspace lock knows: find
	# those in the already unpacked tarball of the same repository and commit.
	local crate uri commit dir line url rev k base found
	{
		echo "[patch.crates-io]"
		for crate in $(sed -n '/^\[patch\.crates-io\]/,/^\[/s/^\([A-Za-z0-9_-]\+\) *= *{.*git *=.*/\1/p' Cargo.toml); do
			if [[ -n ${GIT_CRATES[${crate}]} ]]; then
				IFS=';' read -r uri commit dir _ <<< "${GIT_CRATES[${crate}]}"
				dir=${dir:-${crate}-%commit%}
				echo "${crate} = { path = \"${WORKDIR}/${dir//%commit%/${commit}}\" }"
				continue
			fi
			line=$(sed -n "/^\[patch\.crates-io\]/,/^\[/{/^${crate} *=/p}" Cargo.toml)
			url=$(sed -n 's/.*git *= *"\([^"]*\)".*/\1/p' <<< "${line}")
			rev=$(sed -n 's/.*rev *= *"\([^"]*\)".*/\1/p' <<< "${line}")
			found=
			for k in "${!GIT_CRATES[@]}"; do
				IFS=';' read -r uri commit dir _ <<< "${GIT_CRATES[${k}]}"
				[[ ${uri%.git} == "${url%.git}" && ${commit} == "${rev}" ]] || continue
				base=${dir:-${k}-%commit%}
				base=${WORKDIR}/${base%%/*}
				base=${base//%commit%/${commit}}
				found=$(grep -rlE --include=Cargo.toml "^name *= *\"${crate}\"" "${base}" | head -n1)
				break
			done
			if [[ -n ${found} ]]; then
				echo "${crate} = { path = \"${found%/Cargo.toml}\" }"
			else
				einfo "${crate}: patched from git but not fetched, skipped"
			fi
		done
	} >> "${ECARGO_HOME}"/config.toml || die
}

src_compile() {
	cargo_src_compile -p gridcraft -p gridcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{gridcraft,gridcraft-cli}

	local id=ai.storyteller.gridcraft
	domenu packaging/linux/${id}.desktop
	insinto /usr/share/mime/packages
	newins packaging/linux/${id}.mime.xml ${id}.xml
	sed -e "s/@VERSION@/${PV}/g" -e "s/@DATE@/$(date -u +%F)/g" \
		packaging/linux/${id}.metainfo.xml.in > "${T}"/${id}.metainfo.xml || die
	insinto /usr/share/metainfo
	doins "${T}"/${id}.metainfo.xml
	insinto /usr/share/icons
	doins -r assets/app-icon/hicolor

	dodoc README.md
}
