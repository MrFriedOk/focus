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

                model: D.Wallpaper.folders

                anchors {
                    fill: parent
                }

                delegate: Entry {
                }

                path: Path {
                    startX: 120
                    startY: 100

                    PathQuad {
                        x: 120
                        y: 25
                        controlX: 260
                        controlY: 75
                    }

                    PathQuad {
                        x: 120
                        y: 100
                        controlX: -20
                        controlY: 75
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
