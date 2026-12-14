import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Services.Mpris
import qs.common as C
import QtQuick.Shapes

    Shape {
			id: root
			height: 50

			property real gap: 5

			DragHandler {

			}

			Rectangle {
				radius: width
				color: D.Theme.tertiary
				x: root.width * (D.Audio.pos / D.Audio.length) + 1
				y: -(height/2 )
				height: 18
				width: 2
			}

			Rectangle {
				id: indicator
				height: 2
				color: D.Theme.surfaceContainerHighest
				y: -(height/2)
				width: (root.width - (root.width * (D.Audio.pos / D.Audio.length))) - root.gap
				anchors{
					right: parent.right
					//horizontalCenter: parent.horizontalCenter
				}
			}

				required property real amplitude
				required property real period
				required property real hShift
        readonly property list<int> range: C.Methods.range(1, root.width - (indicator.width) - root.gap, 1)
        readonly property var points: {
            const points = [];
            for (const x of root.range) {
                points.push(Qt.point(x, root.amplitude * Math.sin(root.period * x - root.hShift)));
            }
            return points;
        }

        anchors {
					bottom: parent.bottom
					left: parent.left
					right: parent.right

        }

				ShapePath {
					capStyle: ShapePath.RoundCap
            strokeWidth: 3
            strokeColor: D.Theme.tertiary //D.Theme.surfaceContainerHighest
            fillColor: "transparent"

            PathPolyline {
                path: root.points
            }

        }

    }

