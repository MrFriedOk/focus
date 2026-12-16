import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Widgets

Item {
    id: root

    required property var used
    required property var total
    required property var icon
    readonly property real quotient: (used / total)
    readonly property int percentage: quotient.toFixed(2) * 100

    C.Text {
        z: 5
        text: root.icon
        color: D.Theme.surfaceOn
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        font {
            weight: 700
        }

        anchors {
            fill: parent
        }

    }

    ClippingRectangle {
        radius: D.General.radius
        color: D.Theme.surfaceContainerLow

        anchors {
            fill: parent
        }

        C.Text {
            z: 2
            color: D.Theme.surfaceOn
            text: "%1 of %2".arg(Qt.locale().formattedDataSize(root.used)).arg(Qt.locale().formattedDataSize(root.total))
            verticalAlignment: Text.AlignVCenter

            font {
                weight: 900
            }

            anchors {
                margins: D.General.radius
                fill: parent
            }

        }

        C.Text {
            z: 2
            color: D.Theme.surfaceOn
            text: "%1%".arg(root.percentage)
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignRight

            font {
                weight: 900
            }

            anchors {
                margins: D.General.radius
                fill: parent
            }

        }

        Rectangle {
            anchors {
                fill: parent
            }

            Rectangle {
                color: D.Theme.surfaceContainerLow
                width: parent.width - (parent.width * root.quotient)

                anchors {
                    top: parent.top
                    right: parent.right
                    bottom: parent.bottom
                }

            }

            gradient: Gradient {
                orientation: Gradient.Horizontal

                GradientStop {
                    position: 0
                    color: D.Theme.primary
                }

                GradientStop {
                    position: 1
                    color: D.Theme.error
                }

            }

        }

    }

}
