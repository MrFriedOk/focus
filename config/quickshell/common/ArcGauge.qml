import QtQuick
import Quickshell
import qs.data as D

Item {
    id: root

    required property int total
    required property int used
    required property string icon

    function arcPoint(radius: int, x: int, y: int, model: int) : list {
    }

    width: 100
    height: 100

    Rectangle {
        anchors.fill: parent
    }

    Repeater {
        id: repeater

        model: 30

        delegate: Rectangle {
            required property int index

						property list<int> point: arcPoint((root.height/2),(root.width/2),repeater.model)

            x: root.arcPoint()
            y: root.arcPoint()
        }

    }

}
