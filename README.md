# focus

a placeholder name.

![screenshot of a desktop. super exciting](assets/demo2.png)

# Notice
As of this latest release, a lot of features (Rust backend stuff) function but are not easily accessible via QML, so please refer to the steps below to configure your shell. This is ***not*** permanent by any means, I intend to fix this as soon as I can. As of now, it's probably just best *not* to use this shell, it's nothing special. 
## Wallpaper
The convenience is there, it just isn't in the UI yet. A singleton reads and writes to a JSON file located in Quickshell's `data/json/wallpaper.json` folder. It is gitignored so my configs don't leak into the remote. To set a wallpaper, this exact format must be followed and ONLY assuming that there is a directory called `Wallpapers` DIRECTLY under user home. I intend to make this configurable, for obvious reasons. 
```json
// ~/.config/quickshell/data/json/wallpaper.json
{
	"wallpaperName": "yourWallpaper.imageExtension" 
}
```
If this is set correctly and the format is followed, Quickshell should read the changes and adjust the wallpaper. 
## Palette generator
This is also tedious to use and hasn't yet been implemented, but a path needs to be provided as an argument. You can use ~ to get to a directory (`~/Wallpapers`, for example), I assume because of how terminals work. 
Navigate to the binary located at `data/rust/colors/colors` (relative to the Quickshell root). Run the binary by... running it, then you *must* provide a path. Again, it doesn't have to be absolute because of the terminal I believe. For example, in the `colors` directory (not to be confused with the binary)
```shell
./colors ~/Wallpapers/hideri.png
```
The script will update the `md3Generated.json` and Quickshell will adapt.
## Monitor
This one is less tedious to run, but doesn't look great right now.. because it isn't supposed to be read by humans. 
Same thing, relative to the Quickshell path, binary can be found`data/rust/monitor/monitor`. Navigate to the parent directory and call the binary like,
```shell
./monitor
```
and it just runs... until you Ctrcl C it. It should genuinely show stats, but they aren't very readable, as mentioned. 

---
Again, I do *not* plan to keep these as inconvenient as they are, I just never got around to implementing them in UI. I wrote them in Rust because it removed the need for some dependencies (matugen, for example) and I could not help myself from writing Rust. 

# About

I sort of gave up on maurice, my previous attempt to learn Quickshell, so I wanted to try something new and try to learn more.
Not really a "rice", it's mostly just a Quickshell.. shell. It does come with the basics needed to get a desktop showing stuff (with zero system-level config), but there isn't much "ricing" beyond Quickshell.

## Quickshell

The most visual aspect of the project, it's the bar, lock screen (WIP) and background (no wallpaper yet). The engine reacts to any changes, so any change to a value gives immediate visual feedback, and you don't need to worry about drawing a frame or updating stuff like you would literally anywhere else.

### Redundancy
I tried to build this shell around not being redundant, previous projects absolutely were. I have more work to do, but the main screen is the only thing with every feature visible. A lot of features are not created at all on extra monitors.



## Everything Else

Hyprland/Kitty/Fish, the basics. They're setup for ease of use (and highly subjective configs), but they do work with Quickshell to make a desktop look more uniform. The whole project needs work, so everything looks bland right now (as you can see with that super *cool* screenshot).

## Process

My problem with maurice was how the code was barely reusable, I genuinely sucked at not making spaghetti code and it caught up to me once I had put a lot of hours into it.

My aim with this project was to try to reuse code more, and I think I did do better (`Graph`, `Gauge`, for example). It's obviously not much and honestly a poor excuse for a "rice", but I would like to work on it more and try to implement features I had planned. Quickshell makes reusing code stupid easy, you just make your own custom component and design it in a way that can actually be reused. I'm going to be doing this more, but I think it's fair to say I have cut down a little on the bloat of code that is maurice.

## Installing

Get the latest [release](https://github.com/MrFriedOk/focus/releases).

System-level configuring/installs are not handled.

Ensure you have the below installed. Configuration may not be necessary

### Dependencies
A minimum of 6MiB disk space is required. Not huge, but custom binaries are included besides Quickshell (and all the other dependencies) which add up. Quickshell also doesn't fare well against low RAM, you'll probably want ["the standard"](https://www.hp.com/us-en/tech-takes/components/buyers-guide/how-much-ram-do-i-need-every-use.html) free. Haven't tried on anything below 16GB though. From what I have seen, Quickshell can use 200MB-500MB memory, which is diabolical. I should try to optimize, but even completely unconfigured Quickshell lands in that range. For now, Sam Altman might be satisfied with the current usage. Just be sure to sprinkle in a few Chrome tabs too.
- `hyprland`, this is a Hyprland rice.
- `pipewire`, required for audio ctl and monitoring.
- `quickshell`, Quickshell is the majority of this rice.
- `upower`, required for battery monitoring. Shell checks for battery, so if it is not installed, the widget probably wont show up.
- A font. `noto-fonts` is a good choice, and is what is used in the Quickshell config. Text will still show up if you're missing a specific font.

#### Others

Mostly for my convenience, but these are things I have installed/configured/used somewhere in a config. Probably not super crucial to functioning.

- `firefox`
- `hyprshot`, screenshot util.
- `kitty` (Hyprland actually recommends this)
- `fish`, shell
- `starship`, fish initializes starship. No config required, but this rice does not have any config for it, so defaults will be used.
- `eza`, better `ls`. Included in fish config.
- `ttf-atkinson-hyperlegible`, font in the kitty config. Not necessary, just make sure you have _a_ font installed. Wait does this even work? Nevermind, I'll just leave this here.

### Guide

I main Arch Linux. I am sorry, but the line below is only applicable to `pacman`

```
sudo pacman -S --needed hyprland quickshell pipewire upower
```

Each release (and the repo) contains an install script. Ensure that this script has execute perms. All it does is back up directories and copy the data from the `config` folder and puts them in the default config path for their corresponding app.

Make sure you get the release's `.zip`, not the source code. Extract it and then run the `install.sh` script. Paths are absolute so it doesn't matter where the folder is extracted. Just make sure to dispose of the folder as necessary, it does not delete itself.

> [!WARNING]
> I have run this script several times but please run it with caution. Treat every directory it will replace and backup (`quickshell`,`fish`,`kitty`,`hypr`) as if it will **_NOT_** be backed up.
> Be careful with scripts online!

Once the script has been run and the directories are in the right place, you should be good. Quickshell will not run, but should when Hyprland starts next session. Alternatively, run `qs -d` in the terminal (if already in Hyprland) to launch Quickshell and detach it from the terminal.
It may also be helpful to run `hyprctl reload` to refresh the Hyprland config. Doing this will not run auto exec commands, however.

## Using

Mentioned before, highly subjective keybinds. Hyprland's keybinding is the bare minimum _for me_, I haven't looked into what objectively works better but this is just what I am used to. Hyprland is also set to the dwindle layout.

- Super T, open Kitty
- Super {num}, change workspaces
- Super Shift {num}, move workspace and follow
- Super S, open "special" workspace (known as scratchpad in [illogical-impulse](https://github.com/end-4/dots-hyprland/) I think?)
- Super F, fullscreen focused window
- Super D, maximize focused window
- Some audio keys bindings set up (vol up/down), just set the XF86 bindings so your keyboard may not have them
- Super arrow, focus in direction
- Super Shift arrow, move window in direction
- Super W, wallpaper selector (does **_NOT_** work right now)
- Left Super, open the launcher (major WIP, MPRIS is the only implemented widget)
- Super L, lock session. UI not finished, PAM auth works.

Nothing in the Quickshell aspect is really interactive as of now, but the clock, being the only one of its kind for now (a `Dragable`, horrid spelling) can be moved around and stuff. Its position is saved to disk when placed down, so it will stay.

The volume gauge can be scrolled to increase/decrease. I really need to fix it tho. Be careful with this one, it isn't particularly strong in terms of scrolling, but you shouldn't raise it too high (especially if you use a trackpad).

## References

- [md3](https://paletacolorpro.com/en/material-design)
- [Quickshell docs](https://quickshell.org/docs/v0.3.2/)
- [Qt docs](https://doc.qt.io/qt-6/)
- [`caelestia-dots` for inspiration](https://github.com/caelestia-dots/shell)
- [Hyprland wiki](https://wiki.hypr.land/)
- [`illogical-impulse` for inspiration](https://github.com/end-4/dots-hyprland/)
- [`sysinfo`](https://docs.rs/sysinfo/latest/sysinfo/index.html#structs)
- [`serde-json`](https://docs.rs/serde_json/latest/serde_json/)
- [`serde`](https://serde.rs/)
- [`material-colors`](https://docs.rs/material-colors/latest/material_colors/index.html)
- [`clap`](https://docs.rs/clap/latest/clap/)
- [`dominant-color`](https://docs.rs/dominant-color-rs/latest/dominant_color_rs/)
- [`image`](https://docs.rs/image/latest/image/)
