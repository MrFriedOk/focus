pragma Singleton
import Quickshell
import QtQuick
import qs.data

Singleton {
    property bool active: true

    function toggle() {
        active = !active;
    }

}
