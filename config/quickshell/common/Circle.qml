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

    height: size
    width: size

    Rectangle {
        id: empty

        radius: root.size
        color: D.Theme.surfaceContainerLow

        anchors {
            fill: parent
        }

    }

    ShapePath {
        PathAngleArc {
            centerY: root.width / 2
            centerX: root.width / 2
        }

    }

}
