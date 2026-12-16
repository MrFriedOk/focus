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

        WlrLayershell {
            layer: WlrLayer.Overlay
            keyboardFocus: WlrKeyboardFocus.None
        }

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
            anchors.fill: parent
            rotation: 35
            scale: 1.5
            //x: -1000
            //y: root.width + 1000
            color: D.Theme.primary

            states: State {
                name: "in"
                when: D.Lock.locked

                PropertyChanges {
                    animated {
                        y: 0 //-200
                        x: 0 //root.width + 200
                    }

                }

            }

            transitions: Transition {
                from: ""
                to: "in"
                reversible: true

                ParallelAnimation {
                    NumberAnimation {
                        properties: "x,y"
                        duration: 1000
                        easing.type: Easing.InOutQuad
                    }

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
