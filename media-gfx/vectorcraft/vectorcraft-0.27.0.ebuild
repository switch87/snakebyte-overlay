# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# craft-fonts commit the upstream release embeds (release workflow)
CRAFT_FONTS_COMMIT="16bbfc3d451fad51971ca3f2a28c1e69e279b67c"
RUST_MIN_VER="1.100.0"

CRATES="
"

declare -A GIT_CRATES=(
	[acadrust]='https://github.com/storytold/acadrust;468b9d8e317755209020d5d3f2f1c8a76210c47f;acadrust-%commit%'
	[craft-affinity]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/affinity'
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/behavior'
	[craft-browse]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/browse'
	[craft-cdr]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/cdr'
	[craft-cfb]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/codepage'
	[craft-color-transform]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/color-transform'
	[craft-color-ui]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/color-ui'
	[craft-color]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/color'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/control'
	[craft-crop-geom]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/crop-geom'
	[craft-dds]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/dds'
	[craft-develop-model]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/develop-model'
	[craft-dialogs]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/dialogs'
	[craft-doc]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/doc'
	[craft-docpath]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/docpath'
	[craft-document-bundle]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/document-bundle'
	[craft-draw]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/draw'
	[craft-dwg]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/dwg'
	[craft-dxf]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/dxf'
	[craft-ecproj-format]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ecproj-format'
	[craft-eps]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/eps'
	[craft-flags]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/font-catalog'
	[craft-font-info]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/font-info'
	[craft-font-manager]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/font-manager'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/font-os-windows'
	[craft-font-store]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/font-store'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/fonts-build'
	[craft-geom]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/geom'
	[craft-gif]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/gif'
	[craft-gzip]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/gzip'
	[craft-host]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/i18n'
	[craft-image-codecs]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/image-codecs'
	[craft-imaging]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/imaging'
	[craft-jpeg]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/jpeg'
	[craft-jsonrpc]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/jsonrpc'
	[craft-jxl]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/jxl'
	[craft-keymap]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/keymap'
	[craft-layers]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/layers'
	[craft-media]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/media'
	[craft-menu]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/menu'
	[craft-metadata]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/metadata'
	[craft-metafile]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/metafile'
	[craft-mime]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/mime'
	[craft-naming]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/naming'
	[craft-nightly]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/nightly'
	[craft-objects]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/objects'
	[craft-pages]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/pages'
	[craft-pathops]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/pathops'
	[craft-pbr]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/pbr'
	[craft-pcraft-format]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/pcraft-format'
	[craft-pdf]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/platform'
	[craft-plist]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/plist'
	[craft-plotter]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/plotter'
	[craft-png]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/png'
	[craft-print]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/print'
	[craft-proof]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/proof'
	[craft-ps]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ps'
	[craft-psd]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/psd'
	[craft-quit]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/quit'
	[craft-raster3d]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/raster3d'
	[craft-review]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/review'
	[craft-settings]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/settings'
	[craft-stream-codecs]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/stream-codecs'
	[craft-svg]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/svg'
	[craft-table]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/table'
	[craft-tablet]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/tablet'
	[craft-testkit]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/testkit'
	[craft-text]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/text'
	[craft-texture]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/texture'
	[craft-theme-store]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/theme-store'
	[craft-theme]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/theme'
	[craft-tiff]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/tiff'
	[craft-time]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/update'
	[craft-vectorcraft-format]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/vectorcraft-format'
	[craft-wayland]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/wayland'
	[craft-web-api]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/web-api'
	[craft-web-host]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/web-host'
	[craft-win32]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%/crates/gdi'
	[craft-xml]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/zip'
	[craft]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/crates/craft'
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
	[hayro-cmap]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/hayro-cmap'
	[hayro-interpret]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/hayro-interpret'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/hayro-jbig2'
	[hayro-postscript]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/hayro-postscript'
	[hayro-syntax]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/hayro-syntax'
	[krilla]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/krilla'
	[linesweeper]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/linesweeper'
	[skrifa]='https://github.com/storytold/craft-libs;98f178f25fc331ed06c91f17f8c5dab3624b22d8;craft-libs-%commit%/vendor/skrifa'
	[winit]='https://github.com/storytold/winit;60d49bec0ab21a0f085dd0f89587771d42fdeda4;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;08c5460c2874b07cb05ac77a593db10803ac6b05;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source vector illustration editor (SVG, PDF), written in Rust"
HOMEPAGE="https://getartcraft.com/apps/vectorcraft https://github.com/storytold/vectorcraft"
SRC_URI="
	https://github.com/storytold/vectorcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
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
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT MPL-2.0 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+cjk"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
RDEPEND="
	!media-gfx/vectorcraft-bin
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

QA_FLAGS_IGNORED="usr/bin/vectorcraft usr/bin/vectorcraft-cli"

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
	cargo_src_compile -p vectorcraft -p vectorcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{vectorcraft,vectorcraft-cli}

	local id=ai.storyteller.vectorcraft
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
