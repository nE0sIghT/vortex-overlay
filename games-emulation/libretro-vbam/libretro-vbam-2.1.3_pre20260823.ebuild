# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/vbam-libretro"
LIBRETRO_COMMIT_SHA="115defb3a318258ab84746d45258a1aec19d0b4b"

inherit libretro-core

DESCRIPTION="A fork of VBA-M with libretro integration"

S="${S}/src/libretro"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"
