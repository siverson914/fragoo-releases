# Fragoo

A fast arena shooter in a world of clay bricks that really break. This is an early version: expect rough edges.

## Play

**Windows** (64-bit, Windows 10 or 11)

1. Download [play-fragoo.cmd](https://github.com/siverson914/fragoo-releases/releases/latest/download/play-fragoo.cmd) into a folder of its own.
2. Double-click it. It downloads the game, starts it, and brings in new versions by itself from then on.

Windows may say "unknown publisher", because the game is not signed: choose **More info**, then **Run anyway**.

**Linux** (64-bit)

```
curl -fLO https://github.com/siverson914/fragoo-releases/releases/latest/download/play-fragoo.sh
sh play-fragoo.sh
```

You can also download the whole game from [Releases](https://github.com/siverson914/fragoo-releases/releases/latest), unpack it, and start `frag.exe` or `frag.x86_64`.

**The test version:** `play-fragoo beta` on Windows, `sh play-fragoo.sh beta` on Linux. Newer, and less tried.

## Good to know

- It needs a graphics card with Vulkan (or DirectX 12 on Windows), and a processor from about 2013 or later (AVX2).
- Everything is kept in the `fragoo` folder beside the start file: delete it and the game is gone. The game writes a log of each play in there. It sends nothing anywhere.
- What others made and we use is listed in the game's `licenses` folder.
