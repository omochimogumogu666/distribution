# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2025 ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="rocknix-splash"

# SUNNYOS: points the package at the SunnyOS fork of rocknix-splash
# (omochimogumogu666/rocknix-splash, branch sunnyos-v0), whose main.c
# renders the SunnyOS logo from sunnyos_logo.h instead of the upstream
# ROCKNIX letter paths. PKG_VERSION is that fork's commit and
# PKG_SHA256 was computed 2026-12-16 from the actual GitHub archive
# downloaded for it. Re-pinned 2026-12-16 to the parser-fix commit:
# the previous pin's sunnyos_logo.h used relative h/v path commands,
# which upstream svg_parser.c does not support (its switch handles
# only absolute M/L/H/V/Z/C), so every rect would have rendered as
# nothing. The fixed header uses absolute H/V only. NOTE: no real build has run yet -- the first
# GitHub Actions build is still the verification step for this wiring.
# Re-pinned 2026-12-24 to the finer-grid logo commit (GRID_W 220,
# 399 entries); PKG_SHA256 measured from that commit's GitHub archive.
# Upstream values were:
# PKG_VERSION="9d295bcb74be2282e32c6b614efbea6036974ba8"
# PKG_SHA256="ffa718a9bbcbf69857b91acf854abaf4cc00a7802f61d531341517546c26e635"
# PKG_URL="https://github.com/ROCKNIX/${PKG_NAME}/archive/${PKG_VERSION}.tar.gz"
PKG_VERSION="0a6273e3d29704957dbeaf2d8bf2339130a69ed2"
PKG_SHA256="dd1af12919fda4b57236f496c6158c1e3fd70b571f318509095478f6d9800482"
PKG_URL="https://github.com/omochimogumogu666/${PKG_NAME}/archive/${PKG_VERSION}.tar.gz"

PKG_LICENSE="GPL"
PKG_SITE="https://rocknix.org"
PKG_DEPENDS_INIT="toolchain"
PKG_LONGDESC="ROCKNIX splash screen application"
