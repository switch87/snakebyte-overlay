# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# craft-fonts commit the upstream release embeds (CRAFT_FONTS_REF in .github/workflows/release.yml)
CRAFT_FONTS_COMMIT="cc9269cd8d8258785dac603fba3122e5d2556795"
RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[craft-affinity]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/affinity'
	[craft-agent]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/agent'
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/appkit'
	[craft-artcraft-ui]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/artcraft-ui'
	[craft-atomic]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/behavior'
	[craft-browse]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/browse'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/codepage'
	[craft-color-transform]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/color-transform'
	[craft-color-ui]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/color-ui'
	[craft-color]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/color'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/control'
	[craft-crop-geom]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/crop-geom'
	[craft-crs]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/crs'
	[craft-crw]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/crw'
	[craft-cutout]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/cutout'
	[craft-dds]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/dds'
	[craft-develop-model]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/develop-model'
	[craft-develop]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/develop'
	[craft-dialogs]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/dialogs'
	[craft-docpath]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/docpath'
	[craft-draw]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/draw'
	[craft-drawingml]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/drawingml'
	[craft-eps]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/eps'
	[craft-file-formats]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/file-formats'
	[craft-flags]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-catalog'
	[craft-font-cmap]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-cmap'
	[craft-font-info]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-info'
	[craft-font-instructions]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-instructions'
	[craft-font-manager]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-manager'
	[craft-font-os-fontconfig]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-os-fontconfig'
	[craft-font-os-windows]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-os-windows'
	[craft-font-store]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-store'
	[craft-font-subset]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/font-subset'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/fonts-build'
	[craft-geom]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/geom'
	[craft-haptics]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/haptics'
	[craft-heif]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/heif'
	[craft-host]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/i18n'
	[craft-idml]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/idml'
	[craft-image-codecs]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/image-codecs'
	[craft-imaging]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/imaging'
	[craft-ipp]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ipp'
	[craft-jpeg]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/jpeg'
	[craft-jsonrpc]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/jsonrpc'
	[craft-keymap]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/keymap'
	[craft-kra]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/kra'
	[craft-layers]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/layers'
	[craft-mcp]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/mcp'
	[craft-media]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/media'
	[craft-menu]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/menu'
	[craft-metadata]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/metadata'
	[craft-metafile]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/metafile'
	[craft-naming]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/naming'
	[craft-nightly]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/nightly'
	[craft-ora]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ora'
	[craft-pages]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pages'
	[craft-palette]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/palette'
	[craft-pathops]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pathops'
	[craft-pcraft-bundle]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pcraft-bundle'
	[craft-pcraft-format]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pcraft-format'
	[craft-pdf]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pdf'
	[craft-pdn]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/pdn'
	[craft-platform]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/platform'
	[craft-plist]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/plist'
	[craft-png]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/png'
	[craft-print]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/print'
	[craft-proof]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/proof'
	[craft-ps]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ps'
	[craft-psd]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/psd'
	[craft-quit]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/quit'
	[craft-raw]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/raw'
	[craft-review]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/review'
	[craft-settings]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/settings'
	[craft-skrifa]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/craft-skrifa'
	[craft-stream-codecs]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/stream-codecs'
	[craft-svg]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/svg'
	[craft-table]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/table'
	[craft-tablet]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/tablet'
	[craft-testkit]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/testkit'
	[craft-text]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/text'
	[craft-texture]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/texture'
	[craft-theme-store]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/theme-store'
	[craft-theme]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/theme'
	[craft-tiff]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/tiff'
	[craft-time]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/update'
	[craft-wayland]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/wayland'
	[craft-webp]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/webp'
	[craft-win32]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/window'
	[craft-winprint-gdi]='https://github.com/storytold/winprint.rs;bedb1ab87a049abb64f3dd1c2f904138f97d2183;winprint.rs-%commit%/crates/gdi'
	[craft-xcf]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/xcf'
	[craft-xml]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/xml'
	[craft-zip]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/zip'
	[craft]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/crates/craft'
	[ecolor]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;3825167ffcd80f99c1c72993f084d7cd86c50ba9;egui-%commit%/crates/epaint_default_fonts'
	[harfbuzz-subset-sys]='https://github.com/storytold/harfbuzz;cc507829e86aaddaefaf7087a6399dfe76204e77;harfbuzz-%commit%/rust/harfbuzz-subset-sys'
	[hayro-interpret]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/hayro-interpret'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/hayro-jbig2'
	[hayro-syntax]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/hayro-syntax'
	[hayro]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/hayro'
	[linesweeper]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/linesweeper'
	[naga-types]='https://github.com/storytold/wgpu;d8d7971acc8cf7b42f2f45c0bbea5b089b00274e;wgpu-%commit%/naga-types'
	[naga]='https://github.com/storytold/wgpu;d8d7971acc8cf7b42f2f45c0bbea5b089b00274e;wgpu-%commit%/naga'
	[vello_common]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/vello_common'
	[vello_cpu]='https://github.com/storytold/craft-libs;a7a019e1a4b923a2cd3d75f367214e3d56f92c6f;craft-libs-%commit%/vendor/vello_cpu'
	[wgpu-hal]='https://github.com/storytold/wgpu;d8d7971acc8cf7b42f2f45c0bbea5b089b00274e;wgpu-%commit%/wgpu-hal'
	[wgpu-naga-bridge]='https://github.com/storytold/wgpu;d8d7971acc8cf7b42f2f45c0bbea5b089b00274e;wgpu-%commit%/wgpu-naga-bridge'
	[wgpu-types]='https://github.com/storytold/wgpu;d8d7971acc8cf7b42f2f45c0bbea5b089b00274e;wgpu-%commit%/wgpu-types'
	[winit]='https://github.com/storytold/winit;60d49bec0ab21a0f085dd0f89587771d42fdeda4;winit-%commit%'
	[winprint]='https://github.com/storytold/winprint.rs;bedb1ab87a049abb64f3dd1c2f904138f97d2183;winprint.rs-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source layered image editor with PSD support, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/photocraft https://github.com/storytold/photocraft"
SRC_URI="
	https://github.com/storytold/photocraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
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
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT Old-MIT MPL-2.0 UoI-NCSA
	Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="avif +cjk +heif"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
RDEPEND="
	!media-gfx/photocraft-bin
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
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

QA_FLAGS_IGNORED="usr/bin/photocraft usr/bin/photocraft-cli"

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
	# Embed the CJK fonts like the official releases do; without them the
	# app falls back to the system's CJK fonts.
	use cjk && export CRAFT_FONTS_DIR="${WORKDIR}/craft-fonts-${CRAFT_FONTS_COMMIT}" CRAFT_FONTS_REQUIRED=1
	local myfeatures=()
	# AVIF export (ravif/rav1e, pure Rust); off upstream
	use avif && myfeatures+=( photocraft-codecs/avif )
	# HEIC/HEIF decoding (pure Rust); official builds enable it
	use heif && myfeatures+=( photocraft-codecs/heif )
	cargo_src_configure
}

src_compile() {
	cargo_src_compile -p photocraft -p photocraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{photocraft,photocraft-cli}

	local app=ai.storyteller.photocraft
	domenu packaging/linux/${app}.desktop
	insinto /usr/share/mime/packages
	newins packaging/linux/${app}.mime.xml ${app}.xml
	sed -e "s/@VERSION@/${PV}/g" -e "s/@DATE@/$(date -u +%F)/g" \
		packaging/linux/${app}.metainfo.xml.in > "${T}"/${app}.metainfo.xml || die
	insinto /usr/share/metainfo
	doins "${T}"/${app}.metainfo.xml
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
