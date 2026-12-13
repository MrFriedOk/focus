import "."
import "../../modules/widgets" as W
import "../../modules/widgets/networking"
import QtQuick
import QtQuick.Shapes
import Quickshell
import QtQuick.Layouts
import qs.data as D
import qs.common as C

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

    W.Time {
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            bottom: parent.bottom
            margins: 1
        }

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

        Rectangle {
            width: height
            radius: height
            color: modeArea.containsMouse ? D.Theme.surfaceContainerLow : D.Theme.surfaceContainerHigh

            MouseArea {
                id: modeArea

                hoverEnabled: true
                onClicked: D.Theme.dark = !D.Theme.dark

                anchors {
                    fill: parent
                }

            }

            anchors {
                top: parent.top
                bottom: parent.bottom
                margins: 1
            }

            C.Text {
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: D.Theme.dark ? "D" : "L"

                anchors {
                    fill: parent
                }

            }

            Behavior on color {
                ColorAnimation {
                    duration: D.General.anim.dur
                }

            }

        }

        W.Cpu {
        }

        W.Memory {
        }

    }

}
