import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io

Item {
    id: root

    readonly property var content: process.stuff
    readonly property var cpu: content.cpu
    readonly property var disks: content.disks
    readonly property var memory: content.mem
    readonly property var cores: cpu.cores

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

    Column {
        spacing: 5

        anchors {
            fill: parent
        }

        Row {
            height: 200
            spacing: 50

            anchors {
                margins: 20
                top: parent.top
                left: parent.left
            }

            C.ArcGauge {
                icon: "cpu"
                used: root.cpu.cpu_global
                total: 100
            }

            C.ArcGauge {
                icon: "mem"
                used: root.memory.used
                total: root.memory.total
            }

        }

        Repeater {
            //onModelChanged: console.log("model:", typeof model, Array.isArray(model), model ? model.length : "none")
            //onCountChanged: console.log("count:", count)
            ///onItemAdded: (index, item) => {
            //    return console.log("added", index);
            ///}

            model: root.disks

            delegate: C.BarGraph {
                required property var modelData

                total: modelData.total
                used: total - modelData.available
                icon: modelData.mp
                height: 100

                anchors {
                    left: parent.left
                    right: parent.right
                }

            }

        }

    }

}
