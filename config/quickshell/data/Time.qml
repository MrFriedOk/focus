pragma Singleton
import Quickshell
import QtQuick

Singleton {
    readonly property int mins: clock.minutes
    readonly property int hrs: clock.hours
    readonly property string date: Qt.formatDate(clock.date, "yyyy-MM-dd")

    SystemClock {
        id: clock

        precision: SystemClock.Minutes
    }

}
