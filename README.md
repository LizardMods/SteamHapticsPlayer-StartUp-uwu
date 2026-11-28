# Steam Haptics Player

This project allows stereo audio to be streamed from a file to the haptics of a Steam controller (2026), practically allowing anything to be played on it's haptic motors.

[<img src="https://img.youtube.com/vi/xfg437QMPSw/maxresdefault.jpg" alt="Want you gone on a Steam Controller" width="500"/>](https://www.youtube.com/watch?v=xfg437QMPSw)

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/N4N6145I0V)

No need to donate, though is greatly appreciated!

I also made [Steam Controller Battery Monitor](https://github.com/Pixel1011/Steam-Controller-Battery-Monitor), since there currently isn't a convenient way to view the controller's exact battery percentage.

## Contents

- [Download](#download)
- [Usage](#usage)
  - [Windows](#on-windows)
  - [Linux](#on-linux)
  - [Command-line usage](#usage-from-command-prompt)
  - [Tips](#tips)
  - [Troubleshooting](#troubleshooting)
- [Automatic Game Startup Sounds (Windows / Steam)](#automatic-game-startup-sounds-windows--steam)
  - [How it works](#how-it-works)
  - [Setup](#setup)
  - [Add sounds for other games](#add-sounds-for-other-games)
  - [Example Steam launch options](#example-steam-launch-options)
  - [Notes and troubleshooting](#notes-and-troubleshooting)
- [Compiling](#compiling)
- [Changelog](#changelog)

## Download
[**Download the latest build here!**](https://github.com/Pixel1011/SteamHapticsPlayer/releases/latest)

## Usage

**Supported device:** Steam Controller (2026). Other controllers are unsupported.

**Requirements:** FFmpeg on PATH

#### **Note For puck audio:**
- When streaming audio via the Puck, you may encounter popping noises or other audio quality issues due to packet loss. Wired should normally be much cleaner.

---

#### On Windows
1. Open Powershell in the file directory where you have extracted the executable
2. (skip if already installed) Install FFmpeg with `winget install ffmpeg`
3. Run the program with `.\\steam-haptics-player.exe [AUDIO_FILE]`
4. Profit!

OR

1. (skip if already installed) Install FFmpeg with `winget install ffmpeg` in powershell
2. Drag an audio file onto the executable.

#### On Linux
1. Right click inside the folder
2. Click "Open in Terminal"
3. (skip if already installed) Install FFmpeg with a package manager of your choice
4. Install libhid 
   - Debian/Ubuntu: `sudo apt install libhidapi-dev`
   - Arch: `sudo pacman -S hidapi`
5. Type `chmod +x steam-haptics-player` to make the program executable
6. Run the program with `./steam-haptics-player [AUDIO_FILE]`
7. Profit!


### Usage from command prompt:
```text
Usage: steam-haptics-singer.exe <file path>
```

### Tips
- Try pressing the controller (while upright) down into a solid object, it will make the sound **much** louder

### Troubleshooting
- **ffmpeg not found**
  - Install `ffmpeg` and ensure it is on your `PATH` (`winget install ffmpeg` on Windows).
- **if anything else fails:**
  - Try restart the program and controller, use another audio file to test,
  - Try connect the steam controller directly via USB and then try again.
  - No controller found on linux
    - Try running with sudo, if that works, you may need an appropriate udev rule for /dev/hidraw* devices

---

## Automatic Game Startup Sounds (Windows / Steam)

You can optionally play a sound through the Steam Controller's haptic motors whenever a specific Steam game starts. This uses a small Windows Script Host (VBScript) launcher and Steam's built-in launch options.

This is an optional Windows-only setup. The normal command-line usage above continues to work as before.

### How it works

For a game with startup audio enabled, Steam uses the VBS launcher to run the game's original launch command. Steam replaces `%command%` with the game's normal launch command and passes that command to the script. The script:

1. Plays the selected audio file with `steam-haptics-player.exe`.
2. Waits for the audio playback process to finish.
3. Starts the original game command that Steam supplied.

The game remains associated with its normal Steam library entry. You configure only the games for which you want a startup sound.

**Important:** `%command%` is a built-in Steam launch-options placeholder.

### Setup

1. Download or build Steam Haptics Player and make sure it works normally first.
2. On Windows, install FFmpeg and ensure it is available on your `PATH`.
3. Keep the executable, your `sounds` folder, and the `VBS` folder together in one project folder. For example:

   ```text
   uwu_engine/
   ├── steam-haptics-player.exe
   ├── sounds/
   │   ├── startup-sound.mp3
   │   └── another-sound.mp3
   └── VBS/
       └── ExampleGame.vbs
   ```

4. Copy [VBS/ExampleGame.vbs](VBS/ExampleGame.vbs) into your project's `VBS` folder if it is not already there.
5. Open the VBS file in a text editor. Change the `sound` line so it points to the audio file you want to play. The example uses `sounds\startup-sound.mp3`.
6. In Steam, right-click the game and choose **Properties**.
7. Under **General → Launch Options**, enter the full path to your VBS file, followed by a space and `%command%`. Keep the path in quotation marks. For example:

   ```text
   "D:\uwu_engine\VBS\ExampleGame.vbs" %command%
   ```

8. Close Properties and launch the game normally from Steam.

Use the actual folder path on your computer; the example path above is only a sample. The VBS launcher finds `steam-haptics-player.exe` and the `sounds` folder relative to its own location, so keep the `VBS` folder inside the same project folder as the executable and `sounds` folder.

### Add sounds for other games

You do not need a separate program for each game. Make a copy of `ExampleGame.vbs` for each game you want to customize, then change only the sound filename in that copy.

For example, if your project contains `sounds\portal.mp3`, change the line to:

```vbscript
sound = projectPath & "\sounds\portal.mp3"
```

Then set that game's Steam Launch Options to the path of its new VBS file, followed by `%command%`.

### Example Steam launch options

If your project is installed at `D:\uwu_engine`, these are examples:

| Game | Launch options |
| --- | --- |
| Example game | `"D:\uwu_engine\VBS\ExampleGame.vbs" %command%` |
| Portal | `"D:\uwu_engine\VBS\Portal.vbs" %command%` |
| GTA V Enhanced | `"D:\uwu_engine\VBS\GTA5_Enhanced.vbs" %command%` |

The VBS filename is up to you. Each game's launch options should point to its own VBS file.

### Notes and troubleshooting

Controller connection: The Steam Controller must be connected for the startup sound to play. Wired USB generally provides the best audio quality. When using the wireless puck, audio quality may vary due to packet loss, so you may notice popping or reduced sound quality.

- If the game does not start, check that `%command%` is present after the quoted VBS path.
- Check that the VBS path is correct and enclosed in quotation marks.
- Check that the sound filename matches the file in the `sounds` folder.
- Test the audio player directly first if no sound plays.
- This guide assumes the executable is named `steam-haptics-player.exe` and is in the project folder one level above `VBS`.
- This startup integration uses Windows Script Host and Steam launch options. It is not intended for Linux or SteamOS.

---

## Compiling
**Build (Linux / WSL)**

```bash
sudo apt update
sudo apt install build-essential pkg-config libhidapi-dev
make
```

**Build (Windows, MSYS2 UCRT64)**
```bash
pacman -Syu

pacman -S mingw-w64-ucrt-x86_64-gcc \\
          mingw-w64-ucrt-x86_64-hidapi \\
          mingw-w64-ucrt-x86_64-make \\
          mingw-w64-ucrt-x86_64-pkgconf

make
```

## Changelog
[v1.4.1]
Fix for windows to actually show µ symbol instead of mojibake
Support for SteamOS and Steam Machine's internal puck

[v1.4.0]
(Thanks @iczero for your knowledge!), 
Add support for (and use) 16bit 8khz audio on wired, 
Use 8 bit µlaw for puck instead, for better audio quality, 
Simplify pcm setup immensely, 
Removed -s option as pcm setup is much faster

[v1.3.1]
Compile statically (so i dont have to ship dll files)

[v1.3.0]
Added progress bar, reworked how files are loaded

[v1.2.0]
Fixed controller detection with puck (Thanks @CrazyCritic89)

[v1.1.0]
Linux support, 
Checks for ffmpeg

[v1.0.0]
Initial release!

I spent a lot of time and effort reverse engineering the Steam controller's firmware to find the HID commands needed to do this so i would appreciate the stars very much!

I was also heavily inspired to do this by CrazyCritic89's [SteamHapticsSinger](https://github.com/CrazyCritic89/SteamHapticsSinger). I suggest checking it out if you wish to play MIDI files on the steam controller!
(they honestly can sound better than this at times)

If you do happen to make a video with this, please do link back to this github repo so others can try too :steamhappy:
