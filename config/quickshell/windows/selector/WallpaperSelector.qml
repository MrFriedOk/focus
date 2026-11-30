//pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import qs.data as D
import "."
import Qt.labs.folderlistmodel

LazyLoader {
    id: root

    property real progress: D.Wallpaper.active ? 1 : 0

    active: true

    FolderListModel {
        id: folder

        showDirs: false
        rootFolder: D.Wallpaper.path
        nameFilters: ["*.png", "*.jpg"]
    }
    //active: progress === 0 ? true : false

    PanelWindow {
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
                Keys.onLeftPressed: decrementCurrentIndex()
                Keys.onRightPressed: incrementCurrentIndex()
                model: folder

                anchors {
                    fill: parent
                }

                delegate: Entry {
                }

                path: Path {
                    startX: (pathView.width / 2) - 300
                    startY: pathView.height / 2

                    PathLine {
                        //the middle
                        x: (pathView.width / 2)
                        y: pathView.height / 2
                    }

                    PathLine {
                        x: (pathView.width / 2) + 300
                        y: pathView.height / 2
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
