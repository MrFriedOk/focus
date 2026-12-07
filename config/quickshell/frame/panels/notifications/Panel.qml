import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes

Item {
    id: root

    width: 200
    height: 150

    anchors {
        top: parent.top
        right: parent.right
        topMargin: D.General.bar.size
        rightMargin: D.General.bar.gap
    }

    Rectangle {
        anchors.fill: parent
        color: "transparent"
    }

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            property int r: D.General.radius

            startX: -r
            startY: 0

            PathArc {
                x: 0
                y: path.r
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: 0
                y: root.height - path.r
            }

            PathArc {
                x: 0
                y: root.height
                radiusX: path.r
                radiusY: path.r
                direction: PathArc.Counterclockwise
            }

            PathLine {
                x: root.width - path.r
                y: root.height
            }

            PathArc {
                x: root.width
                y: root.height + path.r
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: root.width
                y: 0
            }

        }

    }

}
