pragma Singleton
import Quickshell
import QtQuick
import qs.data as D

Singleton {
    property bool active: false

    function toggle() {
        active = !active;
			}

			function exec(id: var): void {
				//Quickshell.execDetached({
				//command: id
				//	workingDirectory: 
				//})
				const entry = DesktopEntries.byId(id);
				entry.execute();
				console.log(id);
			}

}
