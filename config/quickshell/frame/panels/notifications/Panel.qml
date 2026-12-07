import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C
import QtQuick.Effects

Item {
    id: root

    property real progress: notif !== null ? 1 : 0
    readonly property var notif: D.Notifications.notif

    onNotifChanged: {
        if (notif.urgency === NotificationUrgency.Critical)
            urgent.start();

    }
    width: 300
    height: 125 * progress

    MouseArea {
        id: mArea

        hoverEnabled: true
        onClicked: D.Notifications.dismiss()

        anchors {
            fill: parent
        }

    }

    SequentialAnimation {
        id: urgent

        ColorAnimation {
            target: path
            property: "fillColor"
            to: D.Theme.error
            duration: D.General.anim.dur
        }

        ColorAnimation {
            target: path
            property: "fillColor"
            to: D.Theme.surface
            duration: D.General.anim.dur
        }

    }

    Connections {
        function onNotifChanged() {
            //root.show = true;
            buffer.restart();
        }

        target: root
    }

    Timer {
        id: buffer

        running: !mArea.containsMouse
        onTriggered: D.Notifications.dismiss()
        interval: 3000
    }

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

        z: 1
        layer.enabled: true

        anchors {
            fill: parent
        }

        C.PlaybackText {
            //wonderful reuse of... this text.
            text: root.notif.appName

            font {
                bold: true
            }

            anchors {
                top: parent.top
                topMargin: 10
            }
            //root.notif.appName

        }

        C.PlaybackText {
            text: root.notif.summary

            anchors {
                top: parent.top
                topMargin: 40
            }

        }

        C.PlaybackText {
            property real progress: mArea.containsMouse ? 1 : 0

            text: "dismiss"
            opacity: progress

            font {
                pointSize: 8
            }

            anchors {
                bottom: parent.bottom
                bottomMargin: 5
            }

            Behavior on progress {
                NumberAnimation {
                    duration: D.General.anim.dur
                }

            }

        }

        layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: shape
        }

    }

    Shape {
        id: shape

        layer.enabled: true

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
