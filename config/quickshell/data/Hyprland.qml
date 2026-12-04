pragma Singleton
import Quickshell
import Quickshell.Hyprland
import QtQuick

Singleton {
	readonly property var workspaces: Hyprland.workspaces
	readonly property var monitors: Hyprland.monitors
	readonly property var monitor: Hyprland.focusedMonitor
	//readonly property var workspace: monitor.activeWorkspace
	property var workspace: Hyprland.focusedWorkspace

	function moveWorkspace(wkspc: HyprlandWorkspace): void {
		console.log(wkspc)
		wkspc.activate()	
	}
}
