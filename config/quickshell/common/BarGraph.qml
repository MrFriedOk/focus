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
    readonly property real percentage: (used / total)

    C.Text {
        z: 5
        text: root.icon
        color: D.Theme.surfaceOn
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        font {
            weight: 800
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
            color: D.Theme.surfaceOn
            text: String(root.total, root.used)

            anchors {
                fill: parent
            }

        }

        Rectangle {
            anchors {
                fill: parent
            }

            Rectangle {
                color: D.Theme.surfaceContainerLow
                width: parent.width - (parent.width * root.percentage)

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
