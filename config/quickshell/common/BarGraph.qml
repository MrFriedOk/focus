import Quickshell
import QtQuick
import qs.data as D
import qs.common as C

Item {
    required property real used
    required property real total
    required property string icon

    Component.onCompleted: console.log(icon)
}
