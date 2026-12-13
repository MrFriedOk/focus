import "."
import "../../modules/widgets" as W
import "../../modules/widgets/networking"
import QtQuick
import QtQuick.Shapes
import Quickshell
import QtQuick.Layouts
import qs.data as D

Item {
    id: root

    readonly property int margins: 1

    height: D.General.bar.size

    anchors {
        top: parent.top
        right: parent.right
        left: parent.left
    }

    BarShape {
    }

    Row {
        spacing: 5

        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
            leftMargin: D.General.bar.gap
        }

        W.Audio {
        }

        W.Battery {
        }

        Bluetooth {
            anchors {
                margins: root.margins
                top: parent.top
                bottom: parent.bottom
            }

        }

        Network {
            anchors {
                margins: root.margins
                top: parent.top
                bottom: parent.bottom
            }

        }

    }

    Row {
        spacing: 5

        anchors {
            right: parent.right
            top: parent.top
            bottom: parent.bottom
            rightMargin: D.General.bar.gap
        }

        W.Cpu {
        }

        W.Memory {
        }

    }

}
