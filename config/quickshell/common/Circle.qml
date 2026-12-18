import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import QtQuick.Shapes
import Quickshell.Widgets

ClippingRectangle {
    id: root

    required property real total
    required property real used
    readonly property real quotient: (used / total)
    required property int size
    property color fillColor: D.Theme.primary

    height: size
    width: size
    z: -1
    radius: size
    color: D.Theme.surfaceContainerLow

    layer {
        enabled: true
    }

    Shape {
        height: root.size
        width: root.size

        anchors {
            fill: parent
        }

        ShapePath {
            strokeWidth: -1
            fillColor: root.fillColor
            startX: root.size / 2
            startY: root.size / 2

            PathAngleArc {
                centerY: root.size / 2
                centerX: root.size / 2
                radiusX: (root.size / 2) + 1
                radiusY: (root.size / 2) + 1
                startAngle: -90
                sweepAngle: 360 * root.quotient
            }

        }

    }

}
