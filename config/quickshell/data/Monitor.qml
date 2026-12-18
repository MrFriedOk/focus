pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
	id: root

	property bool on: false
	property bool hovered: false
    property bool show: on || hovered
		property alias process: process

		//Component.onCompleted: memInit()

	function cpuUpdate(): void {
					cpuF.reload();
					const f = cpuF.text().split("\n")[0].trim().split(/\s+/).slice(1).map(Number)

            const idle = f[3] + f[4]                       // idle + iowait
            const total = f.reduce((a, b) => a + b, 0)
            const dTotal = total - root._prevTotal
            const dIdle = idle - root._prevIdle //deltas
            if (dTotal > 0) root.cpu = 1 - dIdle / dTotal //is delta greater than 0?
						root._prevTotal = total
            root._prevIdle = idle
						//root.cpuHist = [...root.cpuHist, root.cpu].slice(-60)
						//console.log(root.cpu)
					}

					function memInit(): void {
						memF.reload();
						const total = (memF.text().split("\n")[0].trim().split(/\s/).slice(1).map(Number))[6]

						console.log(total)
						root.memTotal = total
					}

	function memUpdate(): void {
		memF.reload()
		//const total = (memF.text().split("\n")[0].trim().split(/\s/).slice(1).map(Number))[6]
		//const free = (memF.text().split("\n")[1].trim().split(/\s/).slice(1).map(Number))[8]\
		const avail = (memF.text().split("\n")[2].trim().split(/\s/).slice(1).map(Number))[2]
		const used = (1 - avail/root.memTotal).toFixed(5)

		//console.log(used,"\n",root.memHist,"\n",avail)

		root.mem = used

		//console.log(root.mem, root.memTotal)

		//root.memHist = [...root.memHist, root.mem].slice(-60) //add new mem value on top of all others


	}

Process {
        //console.log(data);

        id: process

        property var stuff: ""

        command: [Quickshell.shellPath("data/rust/monitor/monitor")]
        running: root.show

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

		property real cpu: 0
		property real memTotal: 0
	//property list<real> cpuHist: []
	property real _prevTotal: 0
	property real _prevIdle: 0

	//property list<real> memHist: []
	property real mem: 0

	FileView{
		id: memF

		path: "/proc/meminfo"
	}
	
	

    FileView {
        id: cpuF

        path: "/proc/stat"
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: {
					root.cpuUpdate();
					root.memUpdate();
        }
    }

}
