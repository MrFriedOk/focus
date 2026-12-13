import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    width: hover.hovered ? 300 : 100

    Rectangle {
        radius: D.General.radius
        color: D.Theme.surfaceContainer

        anchors {
            fill: parent
            margins: 1
        }

        C.Text {
            text: "%1 : %2".arg(D.Time.hrs, D.Time.mins)
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

            anchors {
                top: parent.top
                bottom: parent.bottom
                left: parent.left
                right: hover.hovered ? parent.right : false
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
