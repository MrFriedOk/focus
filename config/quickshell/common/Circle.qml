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
    property real quotient: (used / total)
    required property int r
    property color fillColor: (quotient >= 0.8) ? D.Theme.error : D.Theme.surfaceContainerHighest

    height: r * 2
    width: r * 2
    z: -1
    radius: r
    color: D.Theme.surfaceContainerLow

    layer {
        enabled: true
    }

    Shape {
        ShapePath {
            strokeWidth: -1
            fillColor: root.fillColor
            startX: root.r
            startY: root.r

            PathAngleArc {
                moveToStart: false
                centerY: root.r
                centerX: root.r
                radiusX: (root.r) + 1
                radiusY: (root.r) + 1
                startAngle: -90
                sweepAngle: 360 * root.quotient
            }

        }

    }

    Behavior on quotient {
        NumberAnimation {
            duration: D.General.anim.dur
        }

    }

}
