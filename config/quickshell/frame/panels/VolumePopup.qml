import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import QtQuick.Shapes

Shape {
    width: 50
    height: 100

    anchors {
        left: parent.left
        verticalCenter: parent.verticalCenter
    }

    ShapePath {
        startX: 0
        startY: 0
        strokeWidth: -1
        fillColor: "white" //D.Theme.surface

        PathLine {
            x: 50
            y: 0
        }

        PathLine {
            x: 50
            y: 100
        }

        PathLine {
            x: 0
            y: 100
        }

    }

}
