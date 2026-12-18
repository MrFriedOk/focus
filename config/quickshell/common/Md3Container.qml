import qs.data as D
import Quickshell
import QtQuick

Rectangle {
    required property bool vertical

    radius: vertical ? width : height
    color: D.Theme.surfaceContainer

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.durLong
        }

    }

}
