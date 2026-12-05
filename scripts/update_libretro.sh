#!/bin/bash

# Simple script to bump libretro ebuilds in Vortex overlay
# Author: Yuri Konotopov <ykonotopov@gnome.org>
# Distributed under the terms of the GNU General Public License v2 or (at your opinion) any later version

source /lib/gentoo/functions.sh

PACKAGES=(
	libretro-bsnes
	libretro-common-overlays
	libretro-common-shaders
	libretro-database
	libretro-desmume
	libretro-dosbox-pure
	libretro-flycast
	libretro-genesis-plus-gx
	libretro-glsl-shaders
	libretro-info
	libretro-mednafen-pcfx
	libretro-mednafen-saturn
	libretro-mgba
	libretro-mupen64plus-next
	libretro-nestopia
	libretro-picodrive
	libretro-pcsx-rearmed
	libretro-sameboy
	libretro-scummvm
	libretro-slang-shaders
	libretro-swanstation
	libretro-vbam
	libretro-yabasanshiro
	retroarch-assets
	retroarch-joypad-autoconfig
)

declare -A REPOS=(
	[libretro-common-overlays]=libretro/common-overlays
	[libretro-common-shaders]=libretro/common-shaders
	[libretro-glsl-shaders]=libretro/glsl-shaders
	[libretro-slang-shaders]=libretro/slang-shaders
	[libretro-info]=libretro/libretro-super
)

declare -A BRANCHES=(
	[libretro-mupen64plus-next]=refs/heads/develop
	[libretro-swanstation]=refs/heads/main
	[libretro-yabasanshiro]=refs/heads/yabasanshiro
)

# Update these commits together with their submodule pins.
declare -A MANUAL_BUMPS=(
	[libretro-flycast]=1
	[libretro-picodrive]=1
	[libretro-scummvm]=1
)

ROOT=$(dirname -- "${BASH_SOURCE[0]}")
DATE=$(date +%Y%m%d)

function die() {
	eerror "${1}"
	exit 1
}

function update_package() {
	local PACKAGE_FOLDER="${ROOT}/../games-emulation/${1}"
	if [[ ${MANUAL_BUMPS[$1]} ]]; then
		einfo "${1}: update the main commit and submodule pins together"
		return
	fi

	local CURRENT_EBUILD=$(printf '%s\n' "${PACKAGE_FOLDER}"/*.ebuild | sort -V | tail -n 1)
	[[ -f ${CURRENT_EBUILD} ]] || die "No ebuilds found for ${1}"
	if [[ ! ${CURRENT_EBUILD##*/} =~ _(p|pre)[0-9]{8}\.ebuild$ ]]; then
		einfo "${1}: latest ebuild is a release"
		return
	fi
	local SUFFIX=${BASH_REMATCH[0]} KIND=${BASH_REMATCH[1]}

	local REPO_NAME=${REPOS[$1]}
	[[ -z "${REPO_NAME}" ]] && REPO_NAME=$(sed -n 's/^LIBRETRO_REPO_NAME="\([^"]*\)"$/\1/p' "${CURRENT_EBUILD}")
	[[ -z "${REPO_NAME}" ]] && REPO_NAME="libretro/${1}"
	REPO_NAME=${REPO_NAME//\$\{PN\}/${1}}

	local EBUILD_COMMIT=$(sed -n 's/^LIBRETRO_COMMIT_SHA="\([a-f0-9]\{40\}\)"$/\1/p' "${CURRENT_EBUILD}")
	[[ -n ${EBUILD_COMMIT} ]] || die "Missing LIBRETRO_COMMIT_SHA in ${CURRENT_EBUILD}"

	local LATEST_COMMIT
	LATEST_COMMIT=$(git ls-remote --exit-code "https://github.com/${REPO_NAME}.git" "${BRANCHES[$1]:-HEAD}") ||
		die "Cannot resolve ${REPO_NAME} ${BRANCHES[$1]:-HEAD}"
	LATEST_COMMIT=${LATEST_COMMIT%%[[:space:]]*}
	[[ ${LATEST_COMMIT} =~ ^[a-f0-9]{40}$ ]] || die "Invalid commit from ${REPO_NAME}"

	if [[ "${EBUILD_COMMIT}" != "${LATEST_COMMIT}" ]]; then
		einfo "${1}: new version available at commit ${LATEST_COMMIT}"
		local NEW_EBUILD="${CURRENT_EBUILD%"${SUFFIX}"}_${KIND}${DATE}.ebuild"

		if [[ -e ${NEW_EBUILD} ]]; then
			ewarn "Skipping upgrade of ${1} because ebuild with current date already exists: '${CURRENT_EBUILD}'"
			return
		fi

		if ! sed "s/^LIBRETRO_COMMIT_SHA=\"${EBUILD_COMMIT}\"$/LIBRETRO_COMMIT_SHA=\"${LATEST_COMMIT}\"/" \
			"${CURRENT_EBUILD}" > "${NEW_EBUILD}"; then
			rm -f -- "${NEW_EBUILD}"
			die "Unable to write '${NEW_EBUILD}'"
		fi

		if ! ebuild "${NEW_EBUILD}" manifest; then
			rm -- "${NEW_EBUILD}"
			die "Unable to create Manifest entries for '${NEW_EBUILD}'"
		fi
	else
		einfo "${1} is up to date"
	fi
}

for package in "${PACKAGES[@]}"; do
	update_package "${package}"
done
