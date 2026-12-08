import qs.data as D
import qs.common as C
import Quickshell
import QtQuick
import QtQuick.Shapes

Item {
    visible: D.Networking.bluetoothPanel

    Rectangle {
        anchors.fill: parent
    }

    anchors {
        fill: parent
        margins: 3
    }

}
