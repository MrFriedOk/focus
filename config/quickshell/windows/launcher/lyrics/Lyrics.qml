import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Rectangle {
    radius: D.General.radius
    color: D.Theme.surfaceContainerLow

    Repeater {
        model: D.Audio.lyrics

        anchors {
            fill: parent
            margins: 10
        }

        delegate: C.Text {
            required property var modelData

            text: modelData
        }

    }

}
