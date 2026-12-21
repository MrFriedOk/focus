# focus

a placeholder name.

![screenshot of a desktop. super exciting](assets/demo4.png)

# Notice

## BUGGED RELEASE

Version 0.4.0 is NOT STABLE. A bug of (apparently) unknown origin causes Quickshell to launch into 8GiB memory usage (NOT NORMAL) and 100% CPU load for a time. No idea where this comes from, but I couldn't fix it before I had to make a release for the project. The bug only occurs under specific conditions. I will list what I do know causes it:

- YouTube (yup, that's it lol). When I am not focused on the workspace with YouTube, and a song changes, the bug happens. Only sometimes.

I would highly recommend not using 0.4.0.

---

As of the latest release, the palette generator, system monitor and wallpaper selector are all in UI. The monitor doesn't display every bit of info that the script exposes yet, but it should work. The wallpaper selector is subject to change and the only directory that it can read is located at `~/Wallpapers`. This can be adjusted manually (in QML), however, and in a future release will be easier to access and change.

Manually editing `data/json/wallpaper.json` isn't recommended, as it will break in most cases. If it does break, delete the file and reload Quickshell. The JSON isn't supposed to be edited anyway. If you want the shell to read your wallpapers, the best way to do so is by placing some in `~/Wallpapers`. I apologize for the inconvenience. Because the Rust script is run at startup, you will need to reload Quickshell for the wallpapers to be cached and added to the model.

---

These features are intended to be updated to be more convenient.

# About

I sort of gave up on maurice, my previous attempt to learn Quickshell, so I wanted to try something new and try to learn more.
Not really a "rice", it's mostly just a Quickshell.. shell. It does come with the basics needed to get a desktop showing stuff (with zero system-level config), but there isn't much "ricing" beyond Quickshell.

## Quickshell

The most visual aspect of the project, it's the bar, lock screen (WIP) and background (no wallpaper yet). The engine reacts to any changes, so any change to a value gives immediate visual feedback, and you don't need to worry about drawing a frame or updating stuff like you would literally anywhere else.

### Redundancy

I tried to build this shell around not being redundant, previous projects absolutely were. I have more work to do, but the main screen is the only thing with every feature visible. A lot of features are not created at all on extra monitors.

## Everything Else

Hyprland/Kitty/Fish, the basics. They're setup for ease of use (and highly subjective configs), but they do work with Quickshell to make a desktop look more uniform. The whole project needs work, so everything looks bland right now (as you can see with that super _cool_ screenshot).

## Process

My problem with maurice was how the code was barely reusable, I genuinely sucked at not making spaghetti code and it caught up to me once I had put a lot of hours into it.

My aim with this project was to try to reuse code more, and I think I did do better (`Graph`, `Gauge`, for example). It's obviously not much and honestly a poor excuse for a "rice", but I would like to work on it more and try to implement features I had planned. Quickshell makes reusing code stupid easy, you just make your own custom component and design it in a way that can actually be reused. I'm going to be doing this more, but I think it's fair to say I have cut down a little on the bloat of code that is maurice.

Shapes, shapes, shapes. A lot of this project consists of `Shape`s and their paths. I realy learned a lot about how to make them work though, and I, in all honesty, am starting to _tolerate_ my project. It's not done, it needs work, but I am starting to notice genuine benefits of putting effort into this project.

## Installing

Get the latest [release](https://github.com/MrFriedOk/focus/releases).

System-level configuring/installs are not handled.

Ensure you have the below installed. Configuration may not be necessary

### Dependencies

This rice isn't huge, but custom binaries are included besides Quickshell (and all the other dependencies) which add up. Quickshell also doesn't fare well against low RAM, you'll probably want ["the standard"](https://www.hp.com/us-en/tech-takes/components/buyers-guide/how-much-ram-do-i-need-every-use.html) free. Haven't tried on anything below 16GB though. From what I have seen, Quickshell can use 200MB-500MB memory, which is diabolical. I should try to optimize, but even completely unconfigured Quickshell lands in that range. For now, Sam Altman might be satisfied with the current usage. Just be sure to sprinkle in a few Chrome tabs too.

Speaking _of_ memory, please read the "BUGGED RELEASE" notice at the top.

- `hyprland`, this is a Hyprland rice.
- `networkmanager`, Quickshell uses this as a backend I believe. The network widgets may very well require it.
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
sudo pacman -S --needed hyprland quickshell pipewire upower networkmanager
```

Each release (and the repo) contains an install script. Ensure that this script has execute perms. All it does is back up directories and copy the data from the `config` folder and puts them in the default config path for their corresponding app.

Make sure you get the release's `.zip`, not the source code. Extract it and then run the `install.sh` script. Paths are absolute so it doesn't matter where the folder is extracted. Just make sure to dispose of the folder as necessary, it does not delete itself.

> [!WARNING]
> I have run this script several times but please run it with caution. Treat every directory it will replace and backup (`quickshell`,`fish`,`kitty`,`hypr`) as if it will **_NOT_** be backed up.
> Be careful with scripts online!

Once the script has been run and the directories are in the right place, you should be good. Quickshell will not run, but should when Hyprland starts next session. Alternatively, run `qs -d` in the terminal (if already in Hyprland) to launch Quickshell and detach it from the terminal.
It may also be helpful to run `hyprctl reload` to refresh the Hyprland config. Doing this will not run auto exec commands, however.

## Using

### Keybinds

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
- Super W, wallpaper selector, see below
- Left Super, open the launcher (major WIP, very heavy. Read the notice at the top)
- Super L, lock session. UI not finished, PAM auth works.

### Features

#### Wallpaper

Using the wallpaper selector keybind, you can show a list of your wallpapers. Please do keep in mind that (currently) the directory that the script reads is `~/Wallpapers` (subject to be customizable).

Give it a little time, especially if you have quite a few wallpapers. The scripts caches all of your wallpapers to speed up UI (which may be controversial). Every image is set to a fixed aspect ratio at a fixed width and height, but this directory can get bloated. I **_DO NOT_** have a feature to clear cache, and will not add one, because I don't want to deal with deleting user files. See below to clear cache.

Use arrows to navigate the selected wallpaper, then hit space to run the script to set it and adjust colors (I know space is weird, enter didn't work for some reason).

> [!NOTE]
> There are currently no defaults for the colors generated or the coordinates for the clock. Same with values of the wallpaper JSON, except for `hideri.png` lol. So unless you have an image called `hideri.png` in `~/Wallpapers`, you're not going to see anything without using the selector. After that, colors will also change.
>
> It's not intended this way, but `moving.json` and `md3Generated.json` come from my system. This needs to be changed.

##### Clear cache

The wallpaper cache directory is located at `~/.cache/focus/wallpapers`, which contains all of the wallpapers' thumbnails that the script finds (on Quickshell first run). The script leaves thumbnails that are already cached alone, so no new ones are added. To clear it, just remove the contents however you like.

For example, (in `~/.cache/focus/wallpapers/`) `rm ./*`.

> [!NOTE]
> Wallpapers no longer in the wallpaper directory are _not_ cleared in cache.

> [!WARNING]
> PLEASE be careful deleting stuff. I don't mean to insult your intelligience, I just want to cover everything. I didn't include cache clearing in the script for this reason, I don't trust myself, so I put all the trust on the user, sorry...

#### Monitor

To display the monitor, hover over the left frame, you will see a little shape change color. This is the indicator, click on it to display the monitor. Hovering over the monitor area transfers hover status to the shape, so leaving the shape dismisses it.

#### Notification

The panel shows up only on notification, hovering over the panel expands the UI, and you can then dismiss it early if you wish. Staying hovered resets the auto-dimiss timer.

#### Center Panel

Hitting the "network buttons" ("BT","N") (subject to change) shows an enumeration-like panel in the center, only one screen can be active at a time, and you can dismiss the center panel by hitting the "x" or the respective network button.

An IO button in N's screen allows you to soft rfkill your WiFi device. I don't know how Quickshell does it, I guess it just rfkills all of the devices, I'm not sure.

#### Dark/Light Mode

The button in the top left, labeled "D"/"L" lets you toggle the color mode. Whichever mode it is, it's saved to JSON, so your choice persists across sessions.

#### Launcher

The playback widget runs on a frame animation, so beware that running it (playing a song and keeping the launcher open) can be expensive. The buttons also don't work, for some reason. Their actions are blocked due to some UI error, I need to fix this.

As of 0.4.0, the launcher can now.. launch. The search results are not good (due to the searches being based on a single haystack, with no individual weight for things like app names. Steam is a very good example of this), but it works, you can launch stuff.
Navigate with arrows and type.. with your keys. The widget takes focus, so it should let you just type upon opening the launcher. Sometimes (no idea why), focus will shift, so you're typing and then accidentally type in a terminal or something. Just be careful with this. It's extremely annoying, but every time I _try_ to create the bug, it doesn't happen.

#### Lyrics

0.4.0 introduces lyrics, which mostly work. The Rust backend doesn't produce great results, and ALL results (I mean ALL) are cached to avoid spamming lrclib.net. Files can reach up to about 100KiB (vary wildly, some are like 10KiB... or nothing), probably a lot more for other songs. I will go through where the cache is located and how to clear it, as I am not making it my responsibility to clear it.

##### Clear Cache

The cache is located at `~/.cache/focus/lyrics/`. To delete, use your preferred method of deletion, and remember to be very careful.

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
- [`walkdir`](https://docs.rs/walkdir/latest/walkdir/)
- [`directories`](https://docs.rs/directories/latest/directories/)
- [Desmos graphing](https://www.desmos.com/calculator) (mostly included this because funny but it's a fair "citation")
- [`tokio`](https://tokio.rs/)
- [`reqwest`](https://docs.rs/reqwest/latest/reqwest/)
- [Rust Docs](https://doc.rust-lang.org/stable/)
- [`lrclib.net`](https://lrclib.net/) and its API docs
- [`freedesktop-desktop-entry`](https://docs.rs/freedesktop-desktop-entry/latest/freedesktop_desktop_entry/index.html)
