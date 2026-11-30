//import QtCore

pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel
import Quickshell.Io

Singleton {
    id: root

    property bool active: false
    property string curWallpaper: ""
    property alias folders: folder
    property string home: Quickshell.env("HOME") //StandardPaths.writableLocation(StandardPaths.HomeLocation) a url, annoying

    function toggle() {
        active = !active;
    }

    FolderListModel {
        id: folder

        showDirs: false
        rootFolder: root.home + "Wallpapers"
        nameFilters: ["*.png", "*.jpg"]
    }

    FileView {
        path: Quickshell.shellPath("data/config.json")
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        JsonAdapter {
        }

    }

}
