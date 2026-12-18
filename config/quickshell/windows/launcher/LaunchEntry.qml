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
    //function exec():void {
    //		const entry = DesktopEntries.byId(root.modelData.id);
    //		entry.execute();
    //}
    Component.onCompleted: {
        animation.start();
        if (filled)
            console.log("filled");

    }
    color: filled ? D.Theme.primary : "transparent"
    radius: D.General.radius
    height: 50

    Rectangle {
        anchors.fill: parent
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
        spacing: 5

        IconImage {
            implicitSize: 32
            source: Quickshell.iconPath(root.modelData.icon, true) //root.modelData.icon.startsWith("/") ? "file://" + root.modelData.icon : Quickshell.iconPath(root.modelData.icon, true)
        }

        C.Text {
            //horizontalAlignment: Text.AlignRight

            text: root.modelData.name
            verticalAlignment: Text.AlignVCenter

            anchors {
                top: parent.top
                bottom: parent.bottom
            }

        }

    }

}
