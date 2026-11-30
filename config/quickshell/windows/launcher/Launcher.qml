import QtQuick
import Quickshell
import qs.data as D

Rectangle {
    property real progress: D.Launcher.active ? 1 : 0

    width: 600
    height: 500
    x: (-width)

    anchors {
        bottom: parent.bottom
        horizontalCenter: parent.horizontalCenter
    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
        }

    }

}
