pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking
import "../frame/panels/networking"
Singleton {
	id: root
 enum Screen {
        Bluetooth,
				Other,
				None
    }
		property bool bluetoothPanel: false
		property var screen: switch(screenEnum) {
			case 0: bt
		} 
		property int screenEnum: Screen.None

	function toggle(tProperty: var): void {
		const properties = [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}

	function switchScreen(screenIn: int): void {
		root.screenEnum = screenIn
		console.log(root.screen)
		console.log(root.screenEnum)
	}

	Component {

		id: bt
	Bluetooth{
	}
}

}
