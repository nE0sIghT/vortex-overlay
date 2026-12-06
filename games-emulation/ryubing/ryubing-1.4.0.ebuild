# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DOTNET_PKG_COMPAT=10.0
LIBHAC_VERSION="0.21.0-alpha.133"
MY_COMMIT="a2b812725bc48c27f7bab7cf45b3c41a127f1019"
GAMEPAD_DB_COMMIT="7593c5fe37f730b9a0dba7f60e1cb2d22ee6e4de"
GAMEPAD_DB="SDL_GameControllerDB-${GAMEPAD_DB_COMMIT}"
NUGETS="
	avalonia.angle.windows.natives@2.1.27548.20260419
	avalonia.buildservices@11.3.2
	avalonia.controls.colorpicker@12.0.0
	avalonia.controls.datagrid@12.1.2
	avalonia.desktop@12.1.1
	avalonia.freedesktop.atspi@12.1.1
	avalonia.freedesktop@12.1.1
	avalonia.harfbuzz@12.1.1
	avalonia.markup.xaml.loader@12.1.1
	avalonia.native@12.1.1
	avalonia.remote.protocol@12.1.1
	avalonia.skia@12.1.1
	avalonia.win32@12.1.1
	avalonia.x11@12.1.1
	avalonia@12.1.1
	commandlineparser@2.9.1
	communitytoolkit.mvvm@8.4.2
	concentus@2.2.2
	csfastfloat@4.1.5
	discordrichpresence@1.6.1.70
	dynamicdata@9.4.33
	excss@4.3.1
	fluentavaloniaui@3.0.2
	gommon@2.8.1.2
	harfbuzzsharp.nativeassets.linux@8.3.1.3
	harfbuzzsharp.nativeassets.macos@8.3.1.3
	harfbuzzsharp.nativeassets.webassembly@8.3.1.3
	harfbuzzsharp.nativeassets.win32@8.3.1.3
	harfbuzzsharp@8.3.1.3
	humanizer.core.af@3.0.10
	humanizer.core.ar@3.0.10
	humanizer.core.az@3.0.10
	humanizer.core.bg@3.0.10
	humanizer.core.bn@3.0.10
	humanizer.core.ca@3.0.10
	humanizer.core.cs@3.0.10
	humanizer.core.da@3.0.10
	humanizer.core.de@3.0.10
	humanizer.core.el@3.0.10
	humanizer.core.es@3.0.10
	humanizer.core.fa@3.0.10
	humanizer.core.fi@3.0.10
	humanizer.core.fil@3.0.10
	humanizer.core.fr@3.0.10
	humanizer.core.he@3.0.10
	humanizer.core.hr@3.0.10
	humanizer.core.hu@3.0.10
	humanizer.core.hy@3.0.10
	humanizer.core.id@3.0.10
	humanizer.core.is@3.0.10
	humanizer.core.it@3.0.10
	humanizer.core.ja@3.0.10
	humanizer.core.ko@3.0.10
	humanizer.core.ku@3.0.10
	humanizer.core.lb@3.0.10
	humanizer.core.lt@3.0.10
	humanizer.core.lv@3.0.10
	humanizer.core.ms@3.0.10
	humanizer.core.mt@3.0.10
	humanizer.core.nb@3.0.10
	humanizer.core.nl@3.0.10
	humanizer.core.pl@3.0.10
	humanizer.core.pt-br@3.0.10
	humanizer.core.pt@3.0.10
	humanizer.core.ro@3.0.10
	humanizer.core.ru@3.0.10
	humanizer.core.sk@3.0.10
	humanizer.core.sl@3.0.10
	humanizer.core.sr-latn@3.0.10
	humanizer.core.sr@3.0.10
	humanizer.core.sv@3.0.10
	humanizer.core.th@3.0.10
	humanizer.core.tr@3.0.10
	humanizer.core.uk@3.0.10
	humanizer.core.uz-cyrl-uz@3.0.10
	humanizer.core.uz-latn-uz@3.0.10
	humanizer.core.vi@3.0.10
	humanizer.core.zh-cn@3.0.10
	humanizer.core.zh-hans@3.0.10
	humanizer.core.zh-hant@3.0.10
	humanizer.core@3.0.10
	humanizer@3.0.10
	microcom.runtime@0.11.6
	microsoft.bcl.cryptography@10.0.2
	microsoft.codeanalysis.analyzers@3.3.4
	microsoft.codeanalysis.common@4.9.2
	microsoft.codeanalysis.csharp@4.9.2
	microsoft.dotnet.platformabstractions@3.1.6
	microsoft.extensions.dependencyinjection.abstractions@8.0.0
	microsoft.extensions.dependencymodel@9.0.9
	microsoft.extensions.logging.abstractions@8.0.0
	microsoft.identitymodel.abstractions@8.19.1
	microsoft.identitymodel.jsonwebtokens@8.19.1
	microsoft.identitymodel.logging@8.19.1
	microsoft.identitymodel.tokens@8.19.1
	microsoft.io.recyclablememorystream@3.0.1
	microsoft.netcore.platforms@1.1.0
	msgpack.cli@1.0.1
	netcoreserver@8.0.7
	netstandard.library@2.0.3
	newtonsoft.json@13.0.1
	open.nat.v2@3.2.1
	opentk.audio.openal@4.9.4
	opentk.core@4.9.4
	opentk.graphics@4.9.4
	opentk.mathematics@4.9.4
	optris.icons.avalonia.fontawesome@12.0.7
	optris.icons.avalonia.materialdesign@12.0.7
	optris.icons.avalonia@12.0.7
	ryujinx.audio.openal@1.25.2
	ryujinx.graphics.nvdec.dependencies.allarch@6.1.4-build6
	ryujinx.graphics.vulkan.moltenvk@1.4.2-ryujinx.5
	ryujinx.sdl3-cs@2026.707.0
	ryujinx.systems.update.common@2.0.11
	ryujinx.updateclient@2.0.11
	securifybv.propertystore@0.1.0
	securifybv.shelllink@0.1.0
	sep@0.15.0
	sharpcompress@0.50.0
	shimskiasharp@5.1.1
	silk.net.core@2.23.0
	silk.net.shaderc.native@2.23.0
	silk.net.shaderc@2.23.0
	silk.net.vulkan.extensions.ext@2.23.0
	silk.net.vulkan.extensions.khr@2.23.0
	silk.net.vulkan@2.23.0
	skiasharp.nativeassets.linux.nodependencies@3.119.4
	skiasharp.nativeassets.linux@3.119.4
	skiasharp.nativeassets.macos@3.119.4
	skiasharp.nativeassets.webassembly@3.119.4
	skiasharp.nativeassets.win32@3.119.4
	skiasharp@3.119.4
	spb@0.0.4-build32
	svg.animation@5.1.1
	svg.controls.avalonia@12.0.0.13
	svg.controls.skia.avalonia@12.0.0.13
	svg.custom@5.1.1
	svg.model@5.1.1
	svg.scenegraph@5.1.1
	svg.skia@5.1.1
	system.buffers@4.5.1
	system.codedom@4.4.0
	system.collections.immutable@8.0.0
	system.io.hashing@10.0.9
	system.memory@4.5.5
	system.numerics.vectors@4.4.0
	system.reactive@6.1.0
	system.reflection.metadata@8.0.0
	system.runtime.compilerservices.unsafe@6.0.0
	system.text.encoding.codepages@8.0.0
	system.threading.tasks.extensions@4.5.4
	tmds.dbus.protocol@0.94.1
"

inherit desktop dotnet-pkg-base xdg

DESCRIPTION="Nintendo Switch emulator continued from Ryujinx"
HOMEPAGE="https://git.ryujinx.app/projects/Ryubing"
SRC_URI="
	https://git.ryujinx.app/projects/Ryubing/archive/${PV}.tar.gz -> ${P}.tar.gz
	https://git.ryujinx.app/api/packages/projects/nuget/package/ryujinx.libhac/${LIBHAC_VERSION}/ryujinx.libhac.${LIBHAC_VERSION}.nupkg
	https://github.com/mdqinc/SDL_GameControllerDB/archive/${GAMEPAD_DB_COMMIT}.tar.gz -> ${GAMEPAD_DB}.tar.gz
	${NUGET_URIS}
"
S="${WORKDIR}/${PN}"

LICENSE="MIT Apache-2.0 BSD BSD-2 LGPL-2.1+ LGPL-3+ OFL-1.1 ZLIB"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"

RDEPEND="
	${DOTNET_PKG_RDEPS}
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/libglvnd[X]
	media-libs/libpulse
	media-libs/openal
	media-libs/vulkan-loader
	virtual/jack
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXext
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libxcb
	x11-libs/libxkbcommon
"
BDEPEND="${DOTNET_PKG_BDEPS}"

QA_PREBUILT="
	usr/lib*/${PN}/Ryujinx
	usr/lib*/${PN}/*.so*
"

PATCHES=(
	"${FILESDIR}/${P}-local-gamepad-db.patch"
	"${FILESDIR}/${P}-discord-opt-in.patch"
)

pkg_setup() {
	dotnet-pkg-base_setup
}

src_unpack() {
	unpack "${P}.tar.gz" "${GAMEPAD_DB}.tar.gz"
	nuget_link-nuget-archives
	nuget_link-system-nugets
}

src_prepare() {
	default
	dotnet-pkg-base_remove-global-json
	nuget_writeconfig "${S}/nuget.config"
	sed -i -e 's/^Name=Ryujinx$/Name=Ryubing/' \
		-e 's/^Exec=Ryujinx\.sh /Exec=ryubing /' \
		distribution/linux/app.ryujinx.Ryujinx.desktop || die
}

src_configure() {
	dotnet-pkg-base_restore src/Ryujinx/Ryujinx.csproj \
		-p:Configuration=Release \
		-p:RuntimeIdentifiers="${DOTNET_PKG_RUNTIME}" \
		-p:SelfContained=false \
		-p:PublishSingleFile=false \
		-p:PublishTrimmed=false \
		-p:NuGetAudit=false
}

src_compile() {
	export AVALONIA_TELEMETRY_OPTOUT=1
	edotnet publish src/Ryujinx/Ryujinx.csproj --no-restore \
		--configuration Release --runtime "${DOTNET_PKG_RUNTIME}" \
		--output "${DOTNET_PKG_OUTPUT}" -maxCpuCount:"$(makeopts_jobs)" \
		-p:RuntimeIdentifiers="${DOTNET_PKG_RUNTIME}" \
		-p:SelfContained=false \
		-p:PublishSingleFile=false \
		-p:PublishTrimmed=false \
		-p:Version="${PV}" \
		-p:SourceRevisionId="${MY_COMMIT:0:7}" \
		-p:ExtraDefineConstants=DISABLE_UPDATER
}

src_install() {
	local libdir="/usr/$(get_libdir)/${PN}"
	rm "${DOTNET_PKG_OUTPUT}"/{LICENSE.txt,THIRDPARTY.md,Ryujinx.sh} || die
	rm -r "${DOTNET_PKG_OUTPUT}/mime" || die

	insinto "${libdir}"
	doins -r "${DOTNET_PKG_OUTPUT}/."
	doins "${WORKDIR}/${GAMEPAD_DB}/gamecontrollerdb.txt"
	fperms +x "${libdir}/Ryujinx"

	dotnet-pkg-base_append-launchervar "DOTNET_EnableAlternateStackCheck=1"
	dotnet-pkg-base_dolauncher "${libdir}/Ryujinx" ryubing
	dosym -r /usr/bin/ryubing /usr/bin/ryujinx

	domenu distribution/linux/app.ryujinx.Ryujinx.desktop
	newicon -s 256 distribution/misc/Logo.png app.ryujinx.Ryujinx.png
	insinto /usr/share/mime/packages
	newins distribution/linux/mime/Ryujinx.xml app.ryujinx.Ryujinx.xml
	dodoc distribution/legal/THIRDPARTY.md
	newdoc "${WORKDIR}/${GAMEPAD_DB}/LICENSE" SDL_GameControllerDB.LICENSE
}
