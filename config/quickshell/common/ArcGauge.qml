import QtQuick
import Quickshell
import qs.data as D

Item {
    id: root

    required property int total
    required property int used
    required property string icon

		function arcPoint(radius: int, x: int, y: int, model: int, total: int) : list {
			const center = [x,y]
			const angle = (radius + model * ((Math.PI * 2)/total))
			return [(center[0] + Math.cos(angle)),(center[1] + Math.sin(angle))]
    }

    width: 100
    height: 100

    Rectangle {
        anchors.fill: parent
    }

    Repeater {
        id: repeater

        model: 30

        delegate: Rectangle {
            required property int index

						property list<int> point: root.arcPoint((root.height/2),(root.width/2),index,repeater.model)

            x: point[0]
						y: point[1]

						height: 5
						width: height
        }

    }

}
