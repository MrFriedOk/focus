import qs.data as D
import Quickshell.Services.Mpris
import Quickshell
import QtQuick
import qs.common as C

Row {
    id: root

    readonly property real w: (width / 4) - 2.5
    readonly property var model: [{
        "text": "next"
    }, {
        "text": D.Audio.player.isPlaying ? "pause" : "play",
        "action": "toggle"
    }, {
        "text": D.Audio.loopString,
        "action": "loop"
    }, {
        "text": "prev"
    }]

    spacing: 3

    Repeater {
        model: root.model

        delegate: Rectangle {
            id: delegateRt

            required property var modelData

            radius: height
            height: 13
            color: controlArea.containsMouse ? D.Theme.surfaceContainer : D.Theme.surfaceContainerHigh
            width: root.w

            MouseArea {
                id: controlArea

                hoverEnabled: true
                onClicked: {
                    switch (delegateRt.modelData.action) {
                    case "loop":
                        D.Audio.cycleLoop();
                        break;
                    case "toggle":
                        D.Audio.togglePlaying();
                        break;
                    }
                }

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
