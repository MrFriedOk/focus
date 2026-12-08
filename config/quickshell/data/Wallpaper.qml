//import QtCore

pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel
import Quickshell.Io
import Qt.labs.folderlistmodel

Singleton {
    id: root

    property bool active: false
    property alias curWallpaper: json.curWallpaper
    property alias folders: folder
    property alias path: json.wallpaperDir
    property string home: Quickshell.env("HOME") + "/" //StandardPaths.writableLocation(StandardPaths.HomeLocation) a url, annoying

    function toggle() {
        active = !active;
    }

    function change_wallpaper(name: string) : string {
        //if (curWallpaper + name)
        json.wallpaperName = name;
        colorChange.running = true;
    }

    //console.log(folder.rootFolder);
    Process {
        id: colorChange

        command: [Quickshell.shellPath("data/rust/colors/colors"), root.curWallpaper]
        onExited: (code, statuss) => {
            return console.log(code, statuss);
        }

        stderr: SplitParser {
            onRead: (data) => {
                return console.log(data);
            }
        }

    }

    FolderListModel {
        id: folder

        showDirs: false
        folder: "file://" + root.path
        //rootFolder: folder.folder
        nameFilters: ["*.png", "*.jpg", ".jpeg", ".webp", ".bmp"]
    }

    FileView {
        id: fileView

        path: Quickshell.shellPath("data/json/wallpaper.json")
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        JsonAdapter {
            id: json

            property string wallpaperDir: root.home + "Wallpapers/"
            property string wallpaperName: "reimu8.jpg"
            property string curWallpaper: wallpaperDir + wallpaperName
        }

    }

}
