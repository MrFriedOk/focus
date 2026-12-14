import Quickshell
import QtQuick
import QtQuick.Shapes
import qs.common as C
import qs.data as D

C.Dragable {
    id: clock

    readonly property string mins: String(D.Time.mins).padStart(2, "0")
    readonly property string hrs: String(D.Time.hrs).padStart(2, "0")
    readonly property int padding: 10

    store: D.Moving.clock //where the Dragable access info
    implicitWidth: 200 //+ (progress * 8) //shape.width
    implicitHeight: col.content //+ (progress * 8) //shape.height

    Shape {
        id: shape

        width: Math.round((parent.width + (clock.progress * 8)) / 2) * 2
        height: Math.round((parent.height + (clock.progress * 8)) / 2) * 2

        anchors {
            centerIn: parent
        }

        //width: col.width + clock.padding + (clock.progress * 100)
        //height: col.implicitHeight + clock.padding
        ShapePath {
            id: path

            strokeWidth: -1
            fillColor: D.Theme.primaryContainer
            startX: 0
            startY: 0

            PathLine {
                x: path.startX
                y: path.startY
            }

            PathLine {
                x: shape.width
                y: path.startY
            }

            PathLine {
                x: shape.width
                y: shape.height
            }

            PathLine {
                x: path.startX
                y: shape.height
            }

            Behavior on fillColor {
                ColorAnimation {
                    duration: D.General.anim.durLong
                }

            }

        }

    }

    Column {
        id: col

        readonly property int content: hrsTxt.implicitHeight + minsTxt.implicitHeight
        readonly property color color: D.Theme.primaryContainerOn

        //width: content
        anchors {
            fill: parent
        }

        C.Text {
            id: hrsTxt

            horizontalAlignment: Text.AlignHCenter
            //top, hours
            text: clock.hrs
            color: col.color

            anchors {
                left: parent.left
                right: parent.right
            }

            font {
                family: D.General.font.family
                pointSize: 96
                bold: true
            }

        }

        C.Text {
            id: minsTxt

            horizontalAlignment: Text.AlignHCenter
            //bottom, mins
            text: clock.mins
            color: col.color

            anchors {
                left: parent.left
                right: parent.right
            }

            font {
                family: D.General.font.family
                pointSize: 96
                bold: true
            }

        }

        anchors {
            fill: parent
        }

    }

}
