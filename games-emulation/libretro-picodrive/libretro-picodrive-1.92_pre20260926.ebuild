# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/picodrive"
LIBRETRO_COMMIT_SHA="1890c2932234c9d30f4cd3851d02228baae8f09e"
DR_LIBS_COMMIT_SHA="dd762b861ecadf5ddd5fb03e9ca1db6707b54fbb"
EMU2413_COMMIT_SHA="a2dfc20ff507e4fd075cd325620bcea655e2c1f7"
LIBPICOFE_COMMIT_SHA="9ed5822606dd7ff20a782a882e8fd611cb53ba88"
CYCLONE68000_COMMIT_SHA="3ac7cf1bdeecb60e2414980e8dc72ff092f69769"
LIBCHDR_COMMIT_SHA="e62ac5995b1c7ef65ece35293914843b8ee57d49"

inherit libretro-core

DESCRIPTION="Fast MegaDrive/MegaCD/32X emulator"
SRC_URI="
	https://github.com/${LIBRETRO_REPO_NAME}/archive/${LIBRETRO_COMMIT_SHA}.tar.gz -> ${P}.tar.gz
	https://github.com/mackron/dr_libs/archive/${DR_LIBS_COMMIT_SHA}.tar.gz -> ${P}-dr_libs.tar.gz
	https://github.com/digital-sound-antiques/emu2413/archive/${EMU2413_COMMIT_SHA}.tar.gz -> ${P}-emu2413.tar.gz
	https://github.com/irixxxx/libchdr/archive/${LIBCHDR_COMMIT_SHA}.tar.gz -> ${P}-libchdr.tar.gz
	https://github.com/irixxxx/libpicofe/archive/${LIBPICOFE_COMMIT_SHA}.tar.gz -> ${P}-libpicofe.tar.gz
	https://github.com/irixxxx/cyclone68000/archive/${CYCLONE68000_COMMIT_SHA}.tar.gz -> ${P}-cyclone68000.tar.gz
"

LICENSE="XMAME"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="
	app-arch/zstd:=
	media-libs/libogg:=
	media-libs/libvorbis:=
	virtual/zlib:=
"
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/${P}-system-compression.patch" )

src_unpack() {
	default

	declare -A libraries=(
		[dr_libs]=platform/common/dr_libs
		[emu2413]=pico/sound/emu2413
		[libchdr]=pico/cd/libchdr
		[libpicofe]=platform/libpicofe
		[cyclone68000]=cpu/cyclone
	)

	for library in "${!libraries[@]}"; do
		local commit_variable="${library^^}_COMMIT_SHA"
		mv "${WORKDIR}/${library}-${!commit_variable}"/* \
			"${S}/${libraries[$library]}/" || die
	done
}

src_configure() {
	:
}

src_prepare() {
	default
	sed -i -e 's/ -O[0-9]//g' Makefile Makefile.libretro || die
}

src_compile() {
	local myemakeargs=(
		GIT_REVISION="-${LIBRETRO_COMMIT_SHA:0:7}"
		PLATFORM_TREMOR=0
		PLATFORM_ZLIB=0
	)
	libretro-core_src_compile
}
