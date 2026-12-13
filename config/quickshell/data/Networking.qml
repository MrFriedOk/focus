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
		const properties = [bluetoothPanel];
		for (const p of properties) {
			root[p] = !root[p]
		}
		root[tProperty] = !root[tProperty]
	}

	function switchScreen(screenIn: int): void {
		root[screenIn] = true
		console.log(root[screenIn])
	}

	//idk
	function nullify(): void {
		root.screenEnum = Screen.None
	}

}
