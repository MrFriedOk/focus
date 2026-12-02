pragma Singleton
import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    //}
    //readonly property QtObject
    //p: QtObject {

    id: root

		readonly property var players: Mpris.players
		readonly property MprisPlayer player: {
			players.find(player => {
				return player.playbackState === MprisPlaybackState.Playing;
			}) ?? players[0] ?? null //fallbacks, first trying the first player (probably most applicable anyway), then sends null which is fine
		}
    readonly property PwNode sink: Pipewire.defaultAudioSink
    property real vol: sink?.audio?.volume ?? 0 //fallbacks n stuff (well not really, me)

    //bind just default node for now but for safety, check it exists 
    PwObjectTracker {
			objects: root.sink ? [root.sink] : []
			}

			function setVol(v: real): void { //take in angleDelta.y, since thi should increase on scroll up/down
				if (sink?.audio)
					if (vol <= 1.0)
						if (v > 0)
							sink.audio.volume += 0.01;
						else 
							sink.audio.volume -= 0.01
					else
					sink.audio.volume = 0

					//vol = vol;
	}
}
