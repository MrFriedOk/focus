import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Rectangle {
    property bool show: false
    property real progress: show ? 1 : 0
    required property var cores

    Component.onCompleted: show = true
    opacity: progress //verbose.progress //parent.progress
    height: 100 * progress
    radius: D.General.radius

    anchors {
        horizontalCenter: parent.horizontalCenter
        horizontalCenterOffset: 5
    }

    GridView {
        anchors {
            fill: parent
            margins: 5
        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
            easing.type: Easing.InOutQuad
        }

    }

}
