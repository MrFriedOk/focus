import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.data as D
import qs.common as C
import "networking"

Shape {
    id: root

    property var screen: switch (D.Networking.screenEnum) {
    case 0:
        bt;
    }
    property real progress: 0 //!D.Networking.none ? 1 : 0

    height: 200 * progress
    width: 500

    Timer {
        running: true
        interval: 250
        onTriggered: D.Networking.nullify()
    }

    Rectangle {
        color: "transparent"
        anchors.fill: parent
    }

    Loader {
        id: loader

        active: item.visible
        sourceComponent: root.screen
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
