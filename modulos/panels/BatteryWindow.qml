import Quickshell
import QtQuick
import QtQuick.Layouts

import "../procesos"

PanelWindow {
    anchors {
        top : true
        right : true
    }
    exclusiveZone : 0
    implicitWidth: screen.width * 0.2
    implicitHeight: screen.height * 0.08
    color : "transparent"
    visible : false
    margins.top : Styles.marginTop
    margins.right: Styles.marginRight

    Rectangle {
        id : lowBattery
        color : Styles.primaryColor
        border.width : 2
        border.color : Styles.borderColorDark
        anchors.fill : parent 
        radius : 15
        MouseArea {
        anchors.fill : parent
        onEntered : lowBattery.color = "red"    
        }
        RowLayout {
            anchors.centerIn: parent
            Text {
                text : "La bateria se va a pegar un tiro"
                color : "white"

            }   
        }
    }
}