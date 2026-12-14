import Quickshell
import QtQuick
import qs.data as D
import Quickshell.Services.Mpris
import qs.common as C
import QtQuick.Shapes

Rectangle {
    height: 10
    color: "transparent"

    Shape {
        anchors {
            fill: parent
        }

        PathPolyline {
            path: {
                for (let i = 0; i < 50; i++) {
                    return Qt.point(i, Math.sin(i));
                }
            }
        }

    }

}
