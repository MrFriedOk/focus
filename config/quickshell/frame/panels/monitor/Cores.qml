import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Rectangle {
    id: root

    property bool show: false
    property real progress: show ? 1 : 0
    required property var cores

    Component.onCompleted: show = true
    opacity: progress //verbose.progress //parent.progress
    height: 100 * progress
    radius: D.General.radius
    color: D.Theme.surfaceContainer

    GridView {
        model: root.cores
        cellWidth: root.width / 7
        cellHeight: 20
        clip: true

        anchors {
            fill: parent
            margins: 5
        }

        delegate: Item {
            id: delegateRt

            required property var modelData
            required property int index

            Row {
                spacing: 3

                anchors {
                    fill: parent
                    leftMargin: 10
                    rightMargin: leftMargin
                }

                C.Text {
                    text: "c%1".arg(delegateRt.index)
                }

            }

        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
            easing.type: Easing.InOutQuad
        }

    }

}
