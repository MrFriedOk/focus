import qs.data as D
import qs.common as C
import QtQuick
import Quickshell

C.Gauge {
    id: root

    readonly property real volume: D.Audio.vol

    text: "vol " + (Math.round(volume.toFixed(2) * 100)) + "%"
    progress: volume.toFixed(2)
    //D.Audio.vol.toFixed(2)
    width: 100
    highCol: D.Theme.primary
    lowCol: D.Theme.secondary

    anchors {
        top: parent.top
        bottom: parent.bottom
        margins: 2
    }

    MouseArea {
        onWheel: (e) => {
            D.Audio.setVol(e.angleDelta.y);
        }

        anchors {
            fill: parent
        }

    }

}
