import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import "."

Item {
    id: root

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
            id: repeater

            model: 10

            delegate: Pill {
                width: root.width / repeater.model
                workspaces: D.Hyprland.workspaces
                workspace: D.Hyprland.workspace
            }

        }

    }

}
