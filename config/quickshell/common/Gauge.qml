import QtQuick
import Quickshell
import qs.data as D
import "."
import Quickshell.Widgets
import qs.common as C

ClippingRectangle {
    id: root

    property real progress: 0
    property alias text: text.text

    color: D.Theme.surfaceContainerLow
    clip: true
    radius: height * 2 //Math.max(height * 2, Math.min(width, height))

    C.Text {
        id: text

        z: 1
        color: D.Theme.surfaceContainerHighest //D.Theme.surfaceVar
        text: ""
        animate: false
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        font {
            pointSize: 10
        }

        anchors {
            fill: parent
        }

        Behavior on color {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

    Rectangle {
        //fill gradient
        //radius: parent.radius
        width: parent.width * root.progress
        color: D.Theme.surfaceOn

        anchors {
            top: parent.top
            bottom: parent.bottom
        }

    }

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.durLong
        }

    }

    Behavior on progress {
        NumberAnimation {
            //easing.type: Easing.InOutQuad
            duration: D.General.anim.dur + 20
        }

    }

}
