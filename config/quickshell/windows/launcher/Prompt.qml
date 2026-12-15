import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import "."

Item {
    //property bool running: false

    id: root

    function increment(index: int) : int {
        if (!(index -= 1 < 0))
            return index - 1;
        else
            return 0;
    }

    width: 400

    Process {
        id: launcherScript

        //Component.onCompleted: console.log("hi")
        running: D.Launcher.active
        workingDirectory: Quickshell.shellPath("data/rust/launcher/target/release")
        command: ["./launcher"]
        stdinEnabled: true

        stderr: SplitParser {
            onRead: (data) => {
                return console.log(data);
            }
        }

        stdout: SplitParser {
            onRead: (data) => {
                //return console.log(JSON.parse(data).items);
                D.Desktop.entries = JSON.parse(data).items;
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
                //console.log("update");

                id: input

                onTextChanged: {
                    launcherScript.write(text + "\n");
                }

                Connections {
                    //console.log(D.Desktop.entries);

                    function onActiveChanged() {
                        input.text = "";
                    }

                    target: D.Launcher
                }

                anchors {
                    leftMargin: 15
                    rightMargin: leftMargin
                    fill: parent
                }

            }

        }

    }

    ListView {
        id: litView

        property int globalIndex: 0

        Keys.onDownPressed: listView.globalIndex
        clip: true
        spacing: 5
        model: D.Desktop.entries

        anchors {
            fill: parent
            margins: 20
            topMargin: 90
        }

        delegate: LaunchEntry {
        }

    }

}
