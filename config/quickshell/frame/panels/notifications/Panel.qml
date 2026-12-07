import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C

Item {
    id: root

    property real progress: 1
    readonly property var notif: D.Notifications.notif

    width: 300
    height: 125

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

    Item {
        id: content

        anchors {
            fill: parent
        }

        C.PlaybackText {
            text: "hgegqi" //root.notif.appName
            height: 50

            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

        }

    }

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            property int r: D.General.radius

            strokeWidth: -1
            fillColor: D.Theme.surface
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

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
            easing: Easing.InOutQuad
        }

    }

}
