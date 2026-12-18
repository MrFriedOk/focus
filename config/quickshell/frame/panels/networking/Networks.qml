import Quickshell
import qs.data as D
import QtQuick
import qs.common as C

Rectangle {
    id: root

    required property var model

    color: D.Theme.surfaceContainer
    radius: D.General.radius

    ListView {
        spacing: 5
        model: root.model

        anchors {
            fill: parent
            margins: 10
        }

        delegate: Item {
            id: delegateRt

            required property var modelData

            height: 30

            anchors {
                left: parent.left
                right: parent.right
                margins: 10
            }

            Row {
                spacing: 10

                C.Text {
                    minimumPixelSize: 100
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    text: (delegateRt.modelData.name).toLowerCase()

                    font {
                        pointSize: 16
                    }

                }

                C.Text {
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    text: (D.Networking.stateToString(delegateRt.modelData.state))
                }

            }

        }

    }

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.durLong
        }

    }

}
