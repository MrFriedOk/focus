//C.Graph {
//    text: "cpu"
//    hist: D.Monitor.cpuHist
//}

import Quickshell
import qs.common as C
import qs.data as D
import QtQuick

C.Circle {
    total: 100
    used: D.Monitor.cpu.toFixed(2) * 100
    r: height / 2

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

}
