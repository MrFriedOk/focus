import Quickshell
import QtQuick
import qs.data as D
import Qt.labs.folderlistmodel

LazyLoader {
    id: root

    property real progress: D.Wallpaper.active ? 1 : 0

    loading: progress === 0 ? true : false

    PanelWindow {
    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
        }

    }

}
