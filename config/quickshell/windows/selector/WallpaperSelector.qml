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

            color: "black"
            opacity: root.progress

            anchors {
                fill: parent
            }

            PathView {
                model: D.Wallpaper.folders

                anchors {
                    fill: parent
                }

                delegate: Entry {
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
