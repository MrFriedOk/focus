import qs.data as D
import Quickshell
import QtQuick

Rectangle {
    //required property url icon

    id: root

    required property string fileName
    required property url fileUrl

    Image {
        source: root.fileUrl

        anchors {
            fill: parent
        }

    }

}
