import Quickshell
import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import qs.data as D
import qs.common as C
import "networking"

Shape {
    id: root

    readonly property bool showBt: D.Networking.bluetoothPanel
    readonly property bool showNetwork: D.Networking.networkPanel
    readonly property var screen: {
        if (showBt)
            return bt;

        if (showNetwork)
            return network;

    }
    readonly property bool none: D.Networking.none
    property real progress: D.Networking.none ? 0 : 1
    readonly property int padding: 5 * D.General.radius
    readonly property int base: 500
    readonly property int extra: 400

    height: 200 * progress
    width: (base + padding) + (D.Networking.expand ? extra : 0)

    Connections {
        function onBluetoothPanelChanged() {
            transAnim.restart();
        }

        function onNetworkPanelChanged() {
            transAnim.restart();
        }

        target: D.Networking
    }

    SequentialAnimation {
        id: transAnim

        PropertyAction {
            target: animRect
            property: "visible"
            value: true
        }

        NumberAnimation {
            target: animRect
            property: "y"
            from: -root.height
            to: root.height
        }

        PropertyAction {
            target: animRect
            property: "visible"
            value: false
        }

        NumberAnimation {
            from: root.height
            to: -root.height
            property: "y"
            target: animRect
        }

    }

    layer {
        enabled: true
    }

    Rectangle {
        id: animRect

        z: 1
        color: D.Theme.surface
        width: parent.width - D.General.radius * 3
        height: parent.height * 2
        visible: false

        anchors {
            horizontalCenter: parent.horizontalCenter
        }

        Behavior on y {
            NumberAnimation {
                duration: D.General.anim.dur
            }

        }

    }

    Loader {
        //id: loader

        active: !root.none //item.visible
        sourceComponent: root.screen
        width: root.base + D.General.radius * 3

        anchors {
            //fill: parent

            bottomMargin: D.General.radius + 5
            leftMargin: D.General.radius
            //rightMargin: D.General.radius
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }

        Component {
            id: network

            Network {
            }

        }

        Component {
            id: bt

            Bluetooth {
            }

        }

    }

    Loader {
        width: root.extra - D.General.radius
        sourceComponent: D.Networking.expand ? networks : null

        //id: verboseLoader
        anchors {
            right: parent.right
            rightMargin: D.General.radius * 2
            bottomMargin: D.General.radius
            top: parent.top
            bottom: parent.bottom
        }

        Component {
            id: networks

            Networks {
                id: networksVerbose

                model: D.Networking.networks
                Component.onCompleted: verboseAnim.start()

                ParallelAnimation {
                    id: verboseAnim

                    OpacityAnimator {
                        target: networksVerbose
                        duration: D.General.anim.durLong
                        to: 1
                        from: 0
                    }

                }

            }

        }

    }

    ShapePath {
        id: path

        property int r: D.General.radius

        fillColor: D.Theme.surface
        strokeWidth: -1
        startX: 0
        startY: 0

        PathArc {
            radiusX: path.r
            radiusY: path.r
            x: path.r
            y: path.r
        }

        PathLine {
            x: path.r
            y: root.height - path.r
        }

        PathArc {
            direction: PathArc.Counterclockwise
            x: path.r * 2
            y: root.height
            radiusX: path.r
            radiusY: path.r
        }

        PathLine {
            y: root.height
            x: root.width - path.r * 2
        }

        PathArc {
            radiusY: path.r
            y: root.height - path.r
            x: root.width - path.r
            radiusX: path.r
            direction: PathArc.Counterclockwise
        }

        PathLine {
            x: root.width - path.r
            y: path.r
        }

        PathArc {
            x: root.width
            y: 0
            radiusX: path.r
            radiusY: path.r
        }

        Behavior on fillColor {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

    Behavior on progress {
        NumberAnimation {
            duration: D.General.anim.dur
            easing: Easing.InOutQuad
        }

    }

    Behavior on width {
        NumberAnimation {
            duration: D.General.anim.dur
            easing: Easing.InOutQuad
        }

    }

}
