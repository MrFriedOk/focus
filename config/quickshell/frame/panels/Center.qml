import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.data as D
import qs.common as C
import "networking"

Shape {
    id: root

    //visible: loader.active && item.visible
    property var screen: switch (D.Networking.screenEnum) {
    case 0:
        bt;
    }

    height: 200
    width: 500

    Rectangle {
        color: "transparent"
        anchors.fill: parent
    }

    Loader {
        id: loader

        active: item.visible
        sourceComponent: root.screen
    }

    Component {
        id: bt

        Bluetooth {
        }

    }

}
