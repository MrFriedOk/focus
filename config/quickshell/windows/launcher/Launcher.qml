import QtQuick
import Quickshell
import qs.data as D
import QtQuick.Shapes
import "./playback"

PanelWindow {
    focusable: true
    visible: container.progress != 0
    color: "transparent"
    width: 800
    height: 500
    exclusionMode: ExclusionMode.Ignore

    anchors {
        bottom: true
    }

    margins {
        bottom: D.General.bar.gap
    }

    Item {
        //visible: false
        //visible: progress >= 1 ? true : false

        id: container

        property real progress: D.Launcher.active ? 1 : 0

        height: parent.height * progress

        anchors {
            bottom: parent.bottom
            bottomMargin: D.General.bar.gap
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
                margins: D.General.radius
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

        Behavior on progress {
            NumberAnimation {
                duration: D.General.anim.durShort
                easing.type: Easing.InOutQuad
            }

        }

    }

}
