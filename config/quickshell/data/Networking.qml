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
		readonly property bool none: screenEnum === Screen.None

		property bool bluetoothPanel: screenEnum === Screen.Bluetooth
		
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
	}

	//idk
	function nullify(): void {
		root.screenEnum = Screen.None
	}

}
