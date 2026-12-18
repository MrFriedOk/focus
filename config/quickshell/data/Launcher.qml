pragma Singleton
import Quickshell
import QtQuick
import qs.data as D

Singleton {
    property bool active: false

    function toggle() {
        active = !active;
    }

}
