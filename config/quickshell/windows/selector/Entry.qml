import qs.data as D
import Quickshell
import QtQuick
import qs.common as C

Rectangle {
    //width: 1

    id: delegateRoot

    //required property string fileName
    //required property url fileUrl
    required property var modelData
    readonly property string path: modelData.path
    readonly property string thumbnail: modelData.thumb
    readonly property string name: modelData.name

    width: 888
    height: 500
    scale: PathView.scale
    //opacity: PathView.opacity
    z: PathView.z
    color: PathView.isCurrentItem ? D.Theme.primary : D.Theme.surfaceVar

    anchors {
        //centerIn: parent
        //    top: parent.top
        //    bottom: parent.bottom
        //horizontalCenter: parent.horizontalCenter
        //verticalCenter: parent.verticalCenter

    }

    Image {
        id: image

        source: delegateRoot.thumbnail
        fillMode: Image.PreserveAspectFit

        sourceSize {
            width: delegateRoot.width
            height: delegateRoot.height
        }
        //delegateRoot.fileUrl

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
        color: PathView.isCurrentItem ? D.Theme.primaryOn : D.Theme.surfaceVarOn
        text: delegateRoot.name
        horizontalAlignment: Text.AlignHCenter

        anchors {
            bottom: parent.bottom
            bottomMargin: image.anchors.topMargin / 2
            left: parent.left
            right: parent.right
        }

    }

    Behavior on color {
        ColorAnimation {
            duration: D.General.anim.dur
        }

    }

}
