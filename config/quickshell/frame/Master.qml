import Quickshell
import QtQuick
import qs.data as D
import "panels" as P
import "."
import "bar" as B
import qs.modules as M
import qs.common as C
import "../windows/launcher" as L
import "panels/workspaces"
import "panels/monitor" as Monitor

Scope {
    PanelWindow {
        color: "transparent"
        implicitHeight: D.General.bar.size - D.General.bar.gap

        //fake bar
        anchors {
            top: true
            left: true
            right: true
        }

    }

    PanelWindow {
        id: root

        //the 'master' window
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        anchors {
            left: true
            top: true
            bottom: true
            right: true
        }

        B.Bar {
            id: bar
        }

        Workspaces {
            id: workspaces

            anchors {
                bottom: parent.bottom
                horizontalCenter: parent.horizontalCenter
            }

        }

        L.Launcher {
        }

        P.VolumePopup {
        }

        Loader {
            id: loader

            active: true

            sourceComponent: Monitor.Monitor {
                id: monitor

                Timer {
                    interval: 1000
                    onTriggered: console.log("hi")
                    repeat: true
                    running: true
                }

                anchors {
                    left: root.left
                    verticalCenter: root.verticalCenter
                }

            }

        }

        mask: Region {
            Region {
                item: bar
            }

            Region {
                item: workspaces
            }

            Region {
                item: monitor
            }
            //stop the window from blocking input

        }

    }

}
