import QtQuick
import Quickshell
//import Quickshell.Services.Mpris
import qs.data as D
import qs.common as C

Rectangle {
    height: 100
    radius: D.General.radius
    color: D.Theme.surface

    anchors {
        left: parent.left
        right: parent.right
    }

    C.Text {
        text: D.Audio.player.trackTitle

        anchors {
            fill: parent
        }

    }

    Image {
        source: D.Audio.player.albumArtUrl

        anchors {
            fill: parent
        }

    }

}
