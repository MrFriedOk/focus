pragma Singleton
import Quickshell
import Quickshell.Wayland
import QtQuick

Singleton {
    //locked = true;

    id: root

    property real progress: 0
    property bool locked: false
    property bool failed: false
    readonly property Animation
    //property alias enterAnim: enter
    enterAnim: SequentialAnimation {
        NumberAnimation {
            target: root
            property: "progress"
            to: 1
            duration: 500
            easing.type: Easing.InOutQuad
        }

        ScriptAction {
            script: root.locked = true
        }

    }

    readonly property Animation
    exitAnim: SequentialAnimation {
        NumberAnimation {
            target: root
            property: "progress"
            to: 0
            duration: 500
            easing.type: Easing.InOutQuad
        }

        ScriptAction {
            script: root.locked = false
        }

    }

    //function toggle() {
    //    locked = !locked;
    //}
    function unlock() {
        enterAnim.stop();
        exitAnim.restart();
    }

    function lock() {
        exitAnim.stop();
        //locked = true
        enterAnim.restart();
    }

}
