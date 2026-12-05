# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/SameBoy"
LIBRETRO_COMMIT_SHA="ea667ad79aa28409f034b1fd6da7304e1844750d"

inherit libretro-core

DESCRIPTION="Game Boy and Game Boy Color emulator as a libretro core"
S="${S}/libretro"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"

BDEPEND="
	dev-util/rgbds
	sys-apps/util-linux
"

src_compile() {
	emake -C .. NATIVE_CC="$(tc-getBUILD_CC)" bootroms

	local myemakeargs=(
		"BOOTROMS_DIR=${S}/../build/bin/BootROMs"
		"BIN=${S}"
	)
	libretro-core_src_compile
}
