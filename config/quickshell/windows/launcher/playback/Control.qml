import qs.data as D
import Quickshell.Services.Mpris
import Quickshell
import QtQuick
import qs.common as C

Row {
    id: root

    readonly property real w: (width / 4) - 3
    readonly property var model: [{
        "text": D.Audio.player.isPlaying ? "pause" : "play",
        "action": () => {
            console.log("hi");
        }
    }]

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
                onClicked: delegateRt.modelData.action()

                anchors {
                    fill: parent
                }

            }

            C.Text {
                text: delegateRt.modelData.text
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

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
