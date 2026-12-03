import QtQuick
import Quickshell
import qs.common as C
import qs.data as D

C.Gauge {
	visible: D.Upower.isBat
	id: root
	property list<string> texts: ["bat: " + (D.Upower.progress * 100).toFixed(0) + "%"]
	property string curText: texts[0]
text: curText
	

    width: 100
    progress: D.Upower.progress
//    lowCol: {
//        if (progress > 0.6)
//            return D.Theme.tertiary;
//
//        if (progress < 0.3)
//           return D.Theme.error;
 //   }
//    highCol: {
//        if (progress > 0.6)
//            return D.Theme.secondary;
//
//        if (progress < 0.3)
//            return D.Theme.error;
//    }



    anchors {
        top: parent.top
        bottom: parent.bottom
        margins: 2
    }

}
