import QtQuick
import Quickshell
import QtQuick.Shapes
import qs.data as D
import "."

Scope {
    id: root

    required property int width
    required property int height

    Rectangle {
        height: 100
        width: D.General.bar.gap

        anchors {
            fill: parent
        }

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
            strokeWidth: -1
            fillColor: "white"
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
            fill: parent
        }

    }

}
