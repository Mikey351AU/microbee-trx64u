# Microbee core for TRX64U MultiCore

The Microbee, the Australian Z80 home and school computer of the 1980s (Applied Technology / Microbee Systems), as a core for
[TRX64U MultiCore](https://github.com/Jondalar/TRX64U-MultiCore) on the Commodore 64 Ultimate and the Ultimate 64 Elite II (XC7A50T).

Ported by [Mikey351AU](https://github.com/Mikey351AU) with Claude's help from Diego Viso's
[MicroBee_MiSTer](https://github.com/diegov-au/MicroBee_MiSTer), by way of the porter's own MEGA65 port (not published yet).
The core is **experimental**: no support is promised.

## What it has

- **Models:** CIAB Standard (64K Computer-in-a-Book), CIAB Premium (colour, Alpha Plus video), 32K IC (ROM BASIC, WordBee, Telcom)
  and Premium 128K (optionally with 512K DRAM).
- **Hardware:** Z80 at 3.375 MHz, 6545 CRTC, light-pen keyboard, WD2793 floppy controller, Z80 PIO, cassette.
- **Disks:** drives A: and B:, `.dsk`, `.ss8` and `.ds8` images, written back to the file. **Tape:** `.tap`.
- **Sound cards and speech:** BeeThoven (AY-3-8910), BeeTalker (SP0256-AL2), and the SN76489AN for the Premium's empty socket.
- **Joystick:** the Microbee joystick on the parallel port, or the cursor keys or W/A/S/D with SPACE.
- **Serial port:** a USB mouse, or a modem that dials telnet over the board's network.

## Install

1. Download `microbee.cor` from this repository's Releases page and copy it to the `cores` folder of the SD card or USB stick:
   `/SD/cores/microbee.cor`.
2. Make `boot0.rom` from four ROM files and put it in `/SD/cores/microbee/roms/`. No ROM is included here; the
   [user guide](docs/GUIDE.md#roms) says which files, where they are, and how to join them.
3. Start Microbee from the MultiCore menu.

The [user guide](docs/GUIDE.md) covers the ROMs, disks and tapes, settings, keyboard and attached devices.

## What has been tested

On a C64 Ultimate, over HDMI:

- booting, BASIC, booting from A:, changing B:, writing to disks, the keyboard;
- the Microbee joystick, the BeeThoven, the BeeTalker, the SN76489, the USB mouse, and the modem (telnet over DHCP).

Not tested on the board: tapes, and the analogue A/V output.

Known limits:

- Raw ds40 images are not supported: they have the size of ss80 and are read as such. Use a `.dsk`. ds82, ds84 and HD formats are not supported.
- WAV tapes and the hard disk models are not supported.
- Writes to the SN76489 do not pause the CPU as the real chip does.

## Build it

See [docs/BUILD.md](docs/BUILD.md). Everything the bitstream is built from is in this repository, except Vivado and the SDK package that the app is
linked from.

## Licence

GPL-3.0-or-later as a whole ([LICENSE](LICENSE)). Parts from elsewhere keep their own licences: [PROVENANCE.md](PROVENANCE.md) and
[cores/microbee/rtl/NOTICE](cores/microbee/rtl/NOTICE). Rights holders who see a problem: please open an issue, and the part concerned is removed.
