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

    ClippingRectangle {
        radius: D.General.radius
        color: D.Theme.surfaceContainerLow

        anchors {
            fill: parent
        }

        Rectangle {
            width: parent.width * root.percentage

            anchors {
                top: parent.top
                left: parent.left
                bottom: parent.bottom
            }

            gradient: Gradient {
                GradientStop {
                    position: 0
                    color: D.Theme.surfaceOn
                }

                GradientStop {
                    position: 0
                    color: D.Theme.tertiaryOn
                }

            }

        }

    }

}
