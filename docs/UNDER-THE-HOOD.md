# Under the hood

## Rebuilding the disk

The image is not distributed. With yours in the root as `ultima1.dsk` (737,280 bytes, sha1 `6077c18d50c4d15bcf5698afb8b2bcab9f95b6d0`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the disk rebuilt byte for byte and the checks
    make test         # the tests (the ones on the game need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The system, MSXDOS.SYS, belongs to Microsoft and ASCII: it is not disassembled.

## Seven programs that take turns

| | |
|---|---|
| COMMAND | the opening |
| GEN | the character |
| OUT | the world |
| TOWN | towns and castles |
| DG | the dungeons |
| SPACE | space |
| MONDAIN | the last fight |

Each is loaded on top of the one before, and **the character travels hidden in the video memory**. They are written in C.

## The figures

| | |
|---|---|
| bytes of the seven | 307,270 |
| of them, code | 160,138 |
| and data, with a name | 147,132 |
| unidentified bytes | 0 |
| instructions | 81,948 |
| commented instructions | 37,955 (46.3%) |
| routines and labels | 6,540 |

Most of the comments are placed by a program of ours, which translates the instructions into C statements. The explanations written by hand are in the headers of the routines. The dungeons and the opening are the least explained.

What we have compared with the game running, and comes out the same: the title, **220 windows of the world**, **1,239 screens** of towns and castles, **503 dungeon views** and the **49 sectors** of space. Everything is measured on our emulator, not on an MSX2.

## The protection

The last sector of the disk has **"Ultima I MSX2"** written on it. The first program reads it and, depending on what it finds, **changes one of its own instructions**. With a single bit different, the game does not start.

## Who made it

According to the disk: © 1980 **Richard A. Garriott**; 1986, **Origin Systems**; the IBM version, by **John Fachini**. The MSX one, by **DeskTop** and **SuperStation**, produced by **Newtopia planning** and presented by **Pony Canyon**.

| | |
|---|---|
| Direction | Kunihiko Kagawa |
| Coordination | Koji Ichikawa, Yasuhiro Kawashima |
| Program direction | JF2AJA / K. Mizuno |
| Program | ef / H. Fujita, K. Takeuchi, H. Miyoshi, JH1NRR / T. Tsujioka |
| Drawings | Mari Miyazawa |
| Music | Takeshi Yasuda |
| Design | Hideki Haruta |

**What year it is from:** the catalogues say 1986, which is what the disk says of Origin's version. But the game's files are dated **8 January 1988**. That is why we put 1988 here.

## The four copies going around

The game is the same in all four. Only **the saved games** change: one has none; another, two from 1999; another, one more from 2007; and the one we used, one from 2025.
