import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Shapes

Shape {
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

}
