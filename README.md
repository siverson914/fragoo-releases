# Fragoo

A fast arena shooter in a world of clay bricks that really break. This is an early version: expect rough edges.

## Play

**Windows** (64-bit, Windows 10 or 11)

1. Download [FragooSetup.exe](https://github.com/siverson914/fragoo-releases/releases/latest/download/FragooSetup.exe) and open it.
2. It installs Fragoo for you only (no admin rights), with a Start menu and a desktop shortcut, then downloads the game and starts it. From then on the shortcut brings in each new version by itself before the game starts.

Windows may say "Windows protected your PC", because the game is not signed yet: choose **More info**, then **Run anyway**.

To remove it: Settings, Apps, Fragoo, Uninstall. It asks whether to keep your settings and guest sign-in.

Or without installing: [fragoo-windows.zip](https://github.com/siverson914/fragoo-releases/releases/latest/download/fragoo-windows.zip) (no updates), or [play-fragoo.cmd](https://github.com/siverson914/fragoo-releases/releases/latest/download/play-fragoo.cmd) in a folder of its own (updates).

**Linux** (64-bit, glibc 2.28 or newer: Ubuntu 20.04 and later, Debian 10 and later, RHEL and Rocky 8 and later, Fedora, Arch, SteamOS; not musl ones such as Alpine)

1. Download [fragoo-linux.tar.gz](https://github.com/siverson914/fragoo-releases/releases/latest/download/fragoo-linux.tar.gz).
2. Unpack it into a folder of its own and run `./install.sh` there (no sudo: it installs for you only):

```
mkdir fragoo && tar -xzf fragoo-linux.tar.gz -C fragoo && cd fragoo && ./install.sh
```

3. Start **Fragoo** from your app launcher, or run `fragoo`. Each start brings in the newest version, as on Windows.

It puts the game in `~/.local/share/fragoo`, the launcher in `~/.local/bin/fragoo`, and Fragoo in your app launcher with its icon. If your Linux is too old for the game, install.sh says so. To remove it: `fragoo --uninstall` (it asks whether to keep your settings).

Or without installing: start `frag.x86_64` in the unpacked folder (no updates), or [play-fragoo.sh](https://github.com/siverson914/fragoo-releases/releases/latest/download/play-fragoo.sh) in a folder of its own (`sh play-fragoo.sh`, updates).

**Mac** (Apple silicon: M1 and later, macOS 26 or newer; not Intel Macs)

1. Download [fragoo-mac.zip](https://github.com/siverson914/fragoo-releases/releases/latest/download/fragoo-mac.zip) and open it: Fragoo.app comes out of it. Move it to Applications if you like.
2. The game is not signed by Apple yet, so the first time the Mac says "Apple could not verify Fragoo is free of malware". Choose **Done**, then open System Settings, Privacy and Security, scroll down, and choose **Open Anyway** for Fragoo. After that it opens like any app.

It does not update itself yet: download it again for a new version. Your settings are kept.

## Good to know

- It needs a graphics card with Vulkan (or DirectX 12 on Windows), and a processor from about 2013 or later (AVX2).
- Installed on Windows, everything is in `%LOCALAPPDATA%\Fragoo`; your settings, guest sign-in and the logs of your plays are in its `user` folder, which updates never touch. Invite links (`fragoo://join/CODE`) open the game.
- With a start file instead, everything is kept in the `fragoo` folder beside it: delete it and the game is gone.
- **Play online** signs you in as a guest by itself (a name you can change; Gipity keeps the account) and talks to our game server. Playing against bots sends nothing anywhere.
- What others made and we use is listed in the game's `licenses` folder.
