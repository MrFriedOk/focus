pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
	id: root
    property var notifs: []
		property var notif: null

		function dismiss(): void {
			root.notif.dismiss()
		}
}
