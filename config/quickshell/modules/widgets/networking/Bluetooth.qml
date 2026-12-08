import Quickshell
import QtQuick
import Quickshell.Bluetooth
import qs.common as C
import qs.data as D

C.NetworkingWidget {
    icon: "BT"
    colorOn: D.Theme.tertiaryContainerOn
    colorBase: D.Theme.tertiaryContainer
    onClick: D.Networking.switchScreen(D.Networking.Screen.Bluetooth)
}
