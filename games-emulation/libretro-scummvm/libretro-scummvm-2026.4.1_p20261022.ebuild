# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/scummvm"
LIBRETRO_COMMIT_SHA="e0ddc60bfabb1efdf1e135006c8914ca59d0596c"

LIBRETRO_DEPS_COMMIT="bab7d258c451c0e7cba4b6a79f1b062c13efff38"
LIBRETRO_COMMON_COMMIT="879c8d507b0b52e77e27d759239c2b5df1e26dfd"

inherit libretro-core

DESCRIPTION="Interpreter for point-and-click adventure games as a libretro core"

SRC_URI="
	https://github.com/${LIBRETRO_REPO_NAME}/archive/${LIBRETRO_COMMIT_SHA}.tar.gz -> ${P}.tar.gz
	https://github.com/libretro/libretro-deps/archive/${LIBRETRO_DEPS_COMMIT}.tar.gz -> ${P}-libretro-deps.tar.gz
	https://github.com/libretro/libretro-common/archive/${LIBRETRO_COMMON_COMMIT}.tar.gz -> ${P}-libretro-common.tar.gz
"
S="${WORKDIR}/scummvm-${LIBRETRO_COMMIT_SHA}/backends/platform/libretro"

LICENSE="GPL-2+ GPL-3+ LGPL-2.1+ BSD BSD-2 MIT ZLIB IJG FTL"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="virtual/zlib:="
DEPEND="${RDEPEND}"

src_unpack() {
	default

	mkdir -p "${S}/deps" || die
	mv "${WORKDIR}/libretro-deps-${LIBRETRO_DEPS_COMMIT}" "${S}/deps/libretro-deps" || die
	mv "${WORKDIR}/libretro-common-${LIBRETRO_COMMON_COMMIT}" "${S}/deps/libretro-common" || die
}

src_prepare() {
	libretro-core_src_prepare
	# The pinned tarballs have already been unpacked into deps.
	sed -i -e '/^submodule_test /,/^endif$/d' dependencies.mk || die
	# Expand each library now and link it after the objects.
	sed -i -e 's/^LDFLAGS +=/LIBS := $(LIBS)/' sharedlib_test.mk || die
}

src_configure() {
	:
}

src_compile() {
	local myemakeargs=( USE_SYSTEM_z=1 )
	libretro-core_src_compile
}
