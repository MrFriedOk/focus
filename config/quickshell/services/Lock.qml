//pragma ComponentBehavior: Bound
import Quickshell.Wayland
import Quickshell
import QtQuick
import qs.data as D
import qs.windows as W
import Quickshell.Services.Pam

Scope {
    //property alias text: lockScreen.text

    PanelWindow {
        id: root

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

            property int hScale: 2
            readonly property int dihference: (hScale - scale)

            width: root.width
            height: root.height * hScale
            z: 1
            rotation: 35
            scale: 2
            x: root.width * scale
            y: -root.height
            color: D.Theme.primary
            states: [
                State {
                    name: "in"
                    when: D.Lock.progress > 0 //D.Lock.lockedChanged

                    PropertyChanges {
                        animated {
                            x: -root.width // * animated.scale
                            y: root.height * animated.dihference
                        }

                    }

                },
                State {
                    name: "out"
                    when: D.Lock.exitAnim.runningChanged

                    PropertyChanges {
                        animated {
                            x: root.width * animated.scale
                            y: -root.height * animated.scale
                        }

                    }

                }
            ]
            transitions: [
                Transition {
                    from: ""
                    to: "in"

                    ParallelAnimation {
                        NumberAnimation {
                            properties: "x,y"
                            duration: 800
                            easing: Easing.InOutQuad
                        }

                    }

                },
                Transition {
                    from: "in"
                    to: "out"

                    ParallelAnimation {
                        NumberAnimation {
                            properties: "x,y"
                            duration: 800
                            easing: Easing.InOutQuad
                        }

                    }

                }
            ]

            Rectangle {
                height: parent.height * 0.67
                color: D.Theme.secondary

                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                }

                Rectangle {
                    height: parent.height * 33
                    color: D.Theme.secondary

                    anchors {
                        left: parent.left
                        right: parent.right
                    }

                }

            }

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
