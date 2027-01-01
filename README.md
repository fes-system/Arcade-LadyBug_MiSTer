# Lady Bug for FES

**This is the [FES](https://github.com/fes-system/fes) version, for the DE25-Nano.** It builds the arcade game Lady Bug as `mister.ladybug`, from [MiSTer-devel/Arcade-LadyBug_MiSTer](https://github.com/MiSTer-devel/Arcade-LadyBug_MiSTer). The work is on the `fes` branch.

What FES changed:

- **Cleaned history.** Upstream's history holds the game's ROMs. `master` here is the same history without them, so this is not a GitHub fork.
- The RAMs and the DIP switch file are replaced. Upstream's carry no licence.
- The blanking counter is reset properly.
- High scores are not saved. The game ROMs are not in this repository: you supply your own MAME set.

Every change, with its reason, is in [fes/README.md](fes/README.md). Games tested on FES are listed at [fes-system.org](https://fes-system.org/cores/).

Upstream's README, with its credits and the MiSTer instructions, is [README.txt](README.txt).
