# Building the core

There are two steps: the bitstream (Vivado) and the `.cor` (the app and the package). Releases are built on Windows.

## What you need

| Tool | Version used | For |
|---|---|---|
| Vivado with Artix-7 support | 2022.2 | the bitstream |
| Git for Windows | any recent | its `sha256sum` and Git Bash |
| Python | 3.11 or newer, as `python3` | the app and the package |
| GNU make | any recent | the app |
| xPack RISC-V GCC (`riscv-none-elf-`) | 11.3.0-1 | the app |
| TRX64 SDK | 0.6.3 | the app |

Download the SDK package
[trx64-sdk-0.6.3.tar.gz](https://github.com/Jondalar/trx64mc-builds/releases/download/sdk-0.6.3/trx64-sdk-0.6.3.tar.gz)
into a folder `sdk/` here. The script checks its SHA-256.

Clone into a short path such as `C:\microbee-trx64u`: Vivado has trouble with long paths on Windows.

## 1. The bitstream

In a Command Prompt:

```
tools\build_bitstream.bat
```

It writes `host\build\microbee_mono.bit` and `host\build\timing.rpt`, and prints the WNS, which must not be negative. Set `VIVADO_DIR` first if Vivado is
not in `C:\Xilinx\Vivado\2022.2`.

## 2. The .cor

In Git Bash, with make and the RISC-V compiler on the PATH:

```
bash tools/build_cor.sh
```

It writes `build/microbee.cor` and `build/SHA256SUMS`. The version comes from `cores/microbee/mono/core.toml`. The bitstream must come from the same
sources; give another one as the first argument.

## The tree

| Path | What it holds |
|---|---|
| `cores/microbee/rtl` | the machine: the MiSTer core as changed for the MEGA65 and for this host (`MBEE_TRX`), `wd1793.sv`, `tv80`, and our BeeThoven, AY-3-8910 and SN76489 |
| `cores/microbee/trx`, `layer2_microbee.v` | the glue to the host: registers, DRAM cache, picture, keyboard, disks, speech, modem, mouse |
| `cores/microbee/app` | the core's app: menu data (`desc.toml`), register map (`gateware.toml`), code (`lib/`) |
| `cores/microbee/mono` | the build script, `core.toml` (id, version) and this core's copy of the host's files |
| `cores/common`, `vendor`, `tools/vivado_lib.tcl` | parts of TRX64U MultiCore and Gideon Zweijtzer's 1541 Ultimate that the bitstream is built from |
| `host/`, `build/`, `sdk/` | made by the build or by you; not in the repository |
