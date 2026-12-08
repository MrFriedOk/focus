import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.data as D
import qs.common as C
import "networking"
Shape {
    height: 200
		width: 500

		visible: loader.active 

    Rectangle {
        anchors.fill: parent
			}

		Loader {
			id: loader
			sourceComponent: {
				if (D.Networking.bluetoothPanel) {
					Bluetooth {}
				}
			}
		}

}
