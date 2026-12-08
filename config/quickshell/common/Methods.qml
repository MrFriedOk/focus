pragma Singleton
import Quickshell
import QtQuick

Singleton {
    function clamp(min: real, max: real) : real {
        const product = Math.min(Math.max(max, min), max);
        return product;
    }

}
