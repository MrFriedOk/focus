import QtQuick
import Quickshell
import Quickshell.Services.Mpris
import qs.data as D
import qs.common as C
import QtQuick.Effects
import Quickshell.Widgets
import "."

ClippingRectangle {
    id: root

    readonly property bool show: D.Audio.player.isPlaying

    height: 100
    radius: D.General.radius
    color: D.Theme.surface

    FrameAnimation {
        running: D.Audio.player.playbackState == MprisPlaybackState.Playing && root.show
        onTriggered: D.Audio.player.positionChanged()
    }

    C.Text {
        visible: !root.show
        text: "nothing playing?"
        z: 1
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        anchors {
            fill: parent
            centerIn: parent
        }

    }

    Content {
        player: D.Audio.player
        visible: root.show
        width: (root.width - (noBlurImageContainer.width * 2 - anchors.margins * 5))

        anchors {
            right: parent.right
            top: parent.top
            bottom: parent.bottom
            margins: 10
        }

    }

    ClippingRectangle {
        id: noBlurImageContainer

        visible: root.show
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

    Image {
        id: image

        visible: false
        source: D.Audio.player.trackArtUrl
        fillMode: Image.PreserveAspectCrop

        anchors {
            fill: parent
        }

    }

    MultiEffect {
        id: effectObject

        visible: root.show
        source: image
        //       brightness: 0.4
        //     saturation: 0.2
        //   maskEnabled: true
        blur: 0.6
        colorization: 0.6
        colorizationColor: D.Theme.surface
        blurEnabled: true
        blurMax: 14

        anchors {
            fill: image
        }

    }

}
