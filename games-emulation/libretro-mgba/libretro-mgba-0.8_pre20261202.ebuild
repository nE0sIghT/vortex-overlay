# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/mgba"
LIBRETRO_COMMIT_SHA="1cf9aba08f86ce07e855cb255bfc254c56e24cd8"

inherit cmake libretro-core

DESCRIPTION="mGBA Game Boy Advance Emulator"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64 ~x86"

src_prepare() {
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_LIBRETRO=ON
		-DBUILD_QT=OFF
		-DBUILD_SDL=OFF
		-DDISABLE_DEPS=ON
		-DSKIP_LIBRARY=ON
	)
	cmake_src_configure
}

src_compile() {
	cmake_src_compile
}

src_install() {
	LIBRETRO_CORE_LIB_FILE="${BUILD_DIR}/mgba_libretro.so" \
		libretro-core_src_install
}
