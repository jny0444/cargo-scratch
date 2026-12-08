# cargo-scratch

A temporary Cargo project that goes away when you quit Neovim, unless you save it.

## Install

From this directory:

```bash
./install.sh
```

From GitHub:

```bash
curl -fsSL https://raw.githubusercontent.com/jny0444/cargo-scratch/main/install.sh | bash
```

That copies `cargo-scratch` to `~/.local/bin`. Set `CARGO_SCRATCH_DEST` to install somewhere else. The curl command works after this repo is on GitHub as `jny0444/cargo-scratch`.

## Use

```bash
cargo-scratch
cargo-scratch parsers
cargo-scratch types --lib
```

Neovim opens `src/main.rs` or `src/lib.rs`. When you quit, Enter deletes the project. `s` saves it into the directory where you started the command. `d` deletes it.
