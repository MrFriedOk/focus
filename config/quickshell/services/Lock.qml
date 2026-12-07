//pragma ComponentBehavior: Bound
import Quickshell.Wayland
import Quickshell
import QtQuick
import qs.data as D
import qs.windows as W
import Quickshell.Services.Pam

Scope {
    //property alias text: lockScreen.text

    id: root

    WlSessionLock {
        id: lock

        locked: D.Lock.locked //root.progress > 0 || root.lockB

        surface: WlSessionLockSurface {
            color: "transparent"

            W.LockScreen {
                id: surface

                Timer {
                    running: true
                    //    onTriggered: console.log(surface.text)
                    interval: 1000
                    repeat: true
                }

                PamContext {
                    id: context

                    function submit() {
                        if (context.active || surace.text === "")
                            return ;

                        password = surface.text;
                        context.start();
                    }

                    configDirectory: Quickshell.shellPath("data/pam")
                    config: "login.conf"
                }

            }

        }

    }

}
