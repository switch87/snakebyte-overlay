# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/behavior'
	[craft-browse]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/browse'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/codepage'
	[craft-color-transform]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/color-transform'
	[craft-color-ui]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/color-ui'
	[craft-color]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/color'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/control'
	[craft-crop-geom]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/crop-geom'
	[craft-crw]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/crw'
	[craft-dds]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/dds'
	[craft-develop-model]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/develop-model'
	[craft-develop]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/develop'
	[craft-dialogs]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/dialogs'
	[craft-docpath]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/docpath'
	[craft-draw]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/draw'
	[craft-flags]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/font-catalog'
	[craft-font-manager]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/font-manager'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/font-os-windows'
	[craft-font-store]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/font-store'
	[craft-font-subset]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/font-subset'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/fonts-build'
	[craft-gainmap]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/gainmap'
	[craft-geom]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/geom'
	[craft-gif]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/gif'
	[craft-heif]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/heif'
	[craft-host]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/host'
	[craft-http-url]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/http-url'
	[craft-i18n]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/i18n'
	[craft-image-codecs]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/image-codecs'
	[craft-imaging]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/imaging'
	[craft-jpeg]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/jpeg'
	[craft-jsonrpc]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/jsonrpc'
	[craft-jxl]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/jxl'
	[craft-keymap]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/keymap'
	[craft-layers]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/layers'
	[craft-media]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/media'
	[craft-menu]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/menu'
	[craft-metadata]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/metadata'
	[craft-mime]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/mime'
	[craft-naming]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/naming'
	[craft-nightly]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/nightly'
	[craft-pages]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/pages'
	[craft-pathops]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/pathops'
	[craft-pdf]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/platform'
	[craft-plist]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/plist'
	[craft-print]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/print'
	[craft-psd]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/psd'
	[craft-quit]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/quit'
	[craft-raw]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/raw'
	[craft-review]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/review'
	[craft-settings]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/settings'
	[craft-sniff]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/sniff'
	[craft-sqlite]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/sqlite'
	[craft-stream-codecs]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/stream-codecs'
	[craft-svg]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/svg'
	[craft-table]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/table'
	[craft-text]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/text'
	[craft-texture]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/texture'
	[craft-theme-editor]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/theme-editor'
	[craft-theme-store]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/theme-store'
	[craft-theme]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/theme'
	[craft-tiff]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/tiff'
	[craft-time]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/update'
	[craft-video]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/video'
	[craft-win32]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%/crates/gdi'
	[craft-xml]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/zip'
	[craft]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/crates/craft'
	[ecolor]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;f911a070a7083bfb9b470d4aa9fd3497fc48a0ca;egui-%commit%/crates/epaint_default_fonts'
	[harfbuzz-subset-sys]='https://github.com/storytold/harfbuzz;f32ed1e548eaa8852bff47e49a90629a013a2faa;harfbuzz-%commit%/rust/harfbuzz-subset-sys'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;ef61dfcc77558e2c2caea9664c19b35c31a54456;craft-libs-%commit%/vendor/hayro-jbig2'
	[winit]='https://github.com/storytold/winit;60d49bec0ab21a0f085dd0f89587771d42fdeda4;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source photo organiser and raw developer, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/lightcraft https://github.com/storytold/lightcraft"
SRC_URI="
	https://github.com/storytold/lightcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/switch87/snakebyte-overlay/releases/download/distfiles/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( MIT Apache-2.0 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT Old-MIT MPL-2.0 UoI-NCSA
	Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+avif +jpegxl"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
RDEPEND="
	!media-gfx/lightcraft-bin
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

QA_FLAGS_IGNORED="usr/bin/lightcraft usr/bin/lightcraft-cli"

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
	# lightcraft-codecs enables avif and jxl by default and every crate inherits the
	# workspace dependency; turn the defaults off so the USE flags decide.
	local dep='lightcraft-codecs = { path = "crates/codecs"'
	sed -i "s|^${dep} }|${dep}, default-features = false }|" Cargo.toml || die
	grep -q 'crates/codecs", default-features = false' Cargo.toml || die "Cargo.toml changed"
}

src_configure() {
	local myfeatures=(
		lightcraft-codecs/parallel
		$(usev avif lightcraft-codecs/avif)
		$(usev jpegxl lightcraft-codecs/jxl)
	)
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p lightcraft -p lightcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{lightcraft,lightcraft-cli}

	local id=ai.storyteller.lightcraft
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
