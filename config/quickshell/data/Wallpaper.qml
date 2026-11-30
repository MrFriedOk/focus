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
    //property alias folders: folder
    property alias path: json.wallpaperDir
    property string home: Quickshell.env("HOME") + "/" //StandardPaths.writableLocation(StandardPaths.HomeLocation) a url, annoying

    function toggle() {
        active = !active;
        console.log(root.path);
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
