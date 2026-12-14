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

            readonly property real r: C.Methods.clamp(0, D.General.radius / 2)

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

            Behavior on fillColor {
                ColorAnimation {
                    duration: D.General.anim.durLong
                }

            }

        }

    }

    Row {
        id: row

        readonly property int count: 10

        spacing: 5

        anchors {
            leftMargin: row.count + 2
            topMargin: D.General.bar.gap
            fill: parent
        }

        Repeater {
            id: repeater

            model: row.count

            delegate: Pill {
                implicitWidth: (root.width / (repeater.model + 1)) - (row.anchors.margins / repeater.model) // divide total width by how many pill there should be + 1 cuz idk. also subtract the margins, something's wrong tho.
                workspaces: D.Hyprland.workspaces
                workspace: D.Hyprland.workspace
            }

        }

    }

}
