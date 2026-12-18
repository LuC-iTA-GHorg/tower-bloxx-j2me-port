# Tower Bloxx – unofficial native SDL2 port of the J2ME game

*Tower Bloxx* is a mobile game by Digital Chocolate (Sumea), 2006, written in Java ME (J2ME) with MIDP, the
Nokia `FullCanvas` and M3G (JSR-184) 3D. This repository builds a native 64-bit Windows version of it with
**[j2me-engine](https://github.com/LuC-iTA-GHorg/j2me-engine)**, a from-scratch J2ME runtime in C and SDL2,
included here as a git submodule (`engine\`). No emulator, no virtual machine, no JVM.

> **You need your own copy of the original game.** This repository contains **no game data, no original
> code, no decompiled code and no original assets**. See [NOTICE.md](NOTICE.md).

## Status

**Work in progress.** The build works: the classes of your JAR are translated to C and compiled with the
engine into `build\towerbloxx.exe`, which starts and runs the game logic without a window. The engine's
window, graphics, sound and record stores are still being written, so the game cannot be played yet.

## Requirements

- Windows 10 or 11, 64-bit, and git.
- The original JAR of version 1.5.22, English: `Tower-Bloxx_J2ME_EN_Digital-Chocolate-Inc-v1522.jar`. You
  must supply your own copy; it is not included and it is not downloaded. `build.bat` checks its SHA-256
  (`7aebc77593a68e8bf58ce6e633c2e3bc4fae0d873eb909a64628bb293f920cf0`).
- About 100 MB of free space for the portable build tools (GCC, SDL2), downloaded only on request.
  Alternatively Visual Studio 2022 (or its Build Tools) with the C++ and CMake components: `build.bat msvc`.

## Building

```bat
git clone --recursive https://github.com/LuC-iTA-GHorg/tower-bloxx-j2me-port.git
cd tower-bloxx-j2me-port
rem copy your JAR here (or set GAME_DATA to its folder), then:
build.bat
```

The first time, the engine's `tools\setup_tools.bat` lists what it is going to download (w64devkit with GCC,
CMake and Ninja, SDL2, the SoundFont and `tsf.h`), with URLs, sizes and SHA-256, asks for confirmation and checks every hash before
unpacking. Everything goes into `engine\tools\` (`tsf.h` into `engine\port\third_party\`); nothing is installed on the system.

`build.bat` then translates the classes of your JAR to C in `build\gen\` and compiles them with the engine.
**Do not publish `build\` or `dist\`**: they contain files derived from the game. Output: `build\towerbloxx.exe`
(with `SDL2.dll` and a copy of your JAR next to it). `make_dist.bat` collects what is needed to play in
`dist\`. `build.bat clean` deletes `build\`; `build.bat debug` builds without optimization; after switching
between `msvc` and the portable GCC run `build.bat clean` first.

If you cloned without `--recursive`: `git submodule update --init`.

## Running

Start `build\towerbloxx.exe` (or `dist\towerbloxx.exe`). It reads the game's resources from the JAR next to it;
`--jar FILE` selects another one and `--run-ms N` exits after N milliseconds (headless smoke test).

## License

No license has been chosen yet for the code of this project: until then, all rights are reserved by its
author. The game, its names and its data belong to their respective owners.
