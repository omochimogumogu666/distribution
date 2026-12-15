# SunnyOS splash artwork — NOT wired into the build yet

`splash.png` (640x480, Sunny pixel-art on dark navy, "SunnyOS / for GKD PIXEL 2")
is the intended SunnyOS boot splash. It is **not** used by the build in this
state. Do not assume it shows up on the device.

Why it cannot simply be dropped in:

- The ROCKNIX boot splash is the `rocknix-splash` initramfs application
  (see `../package.mk`). It renders a logo from SVG path data hardcoded in
  its own source repository (github.com/ROCKNIX/rocknix-splash, pinned by
  `PKG_VERSION` / `PKG_SHA256`). There is no image file in this tree to
  replace, and the app does not read a PNG at runtime.
- The LibreELEC-style mechanism (`splash/splash-*.png` picked up by
  plymouth-lite into `/splash`) does not apply: the ROCKNIX project
  initramfs (`projects/ROCKNIX/packages/virtual/initramfs`) replaces
  plymouth-lite with rocknix-splash, so files placed in a distro `splash/`
  directory would be dead weight in a ROCKNIX build.

To actually ship this artwork, one of:

1. Fork github.com/ROCKNIX/rocknix-splash, teach it to render a PNG
   (or convert this artwork to SVG paths in `main.c`), then point
   `../package.mk` at the fork with a new `PKG_VERSION` and `PKG_SHA256`.
2. Replace rocknix-splash in the initramfs with a small framebuffer PNG
   viewer and adjust `projects/ROCKNIX/packages/virtual/initramfs`.

Either route needs a real build plus a boot test on the PIXEL 2
(640x480 panel, rotation handled by the app via device-tree) before it
can be called done.
