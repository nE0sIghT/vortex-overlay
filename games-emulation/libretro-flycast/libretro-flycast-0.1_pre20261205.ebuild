# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

LIBRETRO_REPO_NAME="flyinghead/flycast"
LIBRETRO_COMMIT_SHA="9f4baa92a4fb9c9390e0e04f786a4a46284847aa"

inherit cmake libretro-core

DESCRIPTION="Dreamcast and NAOMI emulator as a libretro core"
SRC_URI="
	https://github.com/${LIBRETRO_REPO_NAME}/archive/${LIBRETRO_COMMIT_SHA}.tar.gz -> ${P}.tar.gz
	https://github.com/flyinghead/libchdr/archive/5f82799f2c8cad1e9cd26d39a0f8d36369a5534b.tar.gz
		-> ${P}-libchdr.tar.gz
	https://github.com/KhronosGroup/glslang/archive/fc9889c889561c5882e83819dcaffef5ed45529b.tar.gz
		-> ${P}-glslang.tar.gz
	https://github.com/KhronosGroup/Vulkan-Headers/archive/b5c8f996196ba4aa6d8f97e52b5d3b6e70f7e4e2.tar.gz
		-> ${P}-vulkan-headers.tar.gz
	https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/archive/1d8f600fd424278486eade7ed3e877c99f0846b1.tar.gz
		-> ${P}-vma.tar.gz
	https://github.com/flyinghead/asio/archive/d3402006e84efb6114ff93e4f2b8508412ed80d5.tar.gz
		-> ${P}-asio.tar.gz
	https://github.com/flyinghead/tinygettext/archive/41572a67f96013691685a38f0032f3c97aa34f79.tar.gz
		-> ${P}-tinygettext.tar.gz
	https://github.com/Grumbel/tinycmmc/archive/9a51e13802d930feb7261ba8876940659b258cb7.tar.gz
		-> ${P}-tinycmmc.tar.gz
	https://github.com/paullouisageneau/libjuice/archive/77daa8befd828046169adbb012d8de928bfdcdd4.tar.gz
		-> ${P}-libjuice.tar.gz
	https://github.com/herumi/xbyak/archive/0d67fd1530016b7c56f3cd74b3fca920f4c3e2b4.tar.gz
		-> ${P}-xbyak.tar.gz
	https://github.com/RetroAchievements/rcheevos/archive/3106e6d3d274b63c59976cb07dda94a292ab45ca.tar.gz
		-> ${P}-rcheevos.tar.gz
"

LICENSE="GPL-2+ BSD MIT ZLIB"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="virtual/opengl"
RDEPEND="${DEPEND}"

src_unpack() {
	unpack "${P}.tar.gz"

	local -A modules=(
		[asio]=asio
		[glslang]=glslang
		[libchdr]=libchdr
		[libjuice]=libjuice
		[rcheevos]=rcheevos
		[tinygettext]=tinygettext
		[vma]=VulkanMemoryAllocator
		[vulkan-headers]=Vulkan-Headers
		[xbyak]=xbyak
	)
	local module
	for module in "${!modules[@]}"; do
		local dest="${S}/core/deps/${modules[${module}]}"
		mkdir -p "${dest}" || die
		tar -xzf "${DISTDIR}/${P}-${module}.tar.gz" \
			--strip-components=1 -C "${dest}" || die
	done
	local tinycmmc="${S}/core/deps/tinygettext/external/tinycmmc"
	mkdir -p "${tinycmmc}" || die
	tar -xzf "${DISTDIR}/${P}-tinycmmc.tar.gz" --strip-components=1 -C "${tinycmmc}" || die
}

src_prepare() {
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
		-DCMAKE_POSITION_INDEPENDENT_CODE=ON
		-DLIBRETRO=ON
		-DUSE_HOST_LIBZIP=OFF
		-DUSE_OPENMP=OFF
	)
	cmake_src_configure
}

src_compile() {
	cmake_src_compile
}

src_install() {
	LIBRETRO_CORE_LIB_FILE="${BUILD_DIR}/flycast_libretro.so" \
		libretro-core_src_install
}
