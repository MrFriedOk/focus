import qs.data as D
import QtQuick
import Quickshell

TextInput {
    id: root

    cursorVisible: false
    focus: true
    verticalAlignment: TextInput.AlignVCenter
    color: D.Theme.surfaceOn

    font {
        family: D.General.font.family
        pointSize: 12
        weight: 3000
    }

    cursorDelegate: Rectangle {
        id: delegate

        width: 2

        SequentialAnimation {
            running: root.focus && delegate.visible
            loops: Animation.Infinite

            PropertyAnimation {
                target: delegate
                property: "opacity"
                to: 1
                from: 0
                duration: D.General.anim.durLong
                easing.type: Easing.InOutQuad
            }

            PropertyAnimation {
                target: delegate
                property: "opacity"
                to: 0
                from: 1
                duration: D.General.anim.durLong
                easing.type: Easing.InOutQuad
            }

        }

        anchors {
            verticalCenter: parent.verticalCenter
        }

    }

}
