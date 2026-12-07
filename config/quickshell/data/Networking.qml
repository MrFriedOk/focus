pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking

Singleton {
	id: root
	property bool bluetoothPanel: false

	function toggle(tProperty: var): void {
		const list<string> properties: [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}
}
