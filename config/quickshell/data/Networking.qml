pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking

Singleton {
	id: root
 enum Screen {
        Bluetooth,
        Other
    }
	property bool bluetoothPanel: false

	function toggle(tProperty: var): void {
		const properties = [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}

	function switchScreen(screen: Screen): void {

	}
}
