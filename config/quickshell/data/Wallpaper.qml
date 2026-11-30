pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel
import QtCore

Singleton {
    id: root

    property bool active: false
    property string curWallpaper: ""
    property alias folders: folder
    property url home: StandardPaths.HomeLocation

    function toggle() {
        active = !active;
    }

    FolderListModel {
        id: folder

        showDirs: false
        rootFolder: root.home + "Wallapapers"
        nameFilters: ["*.png", "*.jpg"]
    }

}
