import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Io
import "."

Item {
    //property bool running: false
    //width: 400

    id: root

    property real product: 0

    function decrement(index: int) : int {
        if (!(index -= 1 < 0))
            return index - 1;
        else
            return 0;
    }

    function increment(index: int, total: int) : int {
        if (!(index > total))
            return index + 1;
        else
            return total;
    }

    Process {
        //if (parsed.items)
        //    D.Desktop.entries = parsed.items;
        //if (parsed.meth)
        //    root.product = parsed.meth;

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
                //console.log(JSON.parse(data).meth);
                //return console.log(JSON.parse(data).items);
                const parsed = JSON.parse(data);
                D.Desktop.entries = parsed;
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

                Keys.onDownPressed: {
                    if (loader.item === listView) {
                        console.log("decrement");
                        loader.item.decrementCurrentIndex();
                    } else {
                        return ;
                    }
                }
                Keys.onUpPressed: {
                    if (loader.item === listView)
                        loader.item.incrementCurrentIndex();
                    else
                        return ;
                }
                Keys.onEnterPressed: D.Launcher.exec(listView.currentItem.id)
                focus: true
                placeholder: "query"
                onTextChanged: {
                    launcherScript.write(text + "\n");
                }

                Connections {
                    //console.log(D.Desktop.entries);

                    function onActiveChanged() {
                        input.text = "";
                        //D.Desktop.entries.meth = null;
                        D.Desktop.entries = null;
                    }

                    target: D.Launcher
                }

                anchors {
                    //leftMargin: 15
                    //rightMargin: leftMargin
                    fill: parent
                    margins: 15
                }

            }

        }

    }

    Loader {
        id: loader

        sourceComponent: {
            if (D.Desktop.entries.meth)
                mathItem;
            else
                listView;
        }

        anchors {
            fill: parent
            margins: 20
            topMargin: 90
        }

        Component {
            id: mathItem

            C.Text {
                //elide: true

                visible: D.Desktop.entries.meth
                text: D.Desktop.entries.meth
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                animate: false

                anchors {
                    fill: parent
                    margins: D.General.radius
                }

                font {
                    pointSize: 26
                }

            }

        }

        Component {
            id: listView

            ListView {
                //property int globalIndex: 0

                delegateModelAccess: DelegateModel.ReadOnly
                onCurrentIndexChanged: console.log(ListView.currentItem)
                clip: true
                spacing: 5
                model: D.Desktop.entries.items
                delegate: launcherEntry

                anchors {
                    fill: parent
                }

                Component {
                    id: launcherEntry

                    LaunchEntry {
                    }

                }

                Component {
                    id: math

                    Rectangle {
                        height: 50
                    }

                }

            }

        }

    }

}
