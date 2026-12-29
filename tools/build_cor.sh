#!/usr/bin/env bash
# Links the core's app from the TRX64 SDK and packs build/microbee.cor with a bitstream.
#
#   tools/build_cor.sh [<bitstream>]          default: host/build/microbee_mono.bit (tools/build_bitstream.bat)
#
# Needs python3 (3.11 or newer), GNU make, sha256sum and a 32 bit RISC-V GCC with newlib on the PATH.
#   SDK_TGZ     the SDK package, default sdk/trx64-sdk-0.6.3.tar.gz
#   RV_PREFIX   the compiler's prefix, default riscv-none-elf- (xPack); riscv32-unknown-elf- for others
# On Windows run it in Git Bash. The SDK is unpacked into build/sdk.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; cd "$ROOT"
SDK_SHA=e88324f69c471ffac47e7b7becb76724fb4ceaa1ca6bb1d8b2db2701f76ed6d6
SDK_URL=https://github.com/Jondalar/trx64mc-builds/releases/download/sdk-0.6.3/trx64-sdk-0.6.3.tar.gz
tgz="${SDK_TGZ:-sdk/trx64-sdk-0.6.3.tar.gz}"
bit="${1:-host/build/microbee_mono.bit}"
RV="${RV_PREFIX:-riscv-none-elf-}"; export RV_PREFIX="$RV"
app=cores/microbee/app
fail() { echo "build_cor: $*" >&2; exit 1; }
[ -s "$bit" ] || fail "no bitstream $bit (tools/build_bitstream.bat makes it)"
[ -s "$tgz" ] || fail "no SDK package $tgz: download $SDK_URL"
[ "$(sha256sum < "$tgz" | cut -d' ' -f1)" = "$SDK_SHA" ] || fail "$tgz is not SDK 0.6.3 (SHA-256 differs)"
command -v "${RV}gcc" >/dev/null || fail "no ${RV}gcc on the PATH (set RV_PREFIX)"
version="$(sed -n 's/^version *= *"\([^"]*\)".*/\1/p' cores/microbee/mono/core.toml)"
[ -n "$version" ] || fail "no version in cores/microbee/mono/core.toml"

rm -rf build/sdk build/app; mkdir -p build/sdk
tar -xzf "$tgz" -C build/sdk
P=build/sdk/trx64-sdk-0.6.3
python3 -I "$P/tools/descrec.py" compile "$app/desc.toml" build/desc.bin --maps "$P/maps" --sizes "$app/sdk.toml" >/dev/null
# absolute paths: app_build.py runs make in a folder of its own
W="$ROOT"; command -v cygpath >/dev/null && W="$(cygpath -m "$ROOT")"
python3 -I "$P/tools/app_build.py" build --sdk "$W/$P" --toml-b "$W/$app/sdk.toml" --out "$W/build/app" --src "$W/$app/lib" \
    --record "$W/build/desc.bin" > build/app.log 2>&1 || { tail -40 build/app.log >&2; fail "the app did not link (build/app.log)"; }

commit="$(git rev-parse --short=8 HEAD 2>/dev/null || true)"
args=(--id microbee --name Microbee --version "$version" --bit "$bit" --app build/app/app.bin --icon cores/microbee/logo/icon.rgb565
      --desc "$app/desc.toml" --sizes "$app/sdk.toml")
[ -z "$commit" ] || args+=(--bit-commit "$commit" --app-commit "$commit")
python3 "$P/tools/cor_pack.py" pack-large -o build/microbee.cor "${args[@]}"
python3 "$P/tools/cor_pack.py" check build/microbee.cor > build/manifest.json
(cd build && sha256sum microbee.cor | tee SHA256SUMS)
echo "build_cor: build/microbee.cor $version"
