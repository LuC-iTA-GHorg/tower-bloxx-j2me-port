# Tower Bloxx – unofficial native SDL2 port of the J2ME game

*Tower Bloxx* is a mobile game by Digital Chocolate (Sumea), 2006, written in Java ME (J2ME) with MIDP, the
Nokia `FullCanvas` and M3G (JSR-184) 3D. This repository builds a native 64-bit Windows version of it with
**[j2me-engine](https://github.com/LuC-iTA-GHorg/j2me-engine)**, a from-scratch J2ME runtime in C and SDL2,
included here as a git submodule (`engine\`). No emulator, no virtual machine, no JVM.

> **You need your own copy of the original game.** This repository contains **no game data, no original
> code, no decompiled code and no original assets**. See [NOTICE.md](NOTICE.md).

## Status

**Work in progress.** Nothing can be built or played yet. The engine is being written; the game logic is
translated from the original JAR to C at build time, on your computer.

## Requirements

- Windows 10 or 11, 64-bit, and git.
- The original JAR of version 1.5.22, English: `Tower-Bloxx_J2ME_EN_Digital-Chocolate-Inc-v1522.jar`. You
  must supply your own copy; it is not included and it is not downloaded.
- Free space for the portable build tools, downloaded only on request (once the engine has them).

## Building

```bat
git clone --recursive https://github.com/LuC-iTA-GHorg/tower-bloxx-j2me-port.git
cd tower-bloxx-j2me-port
rem copy your JAR here (or set GAME_DATA to its folder), then:
build.bat
```

`build.bat` hands over to the engine's build, which does not exist yet. If you cloned without `--recursive`:
`git submodule update --init`.

The classes of the game are translated to C from your JAR into `build\` and compiled with the engine: do not
publish those generated files.

## License

No license has been chosen yet for the code of this project: until then, all rights are reserved by its
author. The game, its names and its data belong to their respective owners.
