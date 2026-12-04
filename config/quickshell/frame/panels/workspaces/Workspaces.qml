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
        id: row

        spacing: 5

        anchors {
            fill: parent
            margins: 8
        }

        Repeater {
            id: repeater

            model: 10

            delegate: Pill {
                implicitWidth: (root.width / (repeater.model + 1)) - (row.anchors.margins / repeater.model) // divide total width by how many pill there should be + 1 cuz idk. also subtract the margins, something's wrong tho.
                workspaces: D.Hyprland.workspaces
                workspace: D.Hyprland.workspace
            }

        }

    }

}
