import Quickshell
import QtQuick
import qs.data as D
import qs.common as C
import Quickshell.Widgets

Rectangle {
    id: root

    readonly property bool filled: ListView.isCurrentItem
    required property var modelData

    //required property int index
    function exec():void {
			D.Desktop.exec(root.modelData.id);
    }
    Component.onCompleted: {
        animation.start();
			}
    color: filled ? D.Theme.primary : "transparent"
    radius: D.General.radius
		height: 50

		Behavior on color {
			ColorAnimation {
				duration: D.General.anim.durLong
			}
		}

    ParallelAnimation {
        id: animation

        PropertyAnimation {
            target: root
            property: "x"
            easing.type: Easing.InOutQuad
            duration: D.General.anim.dur
            from: -2
            to: 0
        }

        PropertyAnimation {
            target: root
            property: "opacity"
            easing.type: Easing.InOutQuad
            duration: D.General.anim.durLong + 10
            from: 0
            to: 1
        }

    }

		Row {
			anchors{
				fill: parent
				margins: 10
				verticalCenter: parent.verticalCenter
			}
        spacing: 10

        IconImage {
            implicitSize: 28
            source: Quickshell.iconPath(root.modelData.icon, true) //root.modelData.icon.startsWith("/") ? "file://" + root.modelData.icon : Quickshell.iconPath(root.modelData.icon, true)
        }

        C.Text {
            //horizontalAlignment: Text.AlignRight

            id: text

            text: root.modelData.name
            verticalAlignment: Text.AlignVCenter

            anchors {
                top: parent.top
                bottom: parent.bottom
							}
							color: root.filled ? D.Theme.primaryOn : D.Theme.surfaceOn

							font {
								pointSize: 14
							}
        }

    }

}
