# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/atomic'
	[craft-automation]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/behavior'
	[craft-cfb]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/codepage'
	[craft-color-transform]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/color-transform'
	[craft-color-ui]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/color-ui'
	[craft-color]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/color'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/control'
	[craft-csv]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/csv'
	[craft-dds]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/dds'
	[craft-designcraft-format]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/designcraft-format'
	[craft-dialogs]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/dialogs'
	[craft-docpath]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/docpath'
	[craft-document-bundle]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/document-bundle'
	[craft-docx]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/docx'
	[craft-drawingml]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/drawingml'
	[craft-eps]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/eps'
	[craft-epub]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/epub'
	[craft-file-formats]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/file-formats'
	[craft-flags]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/flags'
	[craft-flow]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/flow'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/font-catalog'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/font-os-windows'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/fonts-build'
	[craft-geom]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/geom'
	[craft-host]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/host'
	[craft-html]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/html'
	[craft-i18n]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/i18n'
	[craft-idml]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/idml'
	[craft-image-codecs]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/image-codecs'
	[craft-indd]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/indd'
	[craft-jpeg]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/jpeg'
	[craft-jsonrpc]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/jsonrpc'
	[craft-keymap]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/keymap'
	[craft-markdown]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/markdown'
	[craft-math]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/math'
	[craft-mcp-server]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/mcp-server'
	[craft-menu]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/menu'
	[craft-metadata]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/metadata'
	[craft-mime]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/mime'
	[craft-nightly]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/nightly'
	[craft-objects]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/objects'
	[craft-odf]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/odf'
	[craft-ods]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ods'
	[craft-offcrypto]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/offcrypto'
	[craft-opc]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/opc'
	[craft-pathops]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/pathops'
	[craft-pdf]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/platform'
	[craft-plist]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/plist'
	[craft-png]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/png'
	[craft-pptx]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/pptx'
	[craft-prepress]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/prepress'
	[craft-print]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/print'
	[craft-proof]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/proof'
	[craft-ps]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ps'
	[craft-psd]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/psd'
	[craft-quit]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/quit'
	[craft-rtf]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/rtf'
	[craft-settings]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/settings'
	[craft-sheet]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/sheet'
	[craft-stream-codecs]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/stream-codecs'
	[craft-svg]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/svg'
	[craft-texture]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/texture'
	[craft-theme-store]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/theme-store'
	[craft-theme]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/theme'
	[craft-tiff]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/tiff'
	[craft-tracked]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/update'
	[craft-wayland]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/wayland'
	[craft-win32]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%/crates/gdi'
	[craft-wordmodel]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/wordmodel'
	[craft-xls]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/xls'
	[craft-xlsx]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/xlsx'
	[craft-xml]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/crates/zip'
	[ecolor]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;327a96f97134fe6b677b902a02534d4583043c4c;egui-%commit%/crates/epaint_default_fonts'
	[hayro-cmap]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro-cmap'
	[hayro-interpret]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro-interpret'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro-jbig2'
	[hayro-postscript]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro-postscript'
	[hayro-syntax]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro-syntax'
	[hayro]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/hayro'
	[indd]='https://github.com/storytold/indd-utils;7f3060e5bce78d21ea70e0d5eacb96edce15dfbe;indd-utils-%commit%'
	[krilla]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/krilla'
	[linesweeper]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/linesweeper'
	[vello_common]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/vello_common'
	[vello_cpu]='https://github.com/storytold/craft-libs;4b2db88329881496f2c1311ec43f22f86d582008;craft-libs-%commit%/vendor/vello_cpu'
	[winit]='https://github.com/storytold/winit;60d49bec0ab21a0f085dd0f89587771d42fdeda4;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source page layout and print design application, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/designcraft https://github.com/storytold/designcraft"
SRC_URI="
	https://github.com/storytold/designcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/switch87/snakebyte-overlay/releases/download/distfiles/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( MIT Apache-2.0 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT MPL-2.0 Unicode-3.0
	Unicode-DFS-2016 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
RDEPEND="
	!media-gfx/designcraft-bin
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

QA_FLAGS_IGNORED="usr/bin/designcraft usr/bin/designcraft-cli"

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
	cargo_src_compile -p designcraft -p designcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{designcraft,designcraft-cli}

	local id=ai.storyteller.designcraft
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
