# SPDX-License-Identifier: GPL-2.0
# SunnyOS original tools: ES "Tools" modules (gacha, save backup /
# restore, play report) plus an opt-in boot-time save backup hook.
# DRAFT for SunnyOS v1 - not yet built or run on hardware.

PKG_NAME="sunnyos-tools"
PKG_VERSION="0.1"
PKG_LICENSE="GPL-2.0"
PKG_SITE=""
PKG_URL=""
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="SunnyOS original Tools modules"
PKG_TOOLCHAIN="manual"

makeinstall_target() {
  # Tools modules: files in /usr/config/modules are rsynced to
  # /storage/.config/modules at boot by the modules package
  # (autostart/001-sync-modules) and listed by ES as the "tools"
  # system. Same install pattern as apps/m8c, apps/qterminal, ...
  mkdir -p ${INSTALL}/usr/config/modules
    cp -rf ${PKG_DIR}/sources/* ${INSTALL}/usr/config/modules
    chmod 0755 ${INSTALL}/usr/config/modules/*

  # Shared save-backup logic used by the module and the autostart hook.
  mkdir -p ${INSTALL}/usr/bin
    cp -a ${PKG_DIR}/scripts/sunnyos-save-backup ${INSTALL}/usr/bin
    chmod 0755 ${INSTALL}/usr/bin/sunnyos-save-backup

  # NOTE: the autostart/ directory needs no install rule here.
  # scripts/install copies any package's autostart/* into
  # /usr/lib/autostart/common automatically (mode 0755).
}
