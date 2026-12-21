pragma Singleton
import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Services.Pipewire
import QtQuick
import Quickshell.Io

Singleton {
    //}
    //readonly property QtObject
    //p: QtObject {

    id: root

		readonly property real length: player.length
		readonly property real pos: player.position
		readonly property MprisLoopState loop: player.loopState
		readonly property string loopString: MprisLoopState.toString(loop).toLowerCase()
		readonly property var players: Mpris.players
		property MprisPlayer player: {
			players.values.find(player => {
				return player.isPlaying;
			}) ?? players[0] ?? null //fallbacks, first trying the first player (probably most applicable anyway), then sends null which is fine
		}
    readonly property PwNode sink: Pipewire.defaultAudioSink
		property real vol: sink?.audio?.volume ?? 0 //fallbacks n stuff (well not really, me)

		property var lyrics: null

		//bind just default node for now but for safety, check it exists

		function lyricsNone():void {
			root.lyrics = null
		}

		function updateLyrics(): void {
			lyricsBin.running = true
		}

		function setLyrics(lyrics: var): void {
			if (lyrics === null) {
				root.lyrics = null
				return
			}
			root.lyrics = JSON.parse(lyrics)
		}
		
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

				function seek():void {
					if (root.player.canSeek) {
						root.player.seek()
					}
					else
					return 
				}
				function togglePlaying(): void {
					if (root.player.canPause && root.player.canPlay && root.player.canControl) {
						root.player.isPlaying = !root.player.isPlaying
					}
					else
					return
				}

				function cycleLoop():void {
					if (root.player.loopSupported) {
						root.player.loopState = (root.player.loopState + 1) % 3
					}
				}

				function next():void {
					if (root.player.canGoNext) {
						root.player.next()
					}
					else
					return
				}

				function previous():void {
					if (root.player.canGoNext) {
						root.player.previous()
					}
					else
					return
				}

Process {
        id: lyricsBin

        readonly property string length: "%1".arg(root.player.length)

        workingDirectory: Quickshell.shellPath("data/rust/lyrics/")
        command: ["./lyrics", "--track", "'%1'".arg(root.player.trackTitle), "--artist", "'%1'".arg(root.player.trackArtist), "--time", "%1".arg(length.replace(".", "") || "0")]

        stdout: SplitParser {
            onRead: (data) => {
                return root.setLyrics(data);
            }
        }

        stderr: SplitParser {
					onRead: (data) => {
								root.lyricsNone();
                return console.log(data);
            }
        }

    }
}
