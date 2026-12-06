import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Shapes
import qs.data as D

Shape {
    id: root

    height: 800
    width: 500

    Process {
        id: process

        command: [Quickshell.shellPath("data/rust/monitor/monitor")]
        running: true

        stdout: StdioCollector {
            onStreamFinished: console.log("hi")
        }

    }

    Timer {
        interval: 1000
        onTriggered: console.log(process.command)
        repeat: true
        running: true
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
