pragma Singleton
import Quickshell
import QtQuick

Singleton {
    function clamp(min: int, max: int) : int {
        const product = Math.min(Math.max(max, min), max);
        return product;
    }

}
