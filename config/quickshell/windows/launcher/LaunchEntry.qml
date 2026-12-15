import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    //color: D.Theme.surfaceContainerLow
    //radius: D.General.radius

    id: root

    required property var modelData

    height: 50

    Row {
        spacing: 5

        Image {
            source: Quickshell.iconPath(root.modelData.icon, true)
        }

        C.Text {
            //horizontalAlignment: Text.AlignRight

            text: root.modelData.name
            verticalAlignment: Text.AlignVCenter

            anchors {
                fill: parent
            }

        }

    }

    Behavior on visible {
        NumberAnimation {
            target: root.scale
            from: 0
            to: 1
            duration: D.General.anim.dur
        }

    }

}
