import qs.data as D
import Quickshell.Services.Mpris
import Quickshell
import QtQuick
import qs.common as C

Row {
    id: root

    readonly property real w: (width / 4) - 2.5
    readonly property var model: [{
        "text": "prev",
        "action": () => {
            return D.Audio.previous();
        }
    }, {
        "text": D.Audio.player.isPlaying ? "pause" : "play",
        "action": () => {
            return D.Audio.togglePlaying();
        }
    }, {
        "text": D.Audio.loopString,
        "action": () => {
            return D.Audio.cycleLoop();
        }
    }, {
        "text": "next",
        "action": () => {
            return D.Audio.next();
        }
    }]

    spacing: 3

    Repeater {
        model: root.model

        delegate: Rectangle {
            id: delegateRt

            required property var modelData

            z: 5
            radius: height
            height: 13
            color: controlArea.containsMouse ? D.Theme.surfaceContainer : D.Theme.surfaceContainerHigh
            width: root.w

            MouseArea {
                id: controlArea

                hoverEnabled: true
                onClicked: delegateRt.modelData.action()

                anchors {
                    fill: parent
                }

            }

            C.Text {
                text: delegateRt.modelData.text
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                font {
                    pointSize: 6
                }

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

    }

}
