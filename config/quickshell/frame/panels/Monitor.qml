import QtQuick
import Quickshell
import Quickshell.Io

Scope {
    Process {
        id: process

        command: [Quickshell.shellPath("data/rust/monitor/monitor")]
        running: true

        stdout: StdioCollector {
            onStreamFinished: console.log(text)
        }

    }

    Loader {
        id: loader

        active: true
        sourceComponent: process
    }

}
