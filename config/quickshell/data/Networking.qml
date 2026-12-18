pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Networking
import Quickshell.Bluetooth
import "../frame/panels/networking"
Singleton {
	id: root

	readonly property bool expand: (device || networks) && (networkPanel) && !(bluetoothPanel)

	readonly property bool wifiHardware: Networking.wifiHardwareEnabled
	readonly property bool wifi: Networking.wifiEnabled && wifiHardware
	readonly property var devices: Networking.devices
	property var device: null
	readonly property var networks: device ? device.networks : null

	readonly property BluetoothAdapter btAdapter: Bluetooth.defaultAdapter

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

	function stateToString(state: ConnectionState): string {
		return Qt.enumValueToString(ConnectionState,state)
		//console.log(ConnectionState[state])
	}

	function toggleBt(): void {
		root.btAdapter.enabled = !root.btAdapter.enabled
	}

	function switchDev(device: NetworkDevice): void {
		if (device === root.device) {
			root.device = null
			return
		}
		root.device = device
		//console.log(device)
	}

	function connectBtDev(device: BluetoothDevice): void {
		if (device.state === BluetoothDeviceState.Disconnected) {
			device.connect()
		}
	}
	//idk
}
