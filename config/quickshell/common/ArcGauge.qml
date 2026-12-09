import QtQuick
import Quickshell
import qs.data as D

Item {
    id: root

    required property int total
    required property int used
    required property string icon
		
		readonly property int shapes: 30
			
		function arcPoint(radius: real, x: real, y: real, model: real, total: real) : var {
			const center = [x,y];
			const angle = (radius + model * ((Math.PI * 2)/total));

			const arcAngle = Math.atan2((center[1] - y),(center[0] - x));

			const deg = (arcAngle * 180) / Math.PI;

			const point = [(center[0] + Math.cos(angle) * radius),(center[1] + Math.sin(angle) * radius),deg];


			return point;
    }

    width: 100
    height: 100

    Rectangle {
        anchors.fill: parent
    }

    Repeater {
        id: repeater

        model: root.shapes

				delegate: Rectangle {
					z: 3
					color: "black"
            required property int index

						property list<int> point: root.arcPoint((root.width/2),(root.width/2),(root.height/2),index,root.shapes)

						//Component.onCompleted: console.log(point)

            x: point[0]
						y: point[1]

						rotation: point[2]

						height: 5
						width: height
        }

    }

}
