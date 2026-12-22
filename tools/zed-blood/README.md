# Blood language server for Zed

The extension looks up `blood` on the project PATH and runs `blood lsp`.
It uses the compiler you installed. The separate Tree-sitter grammar
handles syntax highlighting.

## Rebuild on Arch Linux

Install `rust`, `rust-wasm`, `lld` and `wasm-component-ld`. Run these commands
from the repository root. The path mappings keep local paths out of the binary.

```sh
export CARGO_TARGET_WASM32_WASIP2_RUSTFLAGS="--remap-path-prefix=$HOME/.cargo=/cargo --remap-path-prefix=$PWD=/dots -C linker=wasm-component-ld"
cargo build --locked --release --target wasm32-wasip2 --manifest-path tools/zed-blood/Cargo.toml
install -m644 tools/zed-blood/target/wasm32-wasip2/release/zed_blood.wasm extras/zed-blood/extension.wasm
python -B scripts/update-manifest.py --write
```

To test, run `blood new hello` in a temporary directory. Open the new
package in Zed, trust that package and use Go to Definition on the call
to `greet` in the generated test. It should open the function declaration.
