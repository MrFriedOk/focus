import QtQuick
import Quickshell
import qs.data as D
import QtQuick.Shapes
import "./playback"
import "./lyrics"
import QtQuick.Layouts

PanelWindow {
    //Timer {
    //    id: buffer
    //    interval: 250
    //    onTriggered: {
    //        if (root.visible)
    //            root.visible = false;
    //    }
    //}

    id: root

    property bool show: false

    focusable: true
    visible: false
    //container.progress != 0
    color: "transparent"
    width: 800
    height: 500
    exclusionMode: ExclusionMode.Ignore

    SequentialAnimation {
        id: enterAnim

        ScriptAction {
            script: root.visible = true
        }

        ScriptAction {
            script: root.show = true
        }

    }

    SequentialAnimation {
        id: exitAnim

        readonly property bool match: container.progress === 0

        onMatchChanged: {
            if (match)
                root.visible = false;

        }

        ScriptAction {
            script: root.show = false
        }

    }

    Connections {
        //buffer.restart();
        // if (!root.visible)
        //     root.visible = true;
        //        //     root.show = !root.show;

        function onActiveChanged() {
            if (root.visible)
                exitAnim.start();
            else
                enterAnim.start();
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
        //		State {
        //				name: "dismiss"
        //			when:
        //		}
        //	]
        //visible: progress >= 1 ? true : false
        //visible: false
        //	states: [

        id: container

        property real progress: root.show ? 1 : 0 //0 //D.Launcher.active ? 1 : 0

        height: parent.height * progress

        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

        Row {
            //Column {
            //    anchors {
            //        top: parent.top
            //        bottom: parent.bottom
            //    }
            //}

            id: row

            spacing: 5

            Prompt {
                width: parent.width * 0.5

                anchors {
                    top: parent.top
                    bottom: parent.bottom
                }

            }

            anchors {
                fill: parent
                topMargin: D.General.radius
                leftMargin: D.General.radius
                rightMargin: D.General.radius * 2
                bottomMargin: D.General.bar.gap
            }

            ColumnLayout {
                width: parent.width * 0.5
                spacing: 10

                anchors {
                    top: parent.top
                    bottom: parent.bottom
                }

                Playback {
                }

                Lyrics {
                    Layout.fillHeight: true

                    anchors {
                        left: parent.left
                        right: parent.right
                    }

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
