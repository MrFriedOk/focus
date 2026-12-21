import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import Quickshell.Services.Mpris

Rectangle {
    //property int index: 0

    id: root

    readonly property MprisPlayer player: D.Audio.player
    readonly property var lyrics: D.Audio.lyrics
    property int index: -1

    function currentIndex() : void {
        for (const i = 0; i < root.lyrics.synced.length; i++) {
            if (root.lyrics.synced[i].timestamp > root.player.position)
                break;
								console.log(i)
								current = i;

        root.index = current
        }
    }

    function toMs(unformatted: string) : real {
        const [mins, seconds] = unformatted.replace("[", "").replace("]", "").split(":");
        const formatted = (Number(mins) * 60 + Number(seconds)) * 1000;
        console.log(formatted);
        return formatted;
    }

    Component.onCompleted: {
        if (root.lyrics === null)
            D.Audio.updateLyrics();

    }
    radius: D.General.radius
    color: D.Theme.surfaceContainerLow

    Connections {
        function onPostTrackChanged() {
            D.Audio.updateLyrics();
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

        anchors {
            topMargin: 20
            fill: parent
            margins: 10
        }

        delegate: C.Text {
            id: delegateRt

            required property var modelData
            required property int index
            //readonly property real timestamp: root.toMs(modelData.timestamp)
            readonly property bool on: index === root.currentIndex()

            color: delegateRt.on ? D.Theme.surfaceOn : D.Theme.surfaceContainerHighest
            text: modelData.line

            anchors {
                left: parent.left
            }

        }

    }

}
