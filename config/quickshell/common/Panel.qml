import QtQuick
import QtQuick.Shapes
import Quickshell
import qs.data as D
import "."

Item {
    id: root

    property real length: 100
    property real thick: 30
    property bool side: false
    readonly property real radius: D.General.radius
    readonly property real gap: D.General.bar.gap

    implicitWidth: side ? thick : length
    implicitHeight: side ? length : thick

    anchors {
        verticalCenter: side ? parent.verticalCenter : false
        //verticalCenterOffset: root.gap
        //horizontalCenterOffset: root.gap
        horizontalCenter: side ? false : parent.horizontalCenter
    }

    Rectangle {
        anchors.fill: parent
    }

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            id: path

            readonly property real r: Methods.clamp(0, root.radius / 4) //root.radius //Math.max(0, Math.min(root.radius, (root.thick - root.gap) / 2, root.length / 2))

            startX: 0 //-path.r //-path.r //0 + root.radius
            startY: 0 //root.gap + path.r
            strokeWidth: -1
            fillColor: D.Theme.surface

            PathArc {
                y: 0
                x: 0
                radiusY: root.thick - path.r
                radiusX: path.r
                direction: PathArc.Counterclockwise
            }

            PathArc {
                radiusX: path.r
                radiusY: path.r
                y: (root.thick - path.r)
                x: path.r
            }

            PathLine {
                y: root.thick - root.gap
                x: root.length + path.r
            }

            PathArc {
                radiusX: path.r
                radiusY: root.thick
                y: 0
                x: root.length //+ path.r
            }

        }

    }

}
