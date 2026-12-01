import QtQuick
import Quickshell
import qs.data as D
import QtQuick.Shapes
import "."

Item {
    property real progress: D.Launcher.active ? 1 : 0

    //visible: false
    //visible: progress >= 1 ? true : false
    width: 800
    height: 500 * progress

    anchors {
        bottom: parent.bottom
        bottomMargin: D.General.bar.gap
        horizontalCenter: parent.horizontalCenter
    }

    Prompt {
    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.durShort
            easing: Easing.InOutQuad
        }

    }

}
