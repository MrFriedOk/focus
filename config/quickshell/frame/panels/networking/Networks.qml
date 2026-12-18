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
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    text: delegateRt.modelData.name

                    font {
                        pointSize: 16
                    }

                }

            }

        }

    }

}
