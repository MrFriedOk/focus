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

                onSubmit: context.submit()

                PamContext {
                    id: context

                    property string password: ""

                    function submit() {
                        if (context.active || surface.text === "")
                            return ;

                        context.password = surface.text;
                        surface.text = "";
                        surface.clear();
                        context.start();
                    }

                    onResponseRequiredChanged: {
                        if (responseRequired)
                            respond(context.password);

                        surface.clear();
                        surface.text = "";
                        context.password = "";
                    }
                    configDirectory: Quickshell.shellPath("data/pam")
                    config: "login.conf"
                    onCompleted: (result) => {
                        if (result === PamResult.Success) {
                            D.Lock.unlock();
                            D.Lock.failed = true;
                            context.password = "";
                            surface.text = "";
                            surface.clear();
                            console.log(context.password, surface.text);
                        } else {
                            context.password = "";
                            surface.text = "";
                            surface.clear();
                            D.Lock.failed = true;
                        }
                    }
                }

            }

        }

    }

}
