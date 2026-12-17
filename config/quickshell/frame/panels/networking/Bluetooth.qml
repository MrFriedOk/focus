import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Networking

Item {
    id: root

    readonly property string tProperty: "bluetoothPanel"
    readonly property int btnSize: 25

    anchors {
        fill: parent
    }

    C.Text {
        horizontalAlignment: Text.AlignHCenter
        text: "bluetooth"
        color: D.Theme.surfaceOn

        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }

        font {
            weight: 800
            pointSize: 18
        }

    }

    Rectangle {
        id: stateInfo

        radius: height
        width: 100

        anchors {
            margins: 10
            top: parent.top
            left: parent.left
        }

    }

    Rectangle {
        id: close

        width: root.btnSize
        height: width
        radius: width
        color: closeArea.containsMouse ? D.Theme.secondaryOn : D.Theme.secondary

        anchors {
            margins: 10
            top: parent.top
            right: parent.right
        }

        C.Text {
            text: "x"
            color: closeArea.containsMouse ? D.Theme.secondary : D.Theme.secondaryOn
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

            anchors {
                fill: parent
            }

            font {
                weight: 600
            }

        }

        MouseArea {
            id: closeArea

            hoverEnabled: true
            onClicked: D.Networking.toggle(root.tProperty)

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

    Rectangle {
        id: rfkill

        width: root.btnSize
        height: width
        radius: width
        color: rfkillArea.containsMouse ? D.Theme.primaryOn : D.Theme.primary

        anchors {
            margins: 10
            top: parent.top
            left: parent.left
        }

        C.Text {
            text: D.Networking.btAdapter.enabled ? "I" : "O"
            color: rfkillArea.containsMouse ? D.Theme.primary : D.Theme.primaryOn
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

            anchors {
                fill: parent
            }

            font {
                weight: 600
            }

        }

        MouseArea {
            id: rfkillArea

            hoverEnabled: true
            onClicked: D.Networking.toggleBt()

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

    Item {
        id: devicesListContainer

        height: root.height * (2 / 3) - root.btnSize

        C.Text {
            text: "devices"
            color: D.Theme.surfaceOn
            horizontalAlignment: Text.AlignHCenter

            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            font {
                pointSize: 14
            }

        }

        anchors {
            margins: 15
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

        ListView {
            id: devicesList

            spacing: 5
            model: D.Networking.btAdapter.devices
            ListView.onRemove: removeAnim.start()

            anchors {
                topMargin: root.btnSize + 5
                fill: parent
            }

            delegate: Rectangle {
                id: delegateRt

                required property var modelData

                height: 40
                radius: D.General.radius
                color: deviceArea.containsMouse ? D.Theme.surfaceContainerHigh : D.Theme.surfaceContainerLow

                anchors {
                    left: parent.left
                    right: parent.right
                }

                SequentialAnimation {
                    id: removeAnim

                    PropertyAction {
                        target: devicesList
                        property: "ListView.delayRemove"
                        value: true
                    }

                    NumberAnimation {
                        target: delegateRt
                        property: "x"
                        to: 100
                    }

                    PropertyAction {
                        target: devicesList
                        property: "ListView.delayRemove"
                        value: false
                    }

                }

                MouseArea {
                    id: deviceArea

                    hoverEnabled: true
                    onClicked: delegateRt.modelData.connect()

                    anchors {
                        fill: parent
                    }

                }

                Row {
                    spacing: 10

                    anchors {
                        fill: parent
                        leftMargin: D.General.radius
                    }

                    C.Text {
                        text: delegateRt.modelData.name
                        animate: false
                        color: D.Theme.surfaceOn
                        verticalAlignment: Text.AlignVCenter

                        anchors {
                            bottom: parent.bottom
                            top: parent.top
                        }

                        font {
                            pointSize: 12
                        }

                    }

                    C.Text {
                        text: D.Networking.stateToString(delegateRt.modelData.state)
                        animate: false
                        color: D.Theme.surfaceOn
                        verticalAlignment: Text.AlignVCenter

                        anchors {
                            bottom: parent.bottom
                            top: parent.top
                        }

                        font {
                            pointSize: 12
                        }

                    }

                }

                Behavior on color {
                    ColorAnimation {
                        duration: D.General.anim.dur
                    }

                }

            }

        }

    }

}
