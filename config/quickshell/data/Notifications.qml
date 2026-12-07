pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    property var notifs: null
    property var notif: notifs[0]
}
