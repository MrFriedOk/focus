import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import "."
import QtQuick.Shapes

Item {
    id: root

    width: 500
    height: 200

    anchors {
        bottomMargin: D.General.bar.gap
    }

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            readonly property real r: C.Methods.clamp(0, D.General.radius) //root.radius //Math.max(0, Math.min(root.radius, (root.thick - root.gap) / 2, root.length / 2))

            startX: -r
            startY: root.height
            strokeWidth: -1
            fillColor: D.Theme.surface

            PathArc {
                direction: PathArc.Counterclockwise
                radiusX: path.r
                radiusY: path.r
                x: 0
                y: root.height - path.r
            }

            PathLine {
                x: 0
                y: path.r
            }

            PathArc {
                //direction: PathArc.Counterclockwise
                radiusX: path.r
                radiusY: path.r
                y: 0
                x: path.r
            }

            PathLine {
                x: root.width - path.r
                y: 0
            }

            PathArc {
                x: root.width
                y: path.r
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: root.width
                y: root.height - path.r
            }

            PathArc {
                direction: PathArc.Counterclockwise
                x: root.width + path.r
                y: root.height
                radiusX: path.r
                radiusY: path.r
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
