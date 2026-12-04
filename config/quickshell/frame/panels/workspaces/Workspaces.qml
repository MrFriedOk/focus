import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import "."

Item {
    width: 500
    height: 20

    C.Panel {
        thick: parent.height
        length: parent.width

        anchors {
            fill: parent
        }

    }

    Row {
        spacing: 5

        anchors {
            fill: parent
        }

        Repeater {
            model: D.Hyprland.workspaces

            delegate: Pill {
            }

        }

    }

}
