# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/mupen64plus-libretro-nx"
LIBRETRO_COMMIT_SHA="8623e490a8773fcb6c10f424cebbdb0ac44e88ea"

inherit libretro-core toolchain-funcs

DESCRIPTION="Improved mupen64plus libretro core reimplementation"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="
	media-libs/libpng:=
	virtual/opengl
	virtual/zlib:=
"
BDEPEND="
	dev-lang/nasm
	virtual/pkgconfig
"
DEPEND="${RDEPEND}"

src_prepare() {
	libretro-core_src_prepare
	sed -i 's/\<pkg-config\>/$(PKG_CONFIG)/g' Makefile.common || die
}

src_compile() {
	local ARCH=$(tc-arch)
	if [[ "${ARCH}" == "amd64" ]]; then
		ARCH="x86_64"
	fi

	local myemakeargs=(
		"WITH_DYNAREC=${ARCH}"
		PKG_CONFIG="$(tc-getPKG_CONFIG)"
		SYSTEM_LIBPNG=1
		SYSTEM_ZLIB=1
	)
	libretro-core_src_compile
}
