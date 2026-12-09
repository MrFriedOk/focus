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
			//console.log(radius,x,y,model,total)
			const center = [x,y];
			//console.log(center)
			const angle = (radius + model * ((Math.PI * 2)/total));
			const point = [(center[0] + Math.cos(angle) * radius),(center[1] + Math.sin(angle) * radius)];
			console.log(point)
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

						Component.onCompleted: console.log(point)

            x: point[0]
						y: point[1]

						height: 5
						width: height
        }

    }

}
