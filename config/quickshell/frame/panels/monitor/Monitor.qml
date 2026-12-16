import QtQuick
import Quickshell
import QtQuick.Shapes
import qs.data as D
import "."
import QtQuick.Effects

Item {
    id: root

    width: D.Monitor.show ? 800 : D.General.bar.gap
    height: D.Monitor.show ? 600 : 400

    Rectangle {
        height: 400
        width: D.General.bar.gap
        z: 2
        radius: D.General.radius
        color: monitorArea.containsMouse ? D.Theme.surfaceOn : D.Theme.surface

        anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
        }

        MouseArea {
            //property bool on: false

            id: monitorArea

            hoverEnabled: true
            onClicked: D.Monitor.on = true

            anchors {
                fill: parent
            }

        }

        Behavior on color {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

    Shape {
        id: shape

        width: root.width + D.General.radius
        height: root.height
        opacity: D.Monitor.show ? 1 : 0

        layer {
            enabled: true
        }

        HoverHandler {
            id: mArea

            onHoveredChanged: {
                D.Monitor.on = false;
                D.Monitor.hovered = hovered;
            } //monitorArea.on = false
        }

        Content {
            anchors {
                fill: parent
                margins: path.r * 2
            }

        }

        anchors {
            leftMargin: D.General.bar.gap
            fill: parent
        }

        ShapePath {
            id: path

            property int r: D.General.radius

            strokeWidth: -1
            fillColor: D.Theme.surface
            startX: 0
            startY: 0

            PathArc {
                x: path.r
                y: path.r
                radiusX: path.r
                radiusY: path.r
                direction: PathArc.Counterclockwise
            }

            PathLine {
                x: shape.width - path.r
                y: path.r
            }

            PathArc {
                x: shape.width
                y: path.r * 2
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: shape.width
                y: shape.height - path.r * 2
            }

            PathArc {
                radiusX: path.r
                radiusY: path.r
                x: shape.width - path.r
                y: shape.height - path.r
            }

            PathLine {
                x: path.r
                y: shape.height - path.r
            }

            PathArc {
                x: 0
                y: shape.height
                radiusY: path.r
                radiusX: path.r
                direction: PathArc.Counterclockwise
            }

        }

        Behavior on opacity {
            NumberAnimation {
                duration: D.General.anim.dur
            }

        }

    }

    Behavior on width {
        NumberAnimation {
            duration: D.General.anim.durLong
            easing.type: Easing.InOutQuad
        }

    }

    Behavior on height {
        NumberAnimation {
            duration: D.General.anim.durShort
            easing.type: Easing.InOutQuad
        }

    }

}
