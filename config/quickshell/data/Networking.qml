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
			case Bluetooth: bt
		} 
		property Screen screenEnum: None

	function toggle(tProperty: var): void {
		const properties = [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}

	function switchScreen(screenIn: Screen): void {
		root.screenEnum = screenIn
		console.log(root.screen)
	}
	
	Bluetooth{
		id: bt
	}

}
