import qs.common as C
import qs.data as D
import Quickshell
import QtQuick

C.NetworkingWidget {
    icon: "N"
    colorOn: D.Theme.tertiaryContainerOn
    colorBase: D.Theme.tertiaryContainer
    onClick: D.Networking.toggle("networkPanel")
}
