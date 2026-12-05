# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/pcsx_rearmed"
LIBRETRO_COMMIT_SHA="921faa093e588c892d702b96419af2196f3d08dc"

inherit libretro-core

DESCRIPTION="ARM optimized PCSX fork"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"

src_configure() {
	:
}

src_compile() {
	local myemakeargs=( DYNAREC=lightrec )
	libretro-core_src_compile
}
