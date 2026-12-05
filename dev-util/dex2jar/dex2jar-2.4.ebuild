# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_P="dex-tools-v${PV}"

DESCRIPTION="Tools to work with Android DEX files and Java class files"
HOMEPAGE="https://github.com/pxb1988/dex2jar"
SRC_URI="https://github.com/pxb1988/dex2jar/releases/download/v${PV}/${MY_P}.zip"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0 BSD icu || ( CDDL GPL-2-with-classpath-exception )"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="virtual/jre"
BDEPEND="app-arch/unzip"

src_prepare() {
	default

	# Keep Java from loading classes from the caller's working directory.
	sed -i \
		-e 's/^PRGDIR=.*/PRGDIR=$(CDPATH= cd -- "$(dirname -- "$PRG")" \&\& pwd -P) || exit 1/' \
		-e 's/^_classpath="\."$/_classpath=""/' \
		-e 's/${_classpath}:/${_classpath:+${_classpath}:}/' \
		-e 's/${_classpath};/${_classpath:+${_classpath};}/' \
		-- *.sh || die
}

src_install() {
	exeinto "/opt/${PN}"
	doexe *.sh

	exeinto "/opt/${PN}/bin"
	doexe bin/dex-tools

	insinto "/opt/${PN}/lib"
	doins lib/*.jar

	dodoc NOTICE.txt lib/open-source-license.txt
	dosym -r "/opt/${PN}/d2j-dex2jar.sh" /usr/bin/dex2jar
}
