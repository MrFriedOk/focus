import QtQuick
import QtQuick.Shapes
import qs.data as D

Shape {
    id: frame

    property real t: D.General.bar.gap
    property real r: D.General.radius

    preferredRendererType: Shape.CurveRenderer

    anchors {
        fill: parent
    }

    ShapePath {
        fillColor: D.Theme.surface
        strokeWidth: -1
        fillRule: ShapePath.OddEvenFill
        startX: 0
        startY: 0

        PathLine {
            x: frame.width
            y: 0
        }

        PathLine {
            x: frame.width
            y: frame.height
        }

        PathLine {
            x: 0
            y: frame.height
        }

        PathLine {
            x: 0
            y: 0
        }

        PathMove {
            x: frame.t + frame.r
            y: frame.t
        }

        // new subpath: the hole
        PathLine {
            x: frame.width - frame.t - frame.r
            y: frame.t
        }

        PathArc {
            x: frame.width - frame.t
            y: frame.t + frame.r
            radiusX: frame.r
            radiusY: frame.r
            direction: PathArc.Clockwise
        }

        PathLine {
            x: frame.width - frame.t
            y: frame.height - frame.t - frame.r
        }

        PathArc {
            x: frame.width - frame.t - frame.r
            y: frame.height - frame.t
            radiusX: frame.r
            radiusY: frame.r
            direction: PathArc.Clockwise
        }

        PathLine {
            x: frame.t + frame.r
            y: frame.height - frame.t
        }

        PathArc {
            x: frame.t
            y: frame.height - frame.t - frame.r
            radiusX: frame.r
            radiusY: frame.r
            direction: PathArc.Clockwise
        }

        PathLine {
            x: frame.t
            y: frame.t + frame.r
        }

        PathArc {
            x: frame.t + frame.r
            y: frame.t
            radiusX: frame.r
            radiusY: frame.r
            direction: PathArc.Clockwise
        }

        Behavior on fillColor {
            ColorAnimation {
                duration: D.General.anim.durLong
            }

        }

    }

}
