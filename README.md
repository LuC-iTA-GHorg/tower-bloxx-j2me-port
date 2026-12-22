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

## How to play

You need 64-bit Windows 10 or 11, [git](https://git-scm.com/download/win), and your own copy of the game: a `.jar` file, with
any name.

1. Get the port: open a Command Prompt and type

   ```bat
   git clone --recursive https://github.com/LuC-iTA-GHorg/tower-bloxx-j2me-port.git
   ```

   (*Download ZIP* on this page is not enough: it leaves out the engine.)
2. Open the new folder `tower-bloxx-j2me-port`, **drag your JAR and drop it on `build.bat`**.
3. Read the answer. It comes in a moment, before anything is downloaded:

   | Answer | Meaning | What to do |
   |---|---|---|
   | **Compatible** | this copy was tested with the port | nothing, the build goes on |
   | **Not tested** | it is Tower Bloxx, but a copy not in the list | type `y` to try it (it may work, or only in part, or not at all), Enter to stop |
   | **Not compatible** | another game, a version that cannot work, or a damaged file | read the reason and the advice below it |
4. The first time, it lists the build tools it needs (about 100 MB) and asks before it downloads them. Type `y`.
5. When it says `OK`, start `build\towerbloxx.exe`.
6. If you like, tidy up. To play you only need four files of `build\`, listed at the end of the build: `towerbloxx.exe`,
   `towerbloxx.jar`, `SDL2.dll` and `GeneralUser-GS.sf2` (the music). Move them together to any folder and delete all the rest,
   this port included. Your saved games are in another folder and stay. To build another copy you need the port again.

To play another copy of the game, drop that one on `build.bat`: it takes the place of the first. Copies whose name and
vendor are the same share their saved games, as on a phone.

### Tested versions

The version is written in the answer of `build.bat`. The copies marked **Compatible** had a short test: the game starts, and a
game can be played.

| Version | Different copies | Answer of `build.bat` |
|---|---|---|
| Tower Bloxx 1.5.22 (English, French, Italian, German, Spanish) | 1 | **Compatible** |
| Tower Bloxx 1.2.6 | 1 | **Compatible** |
| Tower Bloxx 1.2.4, one of them changed by third parties | 3 | **Compatible** |
| Santa's Tower Bloxx 1.0.08 | 1 | **Compatible** |
| Santa's Tower Bloxx 1.0.41, one of them changed by third parties | 2 | **Compatible** |

Two files with the same game inside count as one copy, whatever their names. A copy that is not in this table gets *Not tested*.

These do not work, and `build.bat` refuses them: the edition called *3D Tower Bloxx*, and versions that draw their 3D
with MascotCapsule (one 1.1.5 and one *multiscreen* 1.0.41 of Santa's).

## Status

**Playable, being polished.** Quick Game and Build City run from start to finish, with 3D, MIDI music, sounds
and saves. Graphics are drawn at four times the phone resolution, and F11 switches to full screen. Still to do: the
exact shape of the font and a full hands-on pass with the mouse.

## Building: details

- Instead of dropping the JAR you can copy it into this folder, or set `GAME_DATA` to its folder, and start `build.bat`;
  or type `build.bat "path of the JAR"`. If there are several games in the folder, it asks you to drop one.
- The path of this folder cannot contain `&`, `%`, `^` or `;`. The path of the JAR can.
- The tools go into `engine\tools\` (GCC, SDL2, a SoundFont). `build.bat` shows every URL, size and SHA-256 first, and
  installs nothing on the system.
- `make_dist.bat` copies the four files needed to play, with a short note, into `dist\`. **Do not publish `build\` or `dist\`**: they contain files derived
  from the game.
- How a copy is recognized: [`engine/docs/JAR-CHECK.md`](engine/docs/JAR-CHECK.md); the list is [`versions.txt`](versions.txt).

## Playing

Run `build\towerbloxx.exe`, or the same file where you moved it. Everything can be played with the mouse alone or with the keyboard alone.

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
- The game never asks for a name: high scores are saved under its default name.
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

This repository holds only build scripts, the list of tested versions and this file; the engine (`engine\`, a separate repository) is written
from scratch.

No license has been chosen yet for the code of this project: until then, all rights are reserved by its
author. The game, its names and its data belong to their respective owners.
