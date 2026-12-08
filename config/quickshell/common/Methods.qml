pragma Singletong
import Quickshell

Singleton {
    function clamp(min: int, max: int) : int {
        const product = Math.min(Math.max(max, min), max);
        console.log(product);
    }

}
