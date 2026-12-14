import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    width: hover.hovered ? 150 : 75

    Rectangle {
        radius: D.General.radius
        color: D.Theme.surfaceContainer

        anchors {
            fill: parent
            margins: 1
        }

        C.Text {
            text: "%1 : %2".arg(String(D.Time.hrs).padStart(2, "0"), String(D.Time.mins).padStart(2, "0"))
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: hover.hovered ? Text.AlignRight : Text.AlignHCenter

            anchors {
                fill: parent
                margins: 15
            }

            Behavior on width {
                NumberAnimation {
                    duration: D.General.anim.durShort
                }

            }

        }

        C.Text {
            visible: hover.hovered
            text: D.Time.date
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignLeft

            anchors {
                fill: parent
                margins: 15
            }

        }

        Behavior on color {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

    HoverHandler {
        id: hover
    }

    Behavior on width {
        NumberAnimation {
            duration: D.General.anim.durShort
        }

    }

}
