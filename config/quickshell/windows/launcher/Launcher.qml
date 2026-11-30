import QtQuick
import Quickshell
import qs.data as D

Rectangle {
    property real progress: D.Launcher.active ? 1 : 0

    visible: false
    //visible: progress >= 1 ? true : false
    width: 600
    height: 500 * progress

    anchors {
        bottom: parent.bottom
        bottomMargin: D.General.bar.gap
        horizontalCenter: parent.horizontalCenter
    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.durLong
            easing: Easing.InOutQuad
        }

    }

}
