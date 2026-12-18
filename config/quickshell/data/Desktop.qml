pragma Singleton
import Quickshell
import QtQuick

Singleton {
    //readonly property var entries: Quickshell.DesktopEntries
		property var entries: []

function exec(id: var): void {
				//Quickshell.execDetached({
				//command: id
				//	workingDirectory: 
				//})
				const entry = DesktopEntries.byId(id);
				entry.execute();
				//console.log(id);
			}
}
