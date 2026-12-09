import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import "."
import QtQuick.Shapes

Item {
    id: root

    width: 500
    height: 20

    anchors {
        bottomMargin: D.General.bar.gap
    }

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            readonly property real r: C.Methods.clamp(0, D.General.radius / 4) //root.radius //Math.max(0, Math.min(root.radius, (root.thick - root.gap) / 2, root.length / 2))

            startX: 0 //-path.r //-path.r //0 + root.radius
            startY: 0 //root.gap + path.r
            strokeWidth: -1
            fillColor: D.Theme.surface

            PathArc {
                y: 0
                x: 0
                radiusY: root.thick - path.r
                radiusX: path.r
                direction: PathArc.Counterclockwise
            }

            PathArc {
                radiusX: path.r
                radiusY: path.r
                y: (root.thick - path.r)
                x: path.r
            }

            PathLine {
                y: root.thick - root.gap
                x: root.length + path.r
            }

            PathArc {
                radiusX: path.r
                radiusY: root.thick
                y: 0
                x: root.length //+ path.r
            }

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
