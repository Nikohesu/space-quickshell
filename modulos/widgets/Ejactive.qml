import Quickshell
import QtQuick
import QtQuick.Layouts
import "../procesos"

Rectangle {
    color : "#ff0000"
    id : "div"
    implicitHeight : text.implicitHeight
    implicitWidth : text.implicitWidth

    Text {
        id : "text"
        text:"prueba de hover y active" + Global.batteryPanelStade
    }
    MouseArea {
        anchors.fill : parent
        onClicked: {
            div.color = '#a6ff00';
            Global.pvPanelStade = !Global.pvPanelStade;

             }
        hoverEnabled : true
        onEntered : div.color = '#f700ff'
        onExited : div.color = "#ff0000"
    }
}