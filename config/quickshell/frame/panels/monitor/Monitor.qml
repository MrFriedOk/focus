import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Shapes
import qs.data as D
import "."

Shape {
    id: root

    readonly property var content: process.stuff
    readonly property var cpu: content.cpu
    readonly property var disks: content.disks
    readonly property var memory: content.mem
    readonly property var cores: cpu.cores

    Component.onCompleted: console.log("Monitor.qml created", width, height)

    Process {
        //console.log(data);

        id: process

        property var stuff: ""

        command: [Quickshell.shellPath("data/rust/monitor/monitor")]
        running: true

        stdout: SplitParser {
            onRead: (out) => {
                const data = JSON.parse(out);
                process.stuff = data;
            }
        }

        stderr: SplitParser {
            onRead: (err) => {
                console.log(err);
            }
        }

    }

    ShapePath {
        strokeWidth: -1
        fillColor: "white"
        startX: 0
        startY: 0

        PathLine {
            x: root.width
            y: 0
        }

        PathLine {
            x: root.width
            y: root.height
        }

        PathLine {
            x: 0
            y: root.height
        }

    }

    Content {
        anchors {
            fill: parent
        }

    }

    Behavior on width {
        NumberAnimation {
            duration: D.General.anim.dur
            easing: Easing.InOutQuad
        }

    }

    Behavior on height {
        NumberAnimation {
            duration: D.General.anim.dur
            easing: Easing.InOutQuad
        }

    }

}
