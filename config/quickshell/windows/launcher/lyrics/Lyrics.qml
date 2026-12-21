import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import Quickshell.Services.Mpris

Rectangle {
    id: root

    readonly property MprisPlayer player: D.Audio.player
    readonly property var lyrics: D.Audio.lyrics

    radius: D.General.radius
    color: D.Theme.surfaceContainerLow

    Connections {
        function onPostTrackChanged() {
            lyrics.running = true;
            console.log(D.Audio.lyrics);
        }

        target: root.player
    }

    Column {
        height: 50

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: 10
        }

        C.Text {
            text: root.lyrics.track

            anchors {
                left: parent.left
                right: parent.right
            }

        }

    }

    ListView {
        model: root.lyrics.synced || root.lyrics.plain
        Component.onCompleted: console.log(root.lyrics.synced)

        anchors {
            topMargin: 20
            fill: parent
            margins: 10
        }

        delegate: C.Text {
            required property var modelData

            text: "hi"

            anchors {
                left: parent.left
            }

        }

    }

    Process {
        id: lyrics

        readonly property string length: "%1".arg(root.player.length)

        workingDirectory: Quickshell.shellPath("data/rust/lyrics/")
        command: ["./lyrics", "--track", "'%1'".arg(root.player.trackTitle), "--artist", "'%1'".arg(root.player.trackArtist), "--time", "%1".arg(length.replace(".", "") || "0")]

        stdout: SplitParser {
            onRead: (data) => {
                return D.Audio.changeLyrics(data);
            }
        }

        stderr: SplitParser {
            onRead: (data) => {
                return console.log(data);
            }
        }

    }

}
