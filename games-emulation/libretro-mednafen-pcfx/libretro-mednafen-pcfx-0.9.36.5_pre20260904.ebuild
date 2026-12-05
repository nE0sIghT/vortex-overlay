# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/beetle-pcfx-libretro"
LIBRETRO_COMMIT_SHA="c1650bad5fbdcc3c3ccd45e29e3983e1ccf16cff"

inherit libretro-core

DESCRIPTION="Standalone port of Mednafen PCFX to libretro"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"
