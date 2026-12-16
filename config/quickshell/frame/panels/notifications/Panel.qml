import qs.data as D
import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C
import QtQuick.Effects
import Quickshell.Services.Notifications

Item {
    id: root

    property real progress: notif !== null ? 1 : 0
    readonly property var notif: D.Notifications.notif
    property int min: 125 + D.General.radius
    property int base: 150
    property int max: C.Methods.clamp(min, base + textContainer.implicitHeight + D.General.radius) * progress

    onNotifChanged: {
        if (notif.urgency === NotificationUrgency.Critical)
            urgent.start();

    }
    width: 300 + D.General.radius
    height: mArea.containsMouse ? max : (min * progress)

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
            easing.type: Easing.InOutQuad
            target: path
            property: "fillColor"
            to: D.Theme.error
            duration: D.General.anim.durLong
        }

        ColorAnimation {
            easing.type: Easing.InOutQuad
            target: path
            property: "fillColor"
            to: D.Theme.surface
            duration: D.General.anim.durLong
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

        running: !mArea.containsMouse && root.notif !== null
        onTriggered: D.Notifications.dismiss()
        interval: 3000
    }

    anchors {
        top: parent.top
        right: parent.right
        topMargin: D.General.bar.size
        rightMargin: D.General.bar.gap
    }

    Item {
        id: content

        z: 1
        layer.enabled: true

        anchors {
            horizontalCenterOffset: D.General.radius
            margins: D.General.radius
            fill: parent
        }

        Row {
            spacing: 5

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                topMargin: 5
            }

            C.PlaybackText {
                //wonderful reuse of... this text.
                text: root.notif.appName

                font {
                    bold: true
                }

                anchors {
                    top: parent.top
                }
                //root.notif.appName

            }

            Image {
                width: 10
                height: width
                source: root.notif.appIcon

                anchors {
                    top: parent.top
                    left: parent.left
                }

            }

        }

        Item {
            id: textContainer

            implicitHeight: bodyText.implicitHeight + summaryTxt.implicitHeight

            anchors {
                fill: parent
                margins: 10
            }

            C.PlaybackText {
                id: summaryTxt

                text: root.notif.summary

                anchors {
                    top: parent.top
                    topMargin: 40
                }

            }

            C.PlaybackText {
                id: bodyText

                text: root.notif.body
                opacity: mArea.containsMouse ? 1 : 0
                wrapMode: Text.WrapAnywhere

                anchors {
                    verticalCenter: parent.verticalCenter
                    verticalCenterOffset: 15
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: D.General.anim.dur
                    }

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
                    bottomMargin: 5 + D.General.radius
                }

                Behavior on progress {
                    NumberAnimation {
                        duration: D.General.anim.dur
                    }

                }

            }

        }

        layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: notifShape
        }

    }

    Shape {
        id: notifShape

        layer.enabled: true

        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            property real r: D.General.radius

            strokeWidth: -1
            fillColor: D.Theme.surface
            startX: 0
            startY: 0

            PathArc {
                x: path.r
                y: path.r
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: path.r
                y: root.height - path.r * 2
            }

            PathArc {
                x: path.r * 2
                y: root.height - path.r
                radiusX: path.r
                radiusY: path.r
                direction: PathArc.Counterclockwise
            }

            PathLine {
                x: root.width - path.r
                y: root.height - path.r
            }

            PathArc {
                radiusX: path.r
                radiusY: path.r
                x: root.width - path.r
                y: root.height + path.r
            }

            PathLine {
                x: root.width
                y: root.height + path.r * 2
            }

            PathLine {
                x: root.width
                y: 0
            }

            Behavior on fillColor {
                ColorAnimation {
                    duration: D.General.anim.durLong
                }

            }

        }

    }

    Behavior on height {
        NumberAnimation {
            easing.type: Easing.InOutQuad
            duration: D.General.anim.dur
        }

    }

}
