# Microbee core: user guide

## ROMs

The ROMs go into the core's own folder beside the `.cor`. For `/SD/cores/microbee.cor` that is `/SD/cores/microbee/roms/`. The core makes the
folder at its first start; you can also make it yourself. If `boot0.rom` is missing, the screen names the file and the folder after about 10 seconds.

| File | Size in bytes | What it is | Needed |
|---|---|---|---|
| `boot0.rom` | 36,864 | four ROMs joined, see below | always |
| `boot1.rom` | 8,192 | WordBee 1.2 | optional, 32K IC only |
| `boot2.rom` | 4,096 | Telcom 1.0 | optional, 32K IC only |
| `al2.bin` | 2,048 | the SP0256-AL2 speech chip's internal ROM (also accepted as `sp0256_1.bin` or `sp0256-al2.bin`) | optional, BeeTalker only |

### Where to get them

No ROM is included with this core. The Microbee ROMs are in the MicroBee Technology repository,
<https://www.microbee-mspp.org/repository/>, on its **TECH** tab. It is the site the MiSTer core also points to.

| ROM | Path in the repository |
|---|---|
| `bn54.rom` | `/Microbee/Software/ROMs/Boot/bn5443.zip` |
| `character_4k.rom` | `/Microbee/Software/ROMs/Character/character_4k.zip` |
| `basic_5.22e.rom` | `/Microbee/Software/ROMs/Basic/basic_5.22e.zip` |
| `bn56.rom` | `/Microbee/Software/ROMs/Boot/bn56.zip` |
| WordBee (rename to `boot1.rom`) | the folder `/Microbee/Software/ROMs/Wordbee` |
| Telcom (rename to `boot2.rom`) | the folder `/Microbee/Software/ROMs/Telcom` |

The speech ROM `al2.bin` is published at <http://spatula-city.org/~im14u2c/sp0256-al2/>.

### Make boot0.rom

Unzip the first four files into one folder and join them **in this order**.

Windows (Command Prompt):

```
copy /b bn54.rom + character_4k.rom + basic_5.22e.rom + bn56.rom boot0.rom
```

Linux and macOS:

```
cat bn54.rom character_4k.rom basic_5.22e.rom bn56.rom > boot0.rom
```

The result must be exactly 36,864 bytes. All four are needed for every model, because the core only accepts the file at its full size.

## Disks and tapes

| Extension | Format |
|---|---|
| `.dsk` | CPCEMU disk image, standard and extended; the layout comes from the file |
| `.ss8` | raw ss80: 80 tracks, one side, 409,600 bytes |
| `.ds8` | raw ds80: 80 tracks, two sides, 819,200 bytes |
| `.tap` | tape |

- Images can be up to 1 MB. Rename raw images that end in `.ss80` or `.ds80`.
- `Mount A: and reset` starts the disk. Mounting or ejecting A: always resets the machine. `Mount B:` does not.
- Writes go back to the image file, so keep a copy of disks you care about.
- For a tape choose `Insert tape`; `LOAD` in BASIC starts it. F1 has `Tape: Rewind` and `Tape: Eject`.

## Settings (F5 in the menu)

| Setting | Values | Takes effect |
|---|---|---|
| `Model` | `CIAB Standard`, `CIAB Premium`, `32K IC` (default), `Premium 128K` | next reset |
| `Boot ROM BASIC` | `No`, `Yes` | next reset |
| `512K DRAM (Premium 128K)` | `No`, `Yes` | next reset |
| `Display` | `Colour`, `Amber`, `Green`, `White` | at once |
| `SN76489 sound chip (Premium)` (Audio tab) | `Not fitted`, `Fitted` | at once |
| `Volume` (Audio tab) | `0%` to `200%`, default `100%`; also SHIFT with + or - in the open menu | at once |
| `Keyboard` (Input tab) | `Symbolic`, `Positional` | at once |
| `Joystick` (Input tab) | `Off`, `Parallel port`, `Cursor keys + SPACE`, `W/A/S/D + SPACE` | at once |
| `Parallel port` (Input tab) | `Nothing`, `BeeThoven`, `BeeTalker` | at once |
| `Serial port` (Input tab) | `Nothing`, `USB mouse`, `Modem (telnet)` | at once |
| `Use DHCP` | `Enabled` (default), `Disabled` (then `Static IP`, `Static Netmask`, `Static Gateway`, `Static DNS`) | at once |

F1 in the menu has `Reset`, `Cold Boot (clear memory)`, `Reload ROMs, reset`, `Eject A:`, `Eject B:` and the tape commands.

## Keyboard

| C64 key | Microbee key |
|---|---|
| F1 | ESC |
| F3 | TAB |
| F5, CLR/HOME | LF |
| F7 | LOCK |
| RUN/STOP | BREAK |
| INST/DEL | BS |
| left arrow | DEL |
| pound | `\` |
| up arrow | `^` |
| SHIFT + cursor right / down | cursor left / up |

`Symbolic` types the symbol printed on the C64 key. `Positional` presses the Microbee key in the same place. The menu's hotkeys use C= and CTRL
together, because CTRL is a typing key on the Microbee.

## Joystick

Use either C64 joystick port.

- Games that read a Microbee joystick: set `Joystick` to `Parallel port`. The joystick then uses the parallel port, so the row `Parallel port` shows
  `Joystick` and cannot be changed.
- Games played from the keyboard: set `Joystick` to `Cursor keys + SPACE` or `W/A/S/D + SPACE`. Fire is SPACE.

## Sound cards and speech

- **BeeThoven:** an AY-3-8910 on the parallel port.
- **BeeTalker:** an SP0256-AL2 speech synthesiser on the parallel port. It needs `al2.bin`; without it a message names the file and the card stays silent.
- **SN76489 sound chip (Premium):** the chip for the empty socket on the Premium main board, at ports `$10` to `$13`. It works on `CIAB Premium` and
  `Premium 128K` only. If a program misbehaves with it, set it to `Not fitted`.

## Mouse and modem

- **USB mouse:** acts as the Microbee serial mouse.
- **Modem (telnet):** takes AT commands. `ATDT host:port` opens a telnet connection over the board's network; the port is 23 if you leave it out.
