# Tower Bloxx – unofficial native SDL2 port of the J2ME game

Stack the perfect tower, then grow a whole city out of them. *Tower Bloxx* (Digital Chocolate / Sumea, 2006)
was one of the best-loved Java phone games. This project runs it **natively on 64-bit Windows**: no emulator, no
virtual machine, no JVM.

How it works: at build time the game's classes, taken from **your** JAR, are translated to C and compiled with
**[j2me-engine](https://github.com/LuC-iTA-GHorg/j2me-engine)**, a J2ME runtime written from scratch in C and SDL2
(MIDP, the Nokia `FullCanvas`, M3G 3D, MIDI sound, record stores). The game logic is the original one, not a
remake, so the game plays like the phone version, in a resizable HD window.

> **You need your own copy of the original game.** This repository contains **no game data, no original code,
> no decompiled code and no original assets** (see [Notice and license](#notice-and-license)).

## Status

**Playable, being polished.** Quick Game and Build City run from start to finish, with 3D, MIDI music, sounds
and saves. Graphics are drawn at twice the phone resolution, and F11 switches to full screen. Still to do: the
exact shape of the font, a full hands-on pass with the mouse, and a test of the Visual Studio build (`msvc`).

## Building

You need Windows 10 or 11 (64-bit), git, and the English JAR of version 1.5.22
(`Tower-Bloxx_J2ME_EN_Digital-Chocolate-Inc-v1522.jar`). `build.bat` checks its SHA-256
(`7aebc77593a68e8bf58ce6e633c2e3bc4fae0d873eb909a64628bb293f920cf0`).

```bat
git clone --recursive https://github.com/LuC-iTA-GHorg/tower-bloxx-j2me-port.git
cd tower-bloxx-j2me-port
rem copy your JAR here (or set GAME_DATA to its folder), then:
build.bat
```

The first time, `build.bat` offers to download the portable build tools into `engine\tools\` (GCC, SDL2, a
SoundFont; about 100 MB). It lists every URL, size and SHA-256 first, and installs nothing on the system.
Output: `build\towerbloxx.exe`. `make_dist.bat` gathers a playable folder in `dist\`. **Do not publish `build\`
or `dist\`**: they contain files derived from the game.

## Playing

Run `build\towerbloxx.exe`. Everything can be played with the mouse alone or with the keyboard alone.

### Controls

The game always asks a yes-or-no question: one key and one mouse button say **yes**, another key and button
say **no**. Where you click does not matter.

| Action | Mouse | Keyboard |
|---|---|---|
| **Yes**: confirm, choose the highlighted menu item, answer "Yes", drop the block | left click | Enter |
| **No**: back, answer "No", pause the game | right click | Backspace (also Esc or F2) |
| Move through menus | wheel up / down | arrows up / down |
| Drop the block (the game only) | left click | Space (also Enter) |
| Full screen on / off | — | F11 |

- "Yes" presses the left soft key of the phone when the screen shows a label on the left (*Yes*, *Select*...), and
  the centre key otherwise. So it answers the sound question at start-up, confirms in menus and drops the block
  in the game.
- In the main menu "No" is the game's own *Exit* command: it closes the game at once, with no question.
- **Name entry** works like a phone: press `2` once for A, twice for B, three times for C, and so on (any of the
  letter keys A, B, C also presses `2`). Backspace deletes the last letter (and goes back when the name is empty),
  Enter confirms. Delete is the phone's clear key.
- Phone keys, if you want them: the digits `0`–`9`, `*`, `#`, F1 (left soft key), F2 (right soft key); the letters
  act as the phone keypad (ABC = 2, DEF = 3...).
- Options (window size, `--mouse 0` to ignore the mouse, and more): [`engine/docs/LCDUI.md`](engine/docs/LCDUI.md).

### Secret code: MANHATTAN

The original game hides a sandbox code for *Build City*. The code is part of the game itself; the port adds nothing.

- **Where**: only on the *Build City* map (the 5×5 grid of lots).
- **What to type**: `6 2 6 4 2 8 8 2 6`, or simply `M A N H A T T A N` on the PC keyboard (the letters act as the
  phone keypad; `--letter-keys 0` turns that off). Any other key starts the code over. There is no time limit.
- **Confirmation**: there is no dedicated message. The unlock tip about the highest building appears, unless
  this city has already shown it.
- **Effect**: every building can be chosen and placed, with no population or neighbour requirements. Losing
  all lives no longer ends a tower; press `#` while building to end it.
- **But**: nothing is saved (neither the city nor the tower records), and no Hall of Fame scores are recorded.
  Earlier saves stay as they were. The code lasts until the game exits; the next start is normal again.

## Notice and license

This is an **unofficial**, non-commercial fan project for game preservation and interoperability, **not affiliated
with, endorsed by or sponsored by** Digital Chocolate, Inc., Sumea or any later owner of the game. *Tower Bloxx*,
*Digital Chocolate*, *Sumea*, *Java*, *J2ME* and the related names are trademarks of their respective owners,
mentioned only to identify the game this port is compatible with. To use this software you must own the original game.

This repository holds only build scripts and this file; the engine (`engine\`, a separate repository) is written
from scratch.

No license has been chosen yet for the code of this project: until then, all rights are reserved by its
author. The game, its names and its data belong to their respective owners.
