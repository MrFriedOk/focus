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

    height: 200 * progress
    width: (500 + padding) + (D.Networking.expand ? 300 : 0)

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
        width: parent.width
        height: parent.height - D.General.radius
        visible: false

        layer {
            enabled: true
        }

        Behavior on y {
            NumberAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

    Loader {
        id: loader

        active: !root.none //item.visible
        sourceComponent: root.screen

        anchors {
            bottomMargin: D.General.radius + 5
            leftMargin: D.General.radius
            rightMargin: D.General.radius
            fill: parent
        }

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
