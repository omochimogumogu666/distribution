# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="noto-sans-cjk"
PKG_VERSION="2.004"
PKG_LICENSE="OFL-1.1"
PKG_SITE="https://github.com/notofonts/noto-cjk"
PKG_URL="https://raw.githubusercontent.com/notofonts/noto-cjk/Sans${PKG_VERSION}/Sans/OTF/Japanese/NotoSansCJKjp-Regular.otf"
PKG_SOURCE_NAME="NotoSansCJKjp-Regular-${PKG_VERSION}.otf"
PKG_SHA256="68a3fc98800b2a27b371f2fb79991daf3633bd89309d4ffaa6946fd587f375b5"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Noto Sans CJK Japanese font"
PKG_TOOLCHAIN="manual"

unpack() {
  mkdir -p ${PKG_BUILD}
  cp -f ${SOURCES}/${PKG_NAME}/${PKG_SOURCE_NAME} ${PKG_BUILD}/NotoSansCJKjp-Regular.otf
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/share/fonts/truetype/noto-cjk
  cp -f ${PKG_BUILD}/NotoSansCJKjp-Regular.otf \
    ${INSTALL}/usr/share/fonts/truetype/noto-cjk/
  ln -sf NotoSansCJKjp-Regular.otf \
    ${INSTALL}/usr/share/fonts/truetype/noto-cjk/NotoSansCJKsc-Regular.otf
}
