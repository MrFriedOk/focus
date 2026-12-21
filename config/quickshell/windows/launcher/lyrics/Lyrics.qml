import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import Quickshell.Services.Mpris

Rectangle {
    id: root

    readonly property MprisPlayer player: D.Audio.player

    radius: D.General.radius
    color: D.Theme.surfaceContainerLow

    Connections {
        function onPostTrackChanged() {
            lyrics.running = true;
        }

        target: root.player
    }

    ListView {
        model: D.Audio.lyrics.synced || D.Audio.lyrics.plain

        anchors {
            fill: parent
            margins: 10
        }

        delegate: C.Text {
            required property var modelData

            Component.onCompleted: console.log(modelData)
            text: "hi"

            anchors {
                left: parent.left
            }

        }

    }

    Process {
        id: lyrics

        readonly property string length: "%1".arg(root.player.length) || "0"

        workingDirectory: Quickshell.shellPath("data/rust/lyrics/")
        command: ["./lyrics", "--track", "'%1'".arg(root.player.trackTitle), "--artist", "'%1'".arg(root.player.trackArtist), "--time", "%1".arg(length.replace(".", ""))]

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
