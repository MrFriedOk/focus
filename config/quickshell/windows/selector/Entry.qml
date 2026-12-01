import qs.data as D
import Quickshell
import QtQuick
import qs.common as C

Rectangle {
    id: delegateRoot

    //required property string fileName
    //required property url fileUrl
    required property var modelData

    width: 888
    height: 500
    //width: 1
    scale: PathView.scale
    //opacity: PathView.opacity
    z: PathView.z
    color: PathView.isCurrentItem ? D.Theme.surfaceVar : D.Theme.primary

    anchors {
        //centerIn: parent
        //    top: parent.top
        //    bottom: parent.bottom
        //horizontalCenter: parent.horizontalCenter
        //verticalCenter: parent.verticalCenter

    }

    Image {
        source: delegateRoot.modelData.fileUrl //delegateRoot.fileUrl

        anchors {
            //margins: 5
            fill: parent
            bottomMargin: 20
            topMargin: 5
            rightMargin: 5
            leftMargin: 5
        }

    }

    C.Text {
        color: PathView.isCurrentItem ? D.Theme.surfaceVarOn : D.Theme.primaryOn
        text: delegateRoot.modelData.fileName
        horizontalAlignment: Text.AlignHCenter

        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

    }

}
