pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel

Singleton {
    property bool active: false
    property string curWallpaper: ""
    property alias folders: folder

    function toggle() {
        active = !active;
    }

    FolderListModel {
        id: folder

        showDirs: false
        rootFolder: "~/Wallpapers"
        nameFilters: ["*.png", "*.jpg"]
    }

}
