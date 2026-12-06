import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Shapes
import qs.data as D

Shape {
    id: root

    Component.onCompleted: console.log("Monitor.qml created", width, height)

    Process {
        id: process

        command: [Quickshell.shellPath("data/rust/monitor/monitor")]
        running: true

        stdout: SplitParser {
            onRead: (stuff) => {
                return console.log(stuff);
            }
        }

        stderr: SplitParser {
            onRead: (err) => {
                return console.log(err);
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

}
