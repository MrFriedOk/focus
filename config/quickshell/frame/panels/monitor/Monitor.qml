import QtQuick
import Quickshell
import QtQuick.Shapes
import qs.data as D
import "."

Item {
    id: root

    Rectangle {
        //monitorArea.hovered ? D.Theme.surfaceOn : D.Theme.surface

        x: 2
        //radius: D.General.radius
        color: "white"

        anchors {
            margins: 1
            fill: parent
        }

    }

    HoverHandler {
        id: monitorArea
    }

    Shape {
        // Component.onCompleted: console.log("Monitor.qml created", width, height)

        id: shape

        width: root.width
        height: root.height

        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            property int r: D.General.radius

            strokeWidth: -1
            fillColor: D.Theme.surface
            startX: 0
            startY: 0

            PathLine {
                x: root.width
                y: 0
            }

            PathLine {
                x: root.width
                y: root.height
            }

            PathLine {
                x: 0
                y: root.height
            }

        }

        Behavior on width {
            NumberAnimation {
                duration: D.General.anim.dur
                easing: Easing.InOutQuad
            }

        }

        Behavior on height {
            NumberAnimation {
                duration: D.General.anim.dur
                easing: Easing.InOutQuad
            }

        }

    }

    Content {
        anchors {
            fill: shape
        }

    }

}
