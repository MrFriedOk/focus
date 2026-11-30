import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Hyprland

Scope {
    id: root

    readonly property string app: "focus"

    GlobalShortcut {
        appid: root.app
        name: "lock"
        description: "lock the session, DOES NOT UNLOCK"
        onPressed: D.Lock.lock()
    }

    GlobalShortcut {
        appid: root.app
        name: "launcher"
        description: "bring up the launcher"
        onReleased: D.Launcher.toggle()
    }

    GlobalShortcut {
        appid: root.app
        name: "wallpaper"
        description: "select wallpaper"
        onPressed: D.Wallpaper.toggle()
    }

}
