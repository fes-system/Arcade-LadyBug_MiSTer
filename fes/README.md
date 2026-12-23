# FES port

This fork builds Lady Bug (arcade) for the FES DE25 against the FES MiSTer shell
(fes-system/fes ADR 0011). Upstream: https://github.com/MiSTer-devel/Arcade-LadyBug_MiSTer. The `master` branch mirrors
upstream; port work is on `fes`. Port files live under `fes/`; every edit to
an upstream file is marked `FES:` with its reason.

## Changes from upstream

- `rtl/dpram.vhd` and `rtl/spram.vhd` are new inferred RAMs under
  GPL-3.0-or-later. Upstream's files carry no licence, and `dpram.vhd` wraps an
  Altera RAM mode that the Agilex 5 does not have. Both ports use one clock, as
  every instance here does.
- `rtl/ladybug_dip_pack.vhd` is removed, as it carries no licence. The core
  used one value from it, the price of a game, which `rtl/ladybug.vhd` now
  sets.
- `rtl/ladybug_char.vhd` resets the pixel counter that makes the horizontal
  blanking. Left out of the reset, it made the reset a clock enable too.
- `Arcade-LadyBug.sv` takes emu's ports from `sys/emu_ports.vh`, as newer
  upstream cores do. Upstream lists an older set by hand.
- `Arcade-LadyBug.sv` and `rtl/hiscore.v` declare a few signals before their
  first use, because Quartus Pro refuses or mistypes them otherwise.
- `rtl/*.vhd` instantiate the RAMs with `entity work.x`.

The FES shell supplies `arcade_video`, `arcade_sync_fix` and `screen_rotate`,
and FES turns the picture itself, so upstream's `sys/` versions and its DDR3
framebuffer are not built.

High scores are not saved on FES yet. ROM sets are never part of this
repository; the player supplies them.
