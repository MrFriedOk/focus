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
import "panels/notifications" as Notifs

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

        P.Center {
            id: center

            anchors {
                top: parent.top
                horizontalCenter: parent.horizontalCenter
                topMargin: D.General.bar.size
            }

        }

        L.Launcher {
        }

        P.VolumePopup {
        }

        Notifs.Panel {
            id: notifs
        }

        Loader {
            //height: monitorArea.hovered ? 800 : 300
            //width: monitorArea.hovered ? 500 : D.General.bar.gap

            id: loader

            active: true

            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
            }

            sourceComponent: Monitor.Monitor {
                id: monitor

                height: 200
                width: D.General.bar.gap

                anchors {
                    fill: parent
                }

                HoverHandler {
                    id: monitorArea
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
                item: loader.item
            }

            Region {
                item: notifs
            }

            Region {
                item: center
            }

        }

    }

}
