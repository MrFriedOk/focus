import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import QtQuick.Shapes
import Quickshell.Widgets

Shape {
    id: root

    property bool show: false
    property real progress: show ? 1 : 0
    readonly property int gap: D.General.bar.gap

    //visible: (progress > 0) && buffer.running ? true : false
    //scale: progress
    width: 75 * progress
    height: 700

    Connections {
        function onVolChanged() {
            root.show = true;
            buffer.restart();
        }

        target: D.Audio
    }

    Timer {
        id: buffer

        interval: 1250
        running: root.show
        onTriggered: root.show = false
    }

    anchors {
        right: parent.right
        verticalCenter: parent.verticalCenter
        leftMargin: root.gap
    }

    Rectangle {
        color: D.Theme.surfaceContainerHigh
        radius: gauge.radius

        anchors {
            fill: parent
            margins: 20
        }

        ClippingRectangle {
            id: gauge

            scale: root.progress
            color: D.Theme.surfaceContainerLow
            radius: height / 2

            anchors {
                fill: parent
                margins: 1
            }

            Rectangle {
                id: indicator

                height: parent.height * (D.Audio.vol)
                color: D.Theme.surfaceOn

                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    right: parent.right
                }

                Behavior on height {
                    NumberAnimation {
                        duration: D.General.anim.dur + 20
                    }

                }

            }

        }

    }

    ShapePath {
        startX: 0
        startY: 0
        strokeWidth: -1
        fillColor: "white" //D.Theme.surface

        PathLine {
            x: root.width - root.gap
            y: 0
        }

        PathLine {
            x: root.width - root.gap
            y: root.height
        }

        PathLine {
            x: 0
            y: root.height
        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
        }

    }

}
