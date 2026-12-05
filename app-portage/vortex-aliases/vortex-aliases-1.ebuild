# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Simple aliases for use with portage"

HOMEPAGE="https://github.com/nE0sIghT/vortex-overlay"

S="${WORKDIR}"

LICENSE="GPL-3"

SLOT="0"
KEYWORDS="*"

RDEPEND="
	app-portage/eix
	sys-apps/portage
"

src_install() {
	exeinto /usr/bin
	for exe in {ew,pu,upg}; do
		doexe "${FILESDIR}/${exe}"
	done
}
