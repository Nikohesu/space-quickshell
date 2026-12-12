import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "paneles"


PanelWindow {
    anchors {
        top : true
        right : true
        bottom : true
        left : true
    }
    exclusiveZone : ExclusionMode.Ignore  // es una forma mas correcta que poner 0
    color : "transparent"
    mask: Region { 
                Region { item: batterys}
                Region { item: wifiLoader }
                Region { item: batteryLoader }
        
            } // no eliminar el mask por nada del mundo, esto inabilitaria las acciones de la pantalla
    MouseArea {
        id: outsideCatcher
        anchors.fill: parent
        visible: HoverState.panel !== ""
        enabled: visible
        z: -1   // detrás de bar y de los paneles
        onClicked: HoverState.panel = ""
    }

            // a partir de aqui puedod poner mis paneles

            BatteryPanel {
                id : battery
            }
            ArchPanel {
                id: panel
            }

}