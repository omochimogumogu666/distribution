# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2025 ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="rocknix-splash"

# SUNNYOS: points the package at the SunnyOS fork of rocknix-splash
# (omochimogumogu666/rocknix-splash, branch sunnyos-v0), whose main.c
# renders the SunnyOS logo from sunnyos_logo.h instead of the upstream
# ROCKNIX letter paths. PKG_VERSION is that fork's commit and
# PKG_SHA256 was computed 2026-12-16 from the actual GitHub archive
# downloaded for it. NOTE: no real build has run yet -- the first
# GitHub Actions build is still the verification step for this wiring.
# Upstream values were:
# PKG_VERSION="9d295bcb74be2282e32c6b614efbea6036974ba8"
# PKG_SHA256="ffa718a9bbcbf69857b91acf854abaf4cc00a7802f61d531341517546c26e635"
# PKG_URL="https://github.com/ROCKNIX/${PKG_NAME}/archive/${PKG_VERSION}.tar.gz"
PKG_VERSION="4f78375d539a8947c2b8ddc3c9d869df68460dff"
PKG_SHA256="efca71b4ce06e244409bd8342f2970c95506ce2c0035bf4ba915ce4aad244e38"
PKG_URL="https://github.com/omochimogumogu666/${PKG_NAME}/archive/${PKG_VERSION}.tar.gz"

PKG_LICENSE="GPL"
PKG_SITE="https://rocknix.org"
PKG_DEPENDS_INIT="toolchain"
PKG_LONGDESC="ROCKNIX splash screen application"
