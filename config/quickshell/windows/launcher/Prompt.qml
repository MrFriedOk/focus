import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import "."

Item {
    //property bool running: false

    id: root

    width: 400

    Process {
        //return console.log(data);

        id: launcherScript

        //Component.onCompleted: console.log("hi")
        running: D.Launcher.active
        workingDirectory: Quickshell.shellPath("data/rust/launcher")
        command: ["./launcher"]
        stdinEnabled: true

        stderr: SplitParser {
            onRead: (data) => {
                return console.log(data);
            }
        }

        stdout: SplitParser {
            onRead: (data) => {
                D.Desktop.entries = JSON.parse(data);
            }
        }

    }

    Rectangle {
        radius: D.General.radius
        color: D.Theme.surface

        anchors {
            fill: parent
        }

        Rectangle {
            height: 50
            radius: parent.radius
            color: D.Theme.secondaryContainer

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                margins: 20
            }

            C.TextInput {
                onTextChanged: launcherScript.write(text)

                anchors {
                    leftMargin: 15
                    rightMargin: leftMargin
                    fill: parent
                }

            }

        }

    }

    Column {
        anchors {
            fill: parent
            margins: 10
        }

        Repeater {
            model: D.Desktop.entries

            delegate: LaunchEntry {
                anchors {
                    left: parent.left
                    right: parent.right
                }

            }

        }

    }

}
