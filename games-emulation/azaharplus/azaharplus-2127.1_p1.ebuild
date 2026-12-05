# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake ffmpeg-compat xdg

MY_TAG="AZAHAR_PLUS_${PV%_p1}"
MY_TAG="${MY_TAG//./_}_A"
MY_COMMIT="63fe7bbe554aa30a9e5f00f2a2ff2d47b66724c2"

DESCRIPTION="Nintendo 3DS emulator based on Azahar"
HOMEPAGE="https://github.com/AzaharPlus/AzaharPlus"
SRC_URI="
	https://github.com/AzaharPlus/AzaharPlus/archive/refs/tags/${MY_TAG}.tar.gz -> ${P}.tar.gz
	https://github.com/neobrain/nihstro/archive/f4d8659decbfe5d234f04134b5002b82dc515a44.tar.gz -> ${P}-nihstro.tar.gz
	https://github.com/azahar-emu/soundtouch/archive/9ef8458d8561d9471dd20e9619e3be4cfe564796.tar.gz
		-> ${P}-soundtouch.tar.gz
	https://github.com/azahar-emu/dynarmic/archive/e77b1ba0b7da7cbe93021b01a663acfe7c4dd516.tar.gz
		-> ${P}-dynarmic.tar.gz
	https://github.com/azahar-emu/mcl/archive/5fc4beaf331037649b10625736b41365defb4f50.tar.gz -> ${P}-mcl.tar.gz
	https://github.com/Tessil/robin-map/archive/054ec5ad67440fcd65e0497e5a27ef31f53fcc7f.tar.gz -> ${P}-robin-map.tar.gz
	https://github.com/zyantific/zycore-c/archive/0b2432ced0884fd152b471d97ecf0258ff4d859f.tar.gz -> ${P}-zycore.tar.gz
	https://github.com/zyantific/zydis/archive/bffbb610cfea643b98e87658b9058382f7522807.tar.gz -> ${P}-zydis.tar.gz
	https://github.com/herumi/xbyak/archive/0d67fd1530016b7c56f3cd74b3fca920f4c3e2b4.tar.gz -> ${P}-xbyak.tar.gz
	https://github.com/fmtlib/fmt/archive/e424e3f2e607da02742f73db84873b8084fc714c.tar.gz -> ${P}-fmt.tar.gz
	https://github.com/lsalzman/enet/archive/2662c0de09e36f2a2030ccc2c528a3e4c9e8138a.tar.gz -> ${P}-enet.tar.gz
	https://github.com/benhoyt/inih/archive/5cc5e2c24642513aaa5b19126aad42d0e4e0923e.tar.gz -> ${P}-inih.tar.gz
	https://github.com/arun11299/cpp-jwt/archive/4a970bc302d671476122cbc6b43cc89fbf4a96ec.tar.gz -> ${P}-cpp-jwt.tar.gz
	https://github.com/wwylele/teakra/archive/3d697a18df504f4677b65129d9ab14c7c597e3eb.tar.gz -> ${P}-teakra.tar.gz
	https://github.com/lvandeve/lodepng/archive/0b1d9ccfc2093e5d6620cd9a11d03ee6ff6705f5.tar.gz -> ${P}-lodepng.tar.gz
	https://github.com/facebook/zstd/archive/f8745da6ff1ad1e7bab384bd1f9d742439278e99.tar.gz -> ${P}-zstd.tar.gz
	https://github.com/septag/dds-ktx/archive/c3ca8febc2457ab5c581604f3236a8a511fc2e45.tar.gz -> ${P}-dds-ktx.tar.gz
	https://github.com/KhronosGroup/glslang/archive/fc9889c889561c5882e83819dcaffef5ed45529b.tar.gz
		-> ${P}-glslang.tar.gz
	https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/archive/c788c52156f3ef7bc7ab769cb03c110a53ac8fcb.tar.gz
		-> ${P}-vma.tar.gz
	https://github.com/KhronosGroup/Vulkan-Headers/archive/409c16be502e39fe70dd6fe2d9ad4842ef2c9a53.tar.gz
		-> ${P}-vulkan-headers.tar.gz
	https://github.com/azahar-emu/sirit/archive/37d49d2aa4c0a62f872720d6e5f2eaf90b2c95fa.tar.gz -> ${P}-sirit.tar.gz
	https://github.com/knik0/faad2/archive/216f00e8ddba6f2c64caf481a04f1ddd78b93e78.tar.gz -> ${P}-faad2.tar.gz
	https://github.com/AzaharPlus/compatibility-list/archive/2734b08705556b9d4f50cbd004be7c01ba694c0a.tar.gz
		-> ${P}-compatibility_list.tar.gz
	https://github.com/KhronosGroup/SPIRV-Tools/archive/a62abcb402009b9ca5975e6167c09f237f630e0e.tar.gz
		-> ${P}-spirv-tools.tar.gz
	https://github.com/KhronosGroup/SPIRV-Headers/archive/aa6cef192b8e693916eb713e7a9ccadf06062ceb.tar.gz
		-> ${P}-spirv-headers.tar.gz
	https://github.com/Cyan4973/xxHash/archive/e626a72bc2321cd320e953a0ccf1584cad60f363.tar.gz -> ${P}-xxHash.tar.gz
	https://github.com/cryptopp-modern/cryptopp-modern/archive/8d92d788421483a43e09acf1cd4a2861cb2b8cab.tar.gz
		-> ${P}-cryptopp.tar.gz
	https://github.com/azahar-emu/microtar/archive/5c8004c333ee227549dea21d8d48f775a91fc70f.tar.gz
		-> ${P}-microtar.tar.gz
"
S="${WORKDIR}/AzaharPlus-${MY_TAG}"

LICENSE="GPL-3+ GPL-2+ LGPL-2.1+ BSD Boost-1.0 MIT Apache-2.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"

RDEPEND="
	dev-libs/boost:=
	dev-libs/libzip:=
	dev-libs/openssl:=
	dev-qt/qtbase:6[concurrent,dbus,gui,opengl,widgets]
	dev-qt/qtmultimedia:6[opengl]
	media-libs/cubeb:=
	media-libs/libglvnd
	media-libs/libsdl2[joystick,sound,video]
	media-libs/openal:=
	media-video/ffmpeg-compat:7=
	virtual/libusb:1
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_unpack() {
	unpack "${P}.tar.gz"

	local modules=(
		externals/nihstro
		externals/soundtouch
		externals/dynarmic
		externals/dynarmic/externals/zydis
		externals/dynarmic/externals/zycore
		externals/dynarmic/externals/robin-map
		externals/dynarmic/externals/mcl
		externals/xbyak
		externals/fmt
		externals/enet
		externals/inih/inih
		externals/cpp-jwt
		externals/teakra
		externals/lodepng/lodepng
		externals/zstd
		externals/dds-ktx
		externals/glslang
		externals/vma
		externals/vulkan-headers
		externals/sirit/sirit
		externals/faad2/faad2
		dist/compatibility_list
		externals/spirv-tools
		externals/spirv-headers
		externals/xxHash
		externals/cryptopp
		externals/microtar
	)
	local module
	for module in "${modules[@]}"; do
		mkdir -p "${S}/${module}" || die
		tar -xzf "${DISTDIR}/${P}-${module##*/}.tar.gz" \
			--strip-components=1 -C "${S}/${module}" || die
	done
}

src_prepare() {
	cmake_src_prepare
	sed -i -e 's/^add_subdirectory(libzip EXCLUDE_FROM_ALL)$/find_package(libzip CONFIG REQUIRED GLOBAL)/' \
		externals/CMakeLists.txt || die

	printf '%s' "${MY_COMMIT}" > GIT-COMMIT || die
	printf '%s' "${MY_TAG}" > GIT-TAG || die
}

src_configure() {
	ffmpeg_compat_setup 7
	ffmpeg_compat_add_flags

	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
		-DCITRA_WARNINGS_AS_ERRORS=OFF
		-DENABLE_LTO=OFF
		-DENABLE_QT_UPDATE_CHECKER=OFF
		-DENABLE_TESTS=OFF
		-DUSE_SYSTEM_BOOST=ON
		-DUSE_SYSTEM_CUBEB=ON
		-DUSE_SYSTEM_LIBUSB=ON
		-DUSE_SYSTEM_OPENAL=ON
		-DUSE_SYSTEM_OPENSSL=ON
		-DUSE_SYSTEM_SDL2=ON
	)
	cmake_src_configure
}
