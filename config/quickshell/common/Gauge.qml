import QtQuick
import Quickshell
import qs.data as D
import "."
import Quickshell.Widgets

ClippingRectangle {
    id: root

    property real progress: 0
    property alias text: text.text

    color: D.Theme.surfaceContainer
    clip: true
    radius: height * 2 //Math.max(height * 2, Math.min(width, height))

    SequentialText {
        id: text

        z: 1
        color: D.Theme.surfaceVar
        text: ""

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
        //empty status

        //clip: true
        radius: parent.radius
        color: D.Theme.surfaceContainer

        anchors {
            fill: parent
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

    }

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.durLong
        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur + 20
        }

    }

}
