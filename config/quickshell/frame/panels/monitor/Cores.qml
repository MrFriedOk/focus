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
        reuseItems: true
        model: root.cores
        cellWidth: root.width / 7
        cellHeight: 20
        clip: true

        anchors {
            fill: parent
            //margins: 5
            topMargin: 10
            bottomMargin: 10
            leftMargin: 20
            rightMargin: 20
        }

        delegate: Item {
            id: delegateRt

            required property var modelData
            required property int index

            Rectangle {
                anchors.fill: parent
            }

            Row {
                spacing: 3

                anchors {
                    fill: parent
                }

                C.Text {
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    text: "c%1".arg(delegateRt.index)
                    animate: false
                }

                Item {
                    anchors {
                        right: parent.right
                    }

                    C.Text {
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        text: "%1".arg(delegateRt.modelData.toFixed(0))

                        anchors {
                            fill: parent
                        }

                    }

                    C.Text {
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        text: "%"

                        anchors {
                            fill: parent
                        }

                    }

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
