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
        //stop the window from blocking input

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

            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
            }

            sourceComponent: Monitor.Monitor {
                id: monitor

                height: monitorArea.containsMouse ? 800 : 300
                width: monitorArea.containsMouse ? 500 : D.General.bar.gap

                MouseArea {
                    id: monitorArea

                    anchors {
                        fill: parent
                    }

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

        }

    }

}
