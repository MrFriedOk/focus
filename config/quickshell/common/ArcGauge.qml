import QtQuick
import Quickshell
import qs.data as D
import qs.common as C
Item {
    id: root

    required property real total
    required property real used
		required property string icon
		property bool hovered: false

		//required property Component delegate
		
		readonly property int shapes: 50

		readonly property real quotient: used/total
			
		function arcPoint(radius: real, x: real, y: real, model: real, total: real) : var {
			const center = [x,y];
			const angle = (radius + model * ((Math.PI * 2)/total)+(105 * Math.PI/180));

			const xNew = (center[0] + Math.cos(angle) * radius);
			const yNew = (center[1] + Math.sin(angle) * radius);

			const arcAngle = Math.atan2((center[1] - yNew),(center[0] - xNew));

			const deg = (arcAngle * 180) / Math.PI;

			const point = [xNew,yNew,deg];


			return point;
    }

    width: 100
		height: 100

		
		Repeater {
			//ticks
        id: repeater

        model: root.shapes

				delegate: Rectangle {
					radius:  D.General.radius
					z: 3
					color:(index/root.shapes) > (root.quotient) ? D.Theme.surfaceContainerLow :
					D.Theme.surfaceOn
	
					Behavior on color {
						ColorAnimation{
							duration: D.General.anim.dur
						}
					}

            required property int index

						property list<int> point: root.arcPoint((root.width/2),(root.width/2),(root.height/2),index,root.shapes)

            x: point[0]
						y: point[1]

						rotation: point[2]

						height: 1
						width: 8
        }

			}

			Column {
				anchors {
					fill: parent
					margins: 15
				}
				Text{
					anchors{
						horizontalCenterOffset: 5
						horizontalCenter: parent.horizontalCenter
					}
					color: root.hovered ? D.Theme.surfaceContainerHighest : D.Theme.surfaceOn
					Behavior on color {
						ColorAnimation {
							duration: D.General.anim.dur
						}
					}
					text: (root.quotient * 100).toFixed(2)

					font{
						family: D.General.font.family
					}
					

					
				}
				Text{
color: root.hovered ? D.Theme.surfaceContainerHighest : D.Theme.surfaceOn
					Behavior on color {
						ColorAnimation {
							duration: D.General.anim.dur
						}
					}
anchors{
						horizontalCenterOffset: 5
						horizontalCenter: parent.horizontalCenter
					}
	text: root.icon
font{
						family: D.General.font.family
					}
					color: D.Theme.surfaceOn
					}
			}

}
