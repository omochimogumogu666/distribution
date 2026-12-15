# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2025 ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="rocknix-splash"

# SUNNYOS DRAFT -- UNVERIFIED, DO NOT BUILD RELEASES FROM THIS.
# Points the package at a local tarball of the SunnyOS splash fork
# (artwork kit: ~/workspace/sunnyos/rocknix-splash-sunnyos) via the
# file:// handler in scripts/get. PKG_VERSION/PKG_SHA256 below are
# placeholders: fill them in from the assembled fork tarball, and
# prefer switching PKG_URL to the pushed GitHub fork archive once it
# exists. Reverting this commit restores upstream exactly.
# Upstream values were:
# PKG_VERSION="9d295bcb74be2282e32c6b614efbea6036974ba8"
# PKG_SHA256="ffa718a9bbcbf69857b91acf854abaf4cc00a7802f61d531341517546c26e635"
# PKG_URL="https://github.com/ROCKNIX/${PKG_NAME}/archive/${PKG_VERSION}.tar.gz"
PKG_VERSION="sunnyos-v0-draft"
PKG_SHA256="0000000000000000000000000000000000000000000000000000000000000000"
PKG_URL="file:///home/hatch/workspace/sunnyos/rocknix-splash-sunnyos.tar.gz"

PKG_LICENSE="GPL"
PKG_SITE="https://rocknix.org"
PKG_DEPENDS_INIT="toolchain"
PKG_LONGDESC="ROCKNIX splash screen application"
