import QtQuick
import Quickshell
import QtQuick.Shapes
import qs.data as D
import "."

Item {
    id: root

    property bool show: false

    width: show ? 800 : D.General.bar.gap
    height: show ? 600 : 400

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
            id: monitorArea

            hoverEnabled: true
            onClicked: root.show = true

            anchors {
                fill: parent
            }

        }

        Behavior on color {
            ColorAnimation {
                duration: D.General.anim.dur
            }

        }

    }

    Shape {
        // Component.onCompleted: console.log("Monitor.qml created", width, height)

        id: shape

        width: root.width
        height: root.height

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
            startY: -r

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
