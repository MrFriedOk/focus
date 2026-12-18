//C.Graph {
//    text: "cpu"
//    hist: D.Monitor.cpuHist
//}

import Quickshell
import qs.common as C
import qs.data as D
import QtQuick

C.Circle {
    total: D.Monitor.cpu
    used: D.Monitor._prevTotal
    r: height / 2

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

}
