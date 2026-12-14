#!/bin/sh
# ブラウザ版（WebAssembly）をビルドし、docs/play/ に置く。GitHub Pages で https://gridjapan.github.io/gRustOhkanGame/play/ になる
set -e
rustup target add wasm32-unknown-unknown
# 今の Rust の wasm のリンカーは、JavaScript 側にある関数を「未定義」として止めるので許す
RUSTFLAGS="-C link-arg=--allow-undefined" cargo build --release --target wasm32-unknown-unknown
cp target/wasm32-unknown-unknown/release/RustOhkanGame.wasm docs/play/ohkan.wasm
mkdir -p docs/play/assets/se
cp -R assets/img docs/play/assets/
for n in se_setsumei se_gamebgm se_catch se_crown_hit se_damage se_gameclear se_beamgun; do
  cp "assets/se/$n.mp3" docs/play/assets/se/
done
# mq_js_bundle.js は macroquad の crate に入っている物をそのまま使う
cp "$(ls -d ~/.cargo/registry/src/*/macroquad-0.4.*/js/mq_js_bundle.js | tail -1)" docs/play/
echo "できた: docs/play/"
