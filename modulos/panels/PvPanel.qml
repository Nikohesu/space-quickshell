import Quickshell
import QtQuick
import "../procesos"

PanelWindow {
    implicitHeight : 200
    implicitWidth : 300
    exclusiveZone : 0
    visible :  Global.pvPanelStade 
    anchors {
        top: true
    }
    color : "#ff0000"
    Text {
        text : "hola" + "adios" + Global.pvPanelStade
    }
}