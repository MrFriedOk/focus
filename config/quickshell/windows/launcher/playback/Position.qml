import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Services.Mpris
import qs.common as C
import QtQuick.Shapes

Rectangle {
    height: 10
    color: "transparent"
    Component.onCompleted: console.log(root.points)

    Shape {
        id: root

        readonly property var range: C.Methods.range(1, 51, 1)
        readonly property var points: {
            const points = [];
            for (const x of root.range) {
                points.push(Qt.point(x, Math.sin(x)));
            }
            return points;
        }

        anchors {
            fill: parent
        }

        ShapePath {
            strokeWidth: 3
            strokeColor: D.Theme.surfaceOn
            fillColor: "transparent"

            PathPolyline {
                path: root.points
            }

        }

    }

}
