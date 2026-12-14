import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Services.Mpris
import qs.common as C
import QtQuick.Shapes

    Shape {
			id: root
			height: 50

				readonly property real amplitude: 5
				readonly property real period: .3
        readonly property list<int> range: C.Methods.range(1, 51, 1)
        readonly property var points: {
            const points = [];
            for (const x of root.range) {
                points.push(Qt.point(x, root.amplitude * Math.sin(root.period * x)));
            }
            return points;
        }

        anchors {
					bottom: parent.bottom
					left: parent.left
					right: parent.right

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

