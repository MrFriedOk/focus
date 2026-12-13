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

    height: 200 * progress
    width: 500

    layer {
        enabled: true

        effect: MultiEffect {
        }

    }

    Timer {
        //onTriggered: D.Networking.nullify()

        running: true
        interval: 250
    }

    Rectangle {
        color: "transparent"
        anchors.fill: parent
    }

    Loader {
        id: loader

        active: !root.none //item.visible
        sourceComponent: root.screen
    }

    Component {
        Network {
            id: network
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
        startX: -r
        startY: 0

        PathArc {
            radiusX: path.r
            radiusY: path.r
            x: 0
            y: path.r
        }

        PathLine {
            x: 0
            y: root.height - path.r
        }

        PathArc {
            direction: PathArc.Counterclockwise
            x: path.r
            y: root.height
            radiusX: path.r
            radiusY: path.r
        }

        PathLine {
            y: root.height
            x: root.width - path.r
        }

        PathArc {
            y: root.height - path.r
            x: root.width
            radiusX: path.r
            direction: PathArc.Counterclockwise
            radiusY: path.r
        }

        PathLine {
            x: root.width
            y: path.r
        }

        PathArc {
            x: root.width + path.r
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

}
