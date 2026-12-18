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

    PanelWindow {
        //z: 1
        visible: D.Lock.locked || D.Lock.enterAnim.running || D.Lock.exitAnim.running
        color: "transparent"

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        Rectangle {
            //opacity: D.Lock.progress

            id: animated

            z: 1
            rotation: 35
            scale: 1.5
            x: 0 //-1000 //* D.Lock.progress
            y: 0 //1000 //* D.Lock.progress
            color: D.Theme.primary
            states: [
                State {
                    name: "in"
                    when: D.Lock.lockedChanged

                    PropertyChanges {
                        animated {
                            x: 0
                        }

                    }

                }
            ]

            Behavior on x {
                NumberAnimation {
                    duration: D.General.anim.dur
                }

            }

            Behavior on y {
                NumberAnimation {
                    duration: D.General.anim.dur
                }

            }

        }

    }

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
