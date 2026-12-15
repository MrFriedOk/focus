import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Rectangle {
    id: root

    required property var modelData

    height: 50
    radius: D.General.radius
    color: D.Theme.surfaceContainerLow

    Behavior on visible {
        NumberAnimation {
            target: root.scale
            from: 0
            to: 1
            duration: D.General.anim.dur
        }

    }

}
