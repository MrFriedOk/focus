import Quickshell
import qs.data as D
import QtQuick
import qs.common as C
import Quickshell.Services.Mpris
import "."

Rectangle {
    id: root

    required property MprisPlayer player
    property real amplitude: 3
    property real period: 0.2
    property real hShift: 0

    color: D.Theme.alpha(D.Theme.surface, 0.9)
    radius: D.General.radius
    z: 1

    FrameAnimation {
        running: D.Launcher.active && D.Audio.player != null
        onTriggered: {
            D.Audio.player.positionChanged();
            root.hShift += 0.02;
        }
    }

    C.PlaybackText {
        y: 5
        text: root.player.trackTitle
    }

    C.PlaybackText {
        y: 23
        text: (root.player.trackArtist || "unkown artist") + " - " + (root.player.trackAlbum || "unkown album")

        font {
            pointSize: 8
        }

    }

    Control {
        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
            margins: 5
        }

    }

    Position {
        amplitude: root.amplitude
        period: root.period
        hShift: root.hShift

        anchors {
            verticalCenter: parent.verticalCenter
            verticalCenterOffset: 22
            left: parent.left
            right: parent.right
            margins: 5
        }

    }

}
