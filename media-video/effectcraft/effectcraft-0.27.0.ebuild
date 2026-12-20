# Copyright 2026 Gert Pellin
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

CRATES="
"

declare -A GIT_CRATES=(
	[cpal]='https://github.com/storytold/cpal;46a1628163deed5c3304e042897cf061df6e6ab1;cpal-%commit%'
	[craft-aaf]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/aaf'
	[craft-aep]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/aep'
	[craft-ai-agents]='https://github.com/storytold/craft-ai-integrations;d94a3593adcff504eaaad9e5aee4c84fd2f07a72;craft-ai-integrations-%commit%/crates/app/ai-agents'
	[craft-appkit]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/appkit'
	[craft-atomic]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/atomic'
	[craft-audio]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/audio'
	[craft-automation]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/automation'
	[craft-behavior]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/behavior'
	[craft-cfb]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/cfb'
	[craft-cloud-ui]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/cloud-ui'
	[craft-cms]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/cms'
	[craft-codepage]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/codepage'
	[craft-color-transform]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/color-transform'
	[craft-color]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/color'
	[craft-control-protocol]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/control-protocol'
	[craft-control]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/control'
	[craft-dds]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/dds'
	[craft-doc]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/doc'
	[craft-docpath]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/docpath'
	[craft-dpx]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/dpx'
	[craft-ecproj-format]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ecproj-format'
	[craft-eps]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/eps'
	[craft-exr]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/exr'
	[craft-flags]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/flags'
	[craft-font-catalog]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/font-catalog'
	[craft-fonts-build]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/fonts-build'
	[craft-frame]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/frame'
	[craft-geom]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/geom'
	[craft-gif]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/gif'
	[craft-hdr]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/hdr'
	[craft-host]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/host'
	[craft-i18n]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/i18n'
	[craft-image-codecs]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/image-codecs'
	[craft-jpeg]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/jpeg'
	[craft-jsonrpc]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/jsonrpc'
	[craft-keymap]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/keymap'
	[craft-lottie]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/lottie'
	[craft-media-source]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/media-source'
	[craft-media]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/media'
	[craft-mesh]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/mesh'
	[craft-metadata]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/metadata'
	[craft-mime]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/mime'
	[craft-nightly]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/nightly'
	[craft-pathops]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/pathops'
	[craft-pcraft-format]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/pcraft-format'
	[craft-pdf]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/pdf'
	[craft-platform]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/platform'
	[craft-preview-policy]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/preview-policy'
	[craft-prproj]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/prproj'
	[craft-ps]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ps'
	[craft-psd]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/psd'
	[craft-quit]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/quit'
	[craft-raw]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/raw'
	[craft-settings]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/settings'
	[craft-sniff]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/sniff'
	[craft-svg]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/svg'
	[craft-texture]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/texture'
	[craft-tga]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/tga'
	[craft-theme]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/theme'
	[craft-tiff]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/tiff'
	[craft-time]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/time'
	[craft-timeline]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/timeline'
	[craft-tracked]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/tracked'
	[craft-ui-canvas]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-canvas'
	[craft-ui-contract]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-contract'
	[craft-ui-macros]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-macros'
	[craft-ui-panels]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-panels'
	[craft-ui-patterns]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-patterns'
	[craft-ui-shell]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-shell'
	[craft-ui-widgets]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui-widgets'
	[craft-ui]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/ui'
	[craft-update]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/update'
	[craft-vectorcraft-format]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/vectorcraft-format'
	[craft-video]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/video'
	[craft-webp]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/webp'
	[craft-win32]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/win32'
	[craft-window]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/window'
	[craft-xml]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/xml'
	[craft-y4m]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/y4m'
	[craft-zip]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/crates/zip'
	[ecolor]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui_glow'
	[egui_kittest]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/egui_kittest'
	[emath]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/emath'
	[epaint]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/storytold/egui;dab3e05b3ee4636814834c5d846e12ebcf133dc6;egui-%commit%/crates/epaint_default_fonts'
	[filmcraft-bitstream]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/bitstream'
	[filmcraft-cfb]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/cfb'
	[filmcraft-codecs]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/codecs'
	[filmcraft-color]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/color'
	[filmcraft-dng]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/dng'
	[filmcraft-frame]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/frame'
	[filmcraft-geom]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/geom'
	[filmcraft-interchange]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/interchange'
	[filmcraft-isobmff]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/isobmff'
	[filmcraft-matroska]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/matroska'
	[filmcraft-media]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/media'
	[filmcraft-project]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/project'
	[filmcraft-time]='https://github.com/storytold/filmcraft;0b5bcb0c69209a7e224a3752d76fe932ae82191e;filmcraft-%commit%/crates/time'
	[hayro-jbig2]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/vendor/hayro-jbig2'
	[hayro-syntax]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/vendor/hayro-syntax'
	[linesweeper]='https://github.com/storytold/craft-libs;a754ce614e68eaa6f767c8ede383085666f89264;craft-libs-%commit%/vendor/linesweeper'
	[winit]='https://github.com/storytold/winit;60d49bec0ab21a0f085dd0f89587771d42fdeda4;winit-%commit%'
)

inherit cargo desktop xdg

DESCRIPTION="Open-source motion graphics and visual effects compositor, written in Rust"
HOMEPAGE="https://getartcraft.com/apps/effectcraft https://github.com/storytold/effectcraft"
SRC_URI="
	https://github.com/storytold/effectcraft/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/switch87/snakebyte-overlay/releases/download/distfiles/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( MIT Apache-2.0 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 IJG ISC MIT MPL-2.0 UoI-NCSA Unicode-3.0
	ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+pipewire"

# winit/wgpu dlopen() the windowing and GPU libraries at runtime.
# Sound goes through ALSA's "default" device; on a PipeWire system that needs
# PipeWire's ALSA config in /etc/alsa/conf.d (USE=pipewire-alsa).
RDEPEND="
	!media-video/effectcraft-bin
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

QA_FLAGS_IGNORED="usr/bin/effectcraft usr/bin/effectcraft-cli"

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
	cargo_src_compile -p effectcraft -p effectcraft-cli
}

src_install() {
	dobin "$(cargo_target_dir)"/{effectcraft,effectcraft-cli}

	local id=ai.storyteller.effectcraft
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
