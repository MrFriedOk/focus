import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Services.Mpris
import qs.common as C
import QtQuick.Shapes

Rectangle {
    height: 10

    Shape {
        anchors {
            fill: parent
        }

        ShapePath {
            startX: 0
            startY: Math.sin(startX)
        }

    }

}
