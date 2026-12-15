import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Widgets

Item {
    //color: D.Theme.surfaceContainerLow
    //radius: D.General.radius

    id: root

    required property var modelData

    height: 50

    Row {
        spacing: 5

        IconImage {
            implicitSize: 32
            source: Quickshell.iconPath(root.modelData.icon, true) //root.modelData.icon.startsWith("/") ? "file://" + root.modelData.icon : Quickshell.iconPath(root.modelData.icon, true)
        }

        C.Text {
            //horizontalAlignment: Text.AlignRight

            text: root.modelData.name
            verticalAlignment: Text.AlignVCenter

            anchors {
                top: parent.top
                bottom: parent.bottom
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
