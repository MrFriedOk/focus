import Quickshell
import QtQuick
import Quickshell.Services.Notifications
import qs.data as D

Scope {
    NotificationServer {
        id: server

        actionsSupported: true
        imageSupported: true
        bodyMarkupSupported: false
        onNotification: (notification) => {
            notification.tracked = true;
            D.Notifications.notifs.push(notification);
            D.Notifications.notif = "";
            D.Notifications.notif = notification;
        }
    }

}
