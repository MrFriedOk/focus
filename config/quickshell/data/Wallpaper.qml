pragma Singleton
import Quickshell
import QtQuick

Singleton {
    property bool active: false
    property string curWallpaper: ""

    function toggle() {
        active = !active;
    }

}
