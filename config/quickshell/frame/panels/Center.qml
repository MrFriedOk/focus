import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.data as D
import qs.common as C
import "networking"

Shape {
    height: 200
    width: 500
    visible: loader.active && item.visible

    Rectangle {
        color: "transparent"
        anchors.fill: parent
    }

    Loader {
        id: loader

        active: item.visible
        sourceComponent: {
            if (D.Networking.bluetoothPanel)
                return bt;

        }
    }

    Bluetooth {
        id: bt
    }

}
