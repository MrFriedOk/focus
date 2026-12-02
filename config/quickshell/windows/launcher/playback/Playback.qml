import QtQuick
import Quickshell
//import Quickshell.Services.Mpris
import qs.data as D
import qs.common as C
import QtQuick.Effects
import Quickshell.Widgets

ClippingRectangle {
    id: root

    height: 100
    radius: D.General.radius
    color: D.Theme.surface

    ClippingRectangle {
        width: parent.height - anchors.margins * 2
        radius: D.General.radius
        color: D.Theme.surface
        z: 1

        anchors {
            top: parent.top
            left: parent.left
            bottom: parent.bottom
            margins: 10
        }

        Image {
            id: noBlurImage

            source: image.source

            anchors {
                fill: parent
            }

        }

    }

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

        visible: false
        source: D.Audio.player.trackArtUrl

        anchors {
            fill: parent
        }

    }

    MultiEffect {
        id: effectObject

        source: image
        //       brightness: 0.4
        //     saturation: 0.2
        //   maskEnabled: true
        blur: 1.3
        colorization: 0.6
        colorizationColor: D.Theme.surface
        blurEnabled: true
        blurMax: 28

        anchors {
            fill: image
        }

    }

}
