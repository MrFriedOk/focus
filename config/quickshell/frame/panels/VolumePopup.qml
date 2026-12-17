import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import QtQuick.Shapes
import Quickshell.Widgets
import QtQuick.Effects

Shape {
    id: root

    property bool show: false
    property real progress: show ? 1 : 0
    readonly property int gap: D.General.bar.gap

    //visible: (progress > 0) && buffer.running ? true : false
    //scale: progress
    width: 75 * progress
    height: 700 + path.r

    layer {
        enabled: true

        effect: MultiEffect {
        }

    }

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
        rightMargin: root.gap
        right: parent.right
        verticalCenter: parent.verticalCenter
    }

    Rectangle {
        color: D.Theme.surfaceContainerHigh
        radius: gauge.radius
        scale: root.progress

        anchors {
            fill: parent
            horizontalCenterOffset: path.r
            margins: 20
            topMargin: path.r * 2.25
            bottomMargin: path.r * 2.25
        }

        ClippingRectangle {
            id: gauge

            color: D.Theme.surfaceContainerLow
            radius: height / 2

            anchors {
                fill: parent
                margins: 1
            }

            Rectangle {
                id: indicator

                height: parent.height * (D.Audio.vol)
                color: D.Theme.tertiary

                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    right: parent.right
                }

                Behavior on height {
                    NumberAnimation {
                        //easing.type: Easing.InOutQuad
                        duration: D.General.anim.dur + 20
                    }

                }

            }

        }

    }

    ShapePath {
        id: path

        readonly property real r: D.General.radius

        startX: root.width
        startY: 0
        strokeWidth: -1
        fillColor: D.Theme.surface

        PathArc {
            radiusX: path.r
            radiusY: path.r
            x: root.width - path.r
            y: path.r
            direction: PathArc.Clockwise
        }

        PathLine {
            x: path.r
            y: path.r
        }

        PathArc {
            direction: PathArc.Counterclockwise
            radiusX: path.r
            radiusY: path.r
            x: 0
            y: path.r * 2
        }

        PathLine {
            x: 0
            y: root.height - path.r * 2
        }

        PathArc {
            x: path.r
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
            x: root.width
            y: root.height
            radiusX: path.r
            radiusY: path.r
        }

    }

    Behavior on progress {
        NumberAnimation {
            easing.type: Easing.InOutQuad
            duration: D.General.anim.dur
        }

    }

}
