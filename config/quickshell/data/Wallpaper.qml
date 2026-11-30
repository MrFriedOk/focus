//import QtCore

pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel
import Quickshell.Io
import Qt.labs.folderlistmodel

Singleton {
    //console.log(root.path);

    id: root

    property bool active: false
    property string curWallpaper: ""
    property alias folders: folder
    property alias path: json.wallpaperDir
    property string home: Quickshell.env("HOME") + "/" //StandardPaths.writableLocation(StandardPaths.HomeLocation) a url, annoying

    function toggle() {
        active = !active;
    }

    FolderListModel {
        id: folder

        showDirs: false
        rootFolder: "file//" + root.path
        nameFilters: ["*.png", "*.jpg"]
    }

    FileView {
        id: fileView

        path: Quickshell.shellPath("data/config.json")
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        JsonAdapter {
            id: json

            property string wallpaperDir: root.home + "Wallpapers"
        }

    }

}
