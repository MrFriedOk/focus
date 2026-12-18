//C.Graph {
//    hist: D.Monitor.memHist
//    text: "mem"
//    delta: false
//}

import Quickshell
import QtQuick
import qs.common as C
import qs.data as D

C.Circle {
    total: D.Monitor.memTotal
    used: D.Monitor.mem
    r: height / 2

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

}
