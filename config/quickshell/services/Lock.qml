import Quickshell.Wayland
import Quickshell
import QtQuick
import qs.data as D
import qs.windows as W
import Quickshell.Services.Pam

Scope {
    id: root

    property string text: ""

    WlSessionLock {
        id: lock

        locked: D.Lock.locked //root.progress > 0 || root.lockB

        surface: WlSessionLockSurface {
            color: "transparent"

            W.LockScreen {
                text: root.text
            }

        }

    }

    PamContext {
        id: context

        configDirectory: Quickshell.shellPath("data/pam")
        config: "login.conf"
    }

}
