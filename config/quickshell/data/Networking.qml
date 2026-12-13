pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking
import "../frame/panels/networking"
Singleton {
	id: root

	property bool wifi: Networking.wifiEnabled

	property bool bluetoothPanel: false
	property bool networkPanel: false
		readonly property bool none: !bluetoothPanel && !networkPanel
		

	function toggle(tProperty: var): void {
		const properties = ["bluetoothPanel","networkPanel"].filter(item => item !== tProperty);
		for (const p of properties) {
			root[p] = false
			console.log(p,root[p])
		}
		root[tProperty] = !root[tProperty]
		console.log(tProperty,root[tProperty])
	}

	function rfkillToggle(): void {
		root.wifi = !root.wifi
	}

	//idk
}
