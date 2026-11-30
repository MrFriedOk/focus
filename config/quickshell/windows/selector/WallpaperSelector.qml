import Quickshell
import QtQuick
import qs.data as D
import "."

LazyLoader {
    //active: progress === 0 ? true : false

    id: root

    property real progress: D.Wallpaper.active ? 1 : 0

    active: true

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

                pathItemCount: 3
                model: D.Wallpaper.folders

                anchors {
                    fill: parent
                }

                delegate: Entry {
                }

                path: Path {
                    startX: (pathView.width / 2) - 100
                    startY: pathView.height / 2

                    PathLine {
                        //the middle
                        x: (pathView.width / 2)
                        y: pathView.height / 2
                    }

                    PathLine {
                        x: (pathView.width / 2) + 100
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
