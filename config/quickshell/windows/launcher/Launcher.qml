import QtQuick
import Quickshell
import qs.data as D
import QtQuick.Shapes
import "./playback"

PanelWindow {
    id: root

    property bool show: false

    focusable: true
    visible: false //container.progress != 0
    color: "transparent"
    width: 800
    height: 500
    exclusionMode: ExclusionMode.Ignore

    Timer {
        id: buffer

        interval: 250
        onTriggered: {
            if (root.visible)
                root.visible = false;

        }
    }

    Connections {
        function onActiveChanged() {
            buffer.restart();
            if (!root.visible)
                root.visible = true;
            else
                root.show = !root.show;
        }

        target: D.Launcher
    }

    anchors {
        bottom: true
    }

    margins {
        bottom: D.General.bar.gap
    }

    Shape {
        //visible: progress >= 1 ? true : false
        //visible: false

        id: container

        property real progress: root.show ? 1 : 0 //0 //D.Launcher.active ? 1 : 0

        height: parent.height * progress

        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

        Row {
            id: row

            spacing: 5

            Prompt {
                anchors {
                    top: parent.top
                    bottom: parent.bottom
                }

            }

            anchors {
                fill: parent
                topMargin: D.General.radius
                leftMargin: D.General.radius
                rightMargin: D.General.radius
                bottomMargin: D.General.bar.gap
            }

            Column {
                width: 300

                anchors {
                    top: parent.top
                    bottom: parent.bottom
                }

                Playback {
                }

            }

            Column {
                anchors {
                    top: parent.top
                    bottom: parent.bottom
                }

            }

        }

        ShapePath {
            id: path

            readonly property int r: D.General.radius

            fillColor: D.Theme.surface
            strokeWidth: -1
            startY: container.height
            startX: 0

            PathArc {
                x: path.r
                y: container.height - path.r
                radiusX: path.r
                radiusY: path.r
                direction: PathArc.Counterclockwise
            }

            PathLine {
                x: path.r
                y: path.r
            }

            PathArc {
                x: path.r * 2
                y: 0
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: container.width - path.r * 2
                y: 0
            }

            PathArc {
                x: container.width - path.r
                y: path.r
                radiusX: path.r
                radiusY: path.r
            }

            PathLine {
                x: container.width - path.r
                y: container.height - path.r
            }

            PathArc {
                x: container.width
                y: container.height
                radiusX: path.r
                radiusY: path.r
                direction: PathArc.Counterclockwise
            }

        }

        Behavior on progress {
            NumberAnimation {
                duration: D.General.anim.durShort
                easing.type: Easing.InOutQuad
            }

        }

    }

}
