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
    readonly property int percentage: (used / total).toFixed(2) * 100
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
        Component.onCompleted: console.log(root.percentage)

        anchors {
            fill: parent
        }

        ShapePath {
            strokeWidth: -1
            fillColor: root.fillColor

            PathAngleArc {
                centerY: root.size / 2
                centerX: root.size / 2
                radiusX: (root.size / 2) + 1
                radiusY: (root.size / 2) + 1
                startAngle: 0
                sweepAngle: 360 * 0.2 //root.percentage
            }

        }

    }

}
