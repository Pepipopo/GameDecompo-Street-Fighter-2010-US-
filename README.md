# Street Fighter 2010: The Final Fight (USA) — disassembly

ca65-syntax source that rebuilds the ROM **byte for byte**. For personal study. No ROM image is
included, but the `prg*.asm` files and `chr.bin` hold every byte of the game, so treat them like
the ROM itself.

Source ROM: 262,160 bytes, MD5 `7b96bd82a741ff571b3d95909ebe616b`.

## Build

    make          # ca65 + ld65 (cc65 toolchain)
    make pybuild  # no cc65 needed: bundled Python assembler, same output

## Files

| File | Contents |
|---|---|
| `main.asm` | header, includes every bank, then `chr.bin` |
| `constants.inc` | PPU/APU/MMC3 register names, named RAM |
| `prg00.asm` … `prg15.asm` | one file per 8 KB PRG bank |
| `chr.bin` | CHR-ROM (graphics), included as binary |
| `nes.cfg`, `Makefile` | linker config and build rules |
| `Street_Fighter_2010_US.mlb` | Mesen labels: put it next to the ROM with the same base name, or import it in the debugger |

## Hardware layout

MMC3 (mapper 4), 16 × 8 KB PRG, 128 KB CHR-ROM, PRG mode 0:
`$8000` = R6 (`prg_bank_8000`, `$A0`), `$A000` = R7 (`prg_bank_A000`, `$A1`), `$C000`/`$E000` = the
last two banks, always mapped. `apply_prg_banks` writes `$A0`/`$A1` to the mapper.

Linked banks (always mapped together; some instructions straddle the seam): 8→9, 10→11, 12→13, 14→15.

| Bank | Runs at | | Code bytes | Notes |
|---|---|---|---|---|
| 0 | $8000 | switchable | - |  |
| 1 | $8000 | switchable | 357 |  |
| 2 | $8000 | switchable | - |  |
| 3 | $A000 | switchable | - |  |
| 4 | $8000 | switchable | - |  |
| 5 | $8000 | switchable | 476 |  |
| 6 | $8000 | switchable | - |  |
| 7 | $A000 | switchable | - |  |
| 8 | $8000 | switchable | 2203 |  |
| 9 | $A000 | switchable | 769 |  |
| 10 | $8000 | switchable | 1063 |  |
| 11 | $A000 | switchable | 3430 |  |
| 12 | $8000 | switchable | 6469 |  |
| 13 | $A000 | switchable | 4942 |  |
| 14 | $C000 | fixed | 6859 |  |
| 15 | $E000 | fixed | 6154 |  |

## Verification

* **Rebuild**: assembling the source gives the original ROM byte for byte.
* **Coverage**: the game was played headless in Mesen 2.2.1, once from each of the 32 steps of
  the stage order (forced through `stage_step`), plus the attract demo, an unassisted run to game
  over, and natural play. **30,170 of 32,696 code bytes (92.3 %) ran.**
* **Instruction alignment**: every instruction address Mesen executed during a gameplay
  session (5,336 distinct addresses) is an instruction start in this source.

## Named routines

| Name | Bank | Address |
|---|---|---|
| `stage_order_table` | 12 | `$81D3` |
| `apply_prg_banks` | 14 | `$C000` |
| `restore_mmc3_regs` | 14 | `$C032` |
| `wait_frame` | 14 | `$C043` |
| `select_game_banks` | 14 | `$C07A` |
| `read_joypads` | 14 | `$C17E` |
| `queue_sound` | 14 | `$C19C` |
| `nmi` | 14 | `$C270` |
| `irq` | 14 | `$C3C1` |
| `upload_palette` | 14 | `$C5E3` |
| `reset` | 15 | `$FF80` |

## Jump tables

`b08_jump_engine` (bank 8, `$8023`): call with A = index; the `.word` table right after the
`JSR` is emitted as labels.

## Named RAM

| Address | Name |
|---|---|
| `$10` | `pad1_held` |
| `$11` | `pad2_held` |
| `$12` | `pad1_pressed` |
| `$13` | `pad2_pressed` |
| `$14` | `pad1_prev` |
| `$15` | `pad2_prev` |
| `$4B` | `sound_queue_len` |
| `$86` | `mmc3_select_shadow` |
| `$A0` | `prg_bank_8000` |
| `$A1` | `prg_bank_A000` |
| `$A4` | `nmi_done` |
| `$A5` | `frame_counter` |
| `$A8` | `planet` |
| `$A9` | `stage_in_planet` |
| `$AA` | `area` |
| `$AB` | `stage_step` |
| `$AC` | `ppuctrl_shadow` |
| `$AD` | `ppumask_shadow` |
| `$AE` | `irq_vector` |
| `$B5` | `lives` |
| `$03D8` | `sound_queue` |

## Stage system

`stage_step` (`$AB`) indexes `stage_order_table`. Each entry's low 7 bits give the area (`$AA`);
`planet = area >> 2` (`$A8`, also the map-data bank) and `stage_in_planet = area & 3` (`$A9`).
Areas `$14`/`$15` are the transitions between stages; bit 7 marks the first stage of a planet.

## Known limits

* Most labels are address-based (`sub_XXXX`, `b12_loc_XXXX`; the `bNN_` prefix is the bank).
* Data is emitted as raw `.byte`, except pointer tables, which are symbolic (`.word label`, or
  `.byte <label` / `.byte >label` for split tables).
* 11 calls into the other switchable window couldn't be tied to one bank. They stay
  numeric and are marked `; target in a switchable bank`.
* Code reached only through rare paths (1,130 instructions) was found statically and
  never ran. Routines like that are marked `; (not executed during recorded play)`.
* Not relocatable everywhere: numeric pointers into switchable banks remain. Edits that keep
  the same size are safe.
