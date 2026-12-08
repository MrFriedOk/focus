pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking

Singleton {
	id: root
 enum Screen {
        Bluetooth,
				Other,
				None
    }
		property bool bluetoothPanel: false
		property Screen screen: None

	function toggle(tProperty: var): void {
		const properties = [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}

	function switchScreen(screenIn: Screen): void {
		root.screen = screenIn
	}
}
