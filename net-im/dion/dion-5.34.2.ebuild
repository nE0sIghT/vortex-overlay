# Copyright 1999-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit optfeature pax-utils unpacker xdg

DESCRIPTION="Video conferencing and web conferencing service"
HOMEPAGE="https://dion.vc/"
SRC_URI="https://static.dion.vc/desktop_app/${PN}_${PV}_amd64.deb"
S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror splitdebug"

RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	sys-apps/util-linux
	virtual/libudev
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXcursor
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/libnotify
	x11-libs/pango
	x11-misc/xdg-utils
"

QA_PREBUILT="
	opt/Dion/chrome-sandbox
	opt/Dion/chrome_crashpad_handler
	opt/Dion/dion
	opt/Dion/libffmpeg.so
	opt/Dion/libvk_swiftshader.so
	opt/Dion/libvulkan.so.1
"

src_prepare() {
	default
	rm opt/Dion/{LICENSE.electron.txt,LICENSES.chromium.html} || die
}

src_install() {
	mv usr/share/doc/${PN} usr/share/doc/${PF} || die
	gunzip usr/share/doc/${PF}/changelog.gz || die

	insinto /
	doins -r usr
	doins -r opt
	local f
	for f in ${QA_PREBUILT}; do
		fperms +x "/${f}"
	done

	fperms u+s /opt/Dion/chrome-sandbox

	pax-mark -m "${ED}"/opt/Dion/${PN}

	dosym ../../opt/Dion/${PN} /usr/bin/${PN}
}

pkg_postinst() {
	optfeature "storing passwords via gnome-keyring" app-crypt/libsecret
	optfeature "sound via PulseAudio/PipeWire" media-sound/pulseaudio

	xdg_pkg_postinst
}
