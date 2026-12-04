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

        mask: Region {
            Region {
                item: bar
            }

            Region {
                item: workspaces
            }
            //stop the window from blocking input

        }

    }

}
