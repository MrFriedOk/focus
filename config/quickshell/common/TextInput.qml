import qs.data as D
import QtQuick
import Quickshell

TextInput {
    id: root

    cursorVisible: false
    focus: true
    verticalAlignment: TextInput.AlignVCenter
    color: D.Theme.surfaceOn
    onTextChanged: {
        animation.running = false;
        buffer.start();
        delegate.opacity = 1;
    }
    Component.onCompleted: animation.running = true

    font {
        family: D.General.font.family
        pointSize: 12
        weight: 3000
    }

    Timer {
        id: buffer

        //running: true
        interval: 250
        onTriggered: animation.running = true
    }

    cursorDelegate: Rectangle {
        id: delegate

        width: 2
        radius: width

        SequentialAnimation {
            id: animation

            running: root.focus && delegate.visible
            loops: Animation.Infinite

            PropertyAnimation {
                target: delegate
                property: "opacity"
                to: 1
                from: 0
            }

            PauseAnimation {
                duration: 300
            }

            PropertyAnimation {
                target: delegate
                property: "opacity"
                to: 0
                from: 1
            }

            PauseAnimation {
                duration: 300
            }

        }

        anchors {
            verticalCenter: parent.verticalCenter
        }

        Behavior on opacity {
            NumberAnimation {
                duration: D.General.anim.durLong
                easing: Easing.InOutQuad
            }

        }

    }

}
