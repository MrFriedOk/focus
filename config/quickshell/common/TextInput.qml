import qs.data as D
import QtQuick
import Quickshell

TextInput {
    cursorVisible: false
    focus: true
    verticalAlignment: TextInput.AlignVCenter
    color: D.Theme.surfaceOn

    font {
        family: D.General.font.family
        pointSize: 12
        weight: 3000
    }

}
