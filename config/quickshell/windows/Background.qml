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

    property bool dynamic: false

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

    Component {
        id: dynamic

        Dynamic {
        }

    }

    Component {
        id: regular

        Wallpaper {
        }

    }

    Loader {
        sourceComponent: root.dynamic ? dynamic : regular

        anchors {
            fill: parent
        }

    }

    M.DragableClock {
    }

}
