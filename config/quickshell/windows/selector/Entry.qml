import qs.data as D
import Quickshell
import QtQuick

Component {
    id: root

    Row {
        required property url icon

        Image {
            source: root.icon
        }

    }

}
