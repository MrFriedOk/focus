import qs.data as D
import QtQuick
import Quickshell
import qs.common as C

TextInput {
    id: root

    required property string placeholder

    focus: true
    verticalAlignment: TextInput.AlignVCenter
    color: D.Theme.surfaceOn
    Component.onCompleted: cursorDelegate.animation.running = true

    C.Text {
        text: root.placeholder
        color: D.Theme.surface
        opacity: root.text ? 0 : 1
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        font {
            pointSize: 14
        }

        anchors {
            fill: parent
        }

        Behavior on opacity {
            NumberAnimation {
                duration: D.General.anim.dur
            }

        }

    }

    font {
        family: D.General.font.family
        pointSize: 12
        weight: 3000
    }

    Timer {
        id: buffer

        //running: true
        interval: 250
        onTriggered: root.cursorDelegate.animation.running = true
    }

    Behavior on cursorPosition {
        NumberAnimation {
            duration: D.General.anim.durLong
            easing: Easing.InOutQuad
        }

    }

    cursorDelegate: Rectangle {
        id: delegate

        width: 2
        radius: width

        Connections {
            function onTextChanged() {
                animation.running = false;
                buffer.start();
                cursorDelegate.opacity = 1;
            }

        }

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
