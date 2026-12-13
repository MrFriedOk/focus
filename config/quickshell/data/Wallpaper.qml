//import QtCore

pragma Singleton
import Quickshell
import QtQuick
import Qt.labs.folderlistmodel
import Quickshell.Io
import Qt.labs.folderlistmodel

Singleton {
    //FolderListModel {
    //    id: folder
    //    showDirs: false
    //    folder: "file://" + root.path
    //    //rootFolder: folder.folder
    //    nameFilters: ["*.png", "*.jpg", ".jpeg", ".webp", ".bmp"]
    //}

    id: root

    readonly property bool nothing: false
    property bool active: false
    property bool configuring: false
    property alias curWallpaper: json.curWallpaper
    //property alias folders: folder
    property var folders: null
    property alias path: json.wallpaperDir
    property var errors: null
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

        command: ["./colors", root.curWallpaper]
        workingDirectory: Quickshell.shellPath("data/rust/colors")
    }

    Process {
        id: folder

        running: true
        command: ["./wallpaper", "--path", root.path]
        workingDirectory: Quickshell.shellPath("data/rust/wallpaper/")
        Component.onCompleted: {
            console.log(root.errors);
            console.log(root.folders);
        }

        stdout: SplitParser {
            onRead: (data) => {
                root.folders = JSON.parse(data);
                console.log("done?");
            }
        }

        stderr: SplitParser {
            onRead: (err) => {
                return root.errors = err;
            }
        }

    }

    FileView {
        id: fileView

        path: Quickshell.shellPath("data/json/wallpaper.json")
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        JsonAdapter {
            id: json

            property string custom: "Wallpapers/"
            property string wallpaperDir: root.home + custom
            property string wallpaperName: "reimu8.jpg"
            property string curWallpaper: wallpaperDir + wallpaperName
        }

    }

}
