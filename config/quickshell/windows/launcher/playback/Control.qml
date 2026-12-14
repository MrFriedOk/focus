import qs.data as D
import Quickshell.Services.Mpris
import Quickshell
import QtQuick

Row {
    id: root

    readonly property real w: (width / 4) - 3
    readonly property var model: [{
        "text": "hi",
        "action": () => {
            return D.Audio.togglePlaying();
        }
    }]

    Repeater {
        model: root.model

        delegate: Rectangle {
            radius: height
            height: 13
            color: D.Theme.surfaceContainerHighest
            width: root.w
        }

    }

}
