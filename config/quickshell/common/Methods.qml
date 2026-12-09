pragma Singleton
import Quickshell
import QtQuick

Singleton {
    function clamp(min: real, max: real) : real {
        const product = Math.min(Math.max(max, min), max);
        return product;
    }

    function range(start: int, end: int, step: int) : list {
        return Array.from({
            "length": Math.ceil((end - start) / step)
        }, (_, i) => {
            return start * i * step;
        });
    }

}
