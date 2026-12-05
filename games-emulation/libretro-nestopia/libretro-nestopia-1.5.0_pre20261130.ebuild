# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="libretro/nestopia"
LIBRETRO_COMMIT_SHA="d613c2c38f6d30aea69394f62d26a45a8a0932dc"

inherit libretro-core

DESCRIPTION="Nestopia libretro port"

S="${S}/libretro"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64 ~x86"
