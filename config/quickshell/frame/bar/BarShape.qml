import QtQuick
import QtQuick.Shapes
import Quickshell
import qs.data as D

Shape {
    id: root

    property real gap: D.General.bar.gap
    property real radius: D.General.radius

    //property real barHeight: D.General.bar.size
    height: D.General.bar.size

    anchors {
        left: parent.left
        right: parent.right
    }

    Timer {
        //debug
        interval: 1000
        running: false
        repeat: true
        onTriggered: console.log("height,", root.height, " gap,", root.gap, " startX/Y,", path.startX, path.startY)
    }

    ShapePath {
        id: path

        fillColor: D.Theme.surface
        startX: root.gap + root.radius
        startY: root.height
        strokeWidth: -1

        PathArc {
            x: root.gap
            y: root.height + root.radius
            radiusX: root.radius
            radiusY: root.radius
            direction: PathArc.Counterclockwise
        }

        PathLine {
            y: 0
            x: root.gap
        }

        PathLine {
            y: 0
            x: root.width - root.gap
        }

        PathLine {
            x: root.width - root.gap
            y: root.height + root.radius
        }

        PathArc {
            x: root.width - root.gap - root.radius
            y: root.height // + root.radius //- root.gap //root.height + root.gap
            radiusX: root.radius
            radiusY: root.radius
            direction: PathArc.Counterclockwise
        }

        Behavior on fillColor {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

}
