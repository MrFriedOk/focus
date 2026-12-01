import Quickshell
import QtQuick
import Quickshell.Wayland
import qs.data as D
import qs.modules as M
import qs.frame as F
import "dynamic"
import "wallpaper"

PanelWindow {
    id: root

    color: D.Theme.surfaceVar
    WlrLayershell.layer: WlrLayer.Background
    exclusionMode: ExclusionMode.Ignore

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    //"transparent"

    Wallpaper {
    }

    M.DragableClock {
    }

}
