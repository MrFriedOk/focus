import qs.data as D
import Quickshell
import QtQuick

Row {
    //required property url icon

    id: root

    required property string fileName
    required property url fileUrl

    Image {
        source: root.fileUrl
    }

}
