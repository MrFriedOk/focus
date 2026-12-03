import QtQuick.Shapes
import QtQuick
import Quickshell
import qs.data as D
import qs.common as C

Item {
    id: root

		property alias text: text.text
		property list<real> hist: []
		property bool delta: true

    width: 100

    anchors {
        top: parent.top
        bottom: parent.bottom
        bottomMargin: 3
        topMargin: 3
    }

    C.SequentialText {
        id: text

        text: "placeholder"
        color: D.Theme.surfaceOn
        verticalAlignment: Text.AlignVCenter

        anchors {
            fill: parent
        }

    }

    Shape {
        id: graph

				anchors {
					fill: parent
					//bottomMargin: 2
        }

				ShapePath {
					id: pathG
            strokeColor: D.Theme.surfaceOn
						strokeWidth: 1
						fillColor: D.Theme.surfaceOn

						PathPolyline {

								readonly property real pad: pathG.strokeWidth
							path: {
								if (root.delta)
								root.hist.map((v, i) => {return Qt.point(i * (root.width / 59), pad +(root.height - 2 * pad)  * (1 - v))})
								else 
								root.hist.map((v, i) => {return Qt.point(i * (root.width / 59), pad + (root.height - 2 * pad) * (1 - v))})
							}
            }

        }

    }

    Shape {
        //x axis
        id: shapeX

        anchors {
            fill: parent
        }

        ShapePath {
            id: pathX

            startX: 0
            startY: shapeX.height
            strokeColor: D.Theme.surfaceOn
            strokeWidth: 1

            PathLine {
                x: shapeX.width
                y: pathX.startY
            }

        }

    }

    Shape {
        //y axis
        id: shapeY

        anchors {
            fill: parent
        }

        ShapePath {
            id: pathY

            startX: 0
            startY: shapeY.height
            strokeColor: D.Theme.surfaceOn
            strokeWidth: 1

            PathLine {
                x: pathY.startX
                y: 0
            }

        }

    }

}
