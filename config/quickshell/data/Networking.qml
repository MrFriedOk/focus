pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking
import "../frame/panels/networking"
Singleton {
	id: root

	property bool bluetoothPanel: false
		readonly property bool none: !bluetoothPanel
		

	function toggle(tProperty: var): void {
		const properties = ["bluetoothPanel"].filter(item => item !== tProperty);
		for (const p of properties) {
			root[p] = !root[p]
			console.log(root[p])
		}
		root[tProperty] = !root[tProperty]
		console.log(root[tProperty])
	}

	//idk
}
