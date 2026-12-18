import qs.data as D
import Quickshell
import QtQuick
import qs.common as C
import QtQuick.Shapes

Shape {
    id: root

    property alias empty: empty
    required property real total
    required property real used
    readonly property int percentage: (used / total).toFixed(2) * 100
    required property int size
    property color fillColor: D.Theme.primary

    height: size
    width: size
    Component.onCompleted: console.log(percentage)

    Rectangle {
        id: empty

        z: -1
        radius: root.size
        color: D.Theme.surfaceContainerLow

        anchors {
            fill: parent
        }

    }

    ShapePath {
        strokeWidth: -1
        fillColor: root.fillColor

        PathAngleArc {
            centerY: root.size / 2
            centerX: root.size / 2
            radiusX: root.size / 2
            radiusY: root.size / 2
            startAngle: 0
            sweepAngle: 360 * root.percentage
        }

    }

}
