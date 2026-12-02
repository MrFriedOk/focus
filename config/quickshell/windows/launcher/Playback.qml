import QtQuick
import Quickshell
//import Quickshell.Services.Mpris
import qs.data as D
import qs.common as C
import QtQuick.Effects

Rectangle {
    id: root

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
        id: image

        source: D.Audio.player.trackArtUrl

        anchors {
            fill: parent
        }

    }

    MultiEffect {
        source: image
        brightness: 0.4
        saturation: 0.2
        maskEnabled: true
        blur: 1
        blurEnabled: true
        blurMax: 32

        anchors {
            fill: image
        }

        maskSource: Rectangle {
            width: image.width
            height: image.height
            radius: root.radius
            color: "transparent"
        }

    }

}
