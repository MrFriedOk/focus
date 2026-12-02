import Quickshell
import QtQuick
import qs.data as D

Text {
    clip: true
    horizontalAlignment: Text.AlignHCenter
    color: D.Theme.surfaceOn
    elide: Text.ElideMiddle

    font {
        family: D.General.font.family
        pointSize: 12
    }

    anchors {
        left: parent.left
        right: parent.right
        margins: 10
    }

}
