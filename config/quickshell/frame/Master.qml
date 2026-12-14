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
            id: launcher
        }

        P.VolumePopup {
        }

        Notifs.Panel {
            id: notifs
        }

        Monitor.Monitor {
            id: monitor

            anchors {
                verticalCenter: parent.verticalCenter
                left: parent.left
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

            Region {
                item: notifs
            }

            Region {
                item: center
            }

            Region {
                item: launcher
            }

        }

    }

}
