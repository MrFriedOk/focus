//pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import qs.data as D
import "."
import Qt.labs.folderlistmodel
import Quickshell.Wayland

LazyLoader {
    //active: progress === 0 ? true : false

    id: root

    property real progress: D.Wallpaper.active ? 1 : 0
    readonly property var wallpapers: D.Wallpaper.folders

    active: true

    PanelWindow {
        focusable: true
        //WlrLayershell.keyboardFocus: WlrKeyboardFocus.onDemand
        visible: root.progress == 1
        color: "transparent"

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        Rectangle {
            //opacity: 1 * progress

            id: windowRoot

            focus: false
            color: D.Theme.surface
            radius: D.General.radius
            opacity: root.progress
            scale: root.progress

            anchors {
                fill: parent
            }

            PathView {
                //required property url icon
                //startY: 100

                id: pathView

                focus: true
                pathItemCount: 3
                interactive: false
                Keys.onLeftPressed: {
                    decrementCurrentIndex();
                }
                Keys.onRightPressed: {
                    incrementCurrentIndex();
                }
                Keys.onEnterPressed: {
                    const over = model.get(currentIndex);
                    console.log(over.path);
                    console.log("entered");
                    D.Wallpaper.change_wallpaper(path);
                }
                model: root.wallpapers

                anchors {
                    fill: parent
                }

                delegate: Entry {
                }

                path: Path {
                    //maybe the middle now
                    startX: (pathView.width / 2)
                    startY: pathView.height / 2

                    PathAttribute {
                        name: "scale"
                        value: 1
                    }

                    PathAttribute {
                        name: "opacity"
                        value: 1
                    }

                    PathAttribute {
                        name: "z"
                        value: 1
                    }

                    PathLine {
                        //the middle(?)
                        x: (pathView.width / 2) - 300
                        y: pathView.height / 2
                    }

                    PathAttribute {
                        name: "scale"
                        value: 0.8
                    }

                    PathAttribute {
                        name: "opacity"
                        value: 1
                    }

                    PathAttribute {
                        name: "z"
                        value: 0
                    }

                    PathLine {
                        x: (pathView.width / 2) + 300
                        y: pathView.height / 2
                    }

                    PathAttribute {
                        name: "scale"
                        value: 0.8
                    }

                    PathAttribute {
                        name: "opacity"
                        value: 0.5
                    }

                    PathAttribute {
                        name: "z"
                        value: 0
                    }

                }

            }

        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
        }

    }

}
