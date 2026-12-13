pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking
import "../frame/panels/networking"
Singleton {
	id: root

	readonly property bool wifiHardware: Networking.wifiHardwareEnabled
	readonly property bool wifi: Networking.wifiEnabled && wifiHardware
	readonly property var devices: Networking.devices

	property bool bluetoothPanel: false
	property bool networkPanel: false
	readonly property bool none: !bluetoothPanel && !networkPanel
		

	function toggle(tProperty: var): void {
		const properties = ["bluetoothPanel","networkPanel"].filter(item => item !== tProperty);
		for (const p of properties) {
			root[p] = false;
			//console.log(p,root[p]);
		};
		root[tProperty] = !root[tProperty];
		//console.log(tProperty,root[tProperty]);
	}

	function rfkillToggle(): void {
		Networking.wifiEnabled = !Networking.wifiEnabled
	}

	function check(): void {
		Networking.checkConnectivity();
	}

	function stateToString(state: var): string {
		console.log(Networking.ConnectionState[state])
	}

	//idk
}
