# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# craft-fonts commit the upstream release embeds (release workflow)
CRAFT_FONTS_COMMIT="37827adc41fd165f9a9234ac40f94dbad353aa69"
RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[cpal]='https://github.com/storytold/cpal;ec472292dccc9969d9dfe407adc605b5e61f1e04;cpal-%commit%'
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/behavior'
	[craft-browse]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/browse'
	[craft-cfb]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/codepage'
	[craft-color-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/color-ui'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/control'
	[craft-deckcraft-format]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/deckcraft-format'
	[craft-dialogs]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/dialogs'
	[craft-docpath]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/docpath'
	[craft-draw]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/draw'
	[craft-drawingml]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/drawingml'
	[craft-flags]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-catalog'
	[craft-font-manager]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-manager'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-os-windows'
	[craft-font-store]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/font-store'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/fonts-build'
	[craft-gpu]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/gpu'
	[craft-host]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/i18n'
	[craft-imaging]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/imaging'
	[craft-keymap]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/keymap'
	[craft-layers]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/layers'
	[craft-mcp-server]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/mcp-server'
	[craft-media]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/media'
	[craft-menu]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/menu'
	[craft-metafile]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/metafile'
	[craft-mime]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/mime'
	[craft-nightly]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/nightly'
	[craft-opc]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/opc'
	[craft-pages]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pages'
	[craft-pdf]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/platform'
	[craft-pptx]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/pptx'
	[craft-print]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/print'
	[craft-quit]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/quit'
	[craft-review]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/review'
	[craft-rtf]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/rtf'
	[craft-settings]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/settings'
	[craft-svg]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/svg'
	[craft-table]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/table'
	[craft-text]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/text'
	[craft-theme-editor]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme-editor'
	[craft-theme-store]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme-store'
	[craft-theme]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/theme'
	[craft-time]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/update'
	[craft-video]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/video'
	[craft-web-api]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/web-api'
	[craft-web-host]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/web-host'
	[craft-win32]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;64e7afd4d1483512385012c340ecaaaf0f3beb7f;winprint.rs-%commit%/crates/gdi'
	[craft-xml]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/zip'
	[craft]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/crates/craft'
	[ecolor]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui'
	[egui_glow]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;07c20531f89717e461c0f387dd1f9649553f9321;egui-%commit%/crates/epaint_default_fonts'
	[krilla]='https://github.com/storytold/craft-libs;c7f3ca30aba60683533097983e3a3a18eace6348;craft-libs-%commit%/vendor/krilla'
	[vectorcraft-geom]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/geom'
	[vectorcraft-pathops]='https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/pathops'
	[winit]='https://github.com/storytold/winit;0dfcec0eb62fda5904137a63a6dd0c3d83295f45;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;8ae097ef941b432b0e7671b1ec3a506800e65e57;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source presentation and slide show application, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/deckcraft https://github.com/storytold/deckcraft"
SRC_URI="
	https://github.com/storytold/deckcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	cjk? (
		https://github.com/storytold/craft-fonts/archive/${CRAFT_FONTS_COMMIT}.tar.gz
			-> craft-fonts-${CRAFT_FONTS_COMMIT:0:12}.tar.gz
	)
	https://github.com/switch87/snakebyte-overlay/releases/download/distfiles/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( MIT Apache-2.0 ) cjk? ( OFL-1.1 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 UoI-NCSA Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+cjk +pipewire"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
# Sound goes through ALSA's "default" device; on a PipeWire system that needs
# PipeWire's ALSA config in /etc/alsa/conf.d (USE=pipewire-alsa).
RDEPEND="
	!app-office/deckcraft-bin
	media-libs/alsa-lib
	pipewire? ( media-video/pipewire[pipewire-alsa] )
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
DEPEND="
	media-libs/alsa-lib
"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/deckcraft usr/bin/deckcraft-cli"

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

src_configure() {
	# Embed the fonts like the official releases do; without them the app
	# falls back to the system fonts.
	use cjk && export CRAFT_FONTS_DIR="${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}" CRAFT_FONTS_REQUIRED=1
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p deckcraft -p deckcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{deckcraft,deckcraft-cli}

	local id=ai.storyteller.deckcraft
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
	if use cjk; then
		local lic
		for lic in "${WORKDIR}"/craft-fonts-${CRAFT_FONTS_COMMIT}/fonts/*/OFL.txt; do
			newdoc "${lic}" "OFL-$(basename "$(dirname "${lic}")").txt"
		done
	fi
}
