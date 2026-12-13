import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    Rectangle {
        width: hover.hovered ? 300 : 100

        anchors {
            fill: parent
            margins: 1
        }

    }

    HoverHandler {
        id: hover
    }

}
