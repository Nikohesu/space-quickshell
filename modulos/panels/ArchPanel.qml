import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../procesos"

PanelWindow {
    implicitHeight : 600
    implicitWidth : 350
    exclusiveZone : 0
    visible : Global.archPanelStade
    anchors {
        top: true
        right : true
    }
    margins.top : Styles.marginTop
    margins.right: Styles.marginRight
    color : "transparent"
    /*MouseArea {
            anchors.fill : parent
            hoverEnabled : true
            onExited : Global.archPanelStade = false
    }*/

    Rectangle {
        color : Styles.primaryColor
        border.width : 2
        border.color : Styles.borderColorDark
        anchors.fill : parent 
        radius : 15

        
        ColumnLayout {
            anchors.centerIn : parent
            implicitWidth : parent.width *0.8
            spacing : 45
            RowLayout {


            }
            ColumnLayout {

            }
            RowLayout {
                anchors.fill : parent.fill
                Rectangle{
                    implicitHeight : 60
                    implicitWidth : 60
                    radius : 15
                    color: areaPowerOff.containsMouse ? Styles.hoverSecondary : Styles.secondaryColor
                    Text {
                        anchors.centerIn: parent
                        font.family : "Material Symbols Outlined"
                        text: "\ue8ac"  // o el codepoint de Material Symbols que uses, ej. "\ue8ac"
                        color: "black"
                        font.pixelSize: 30
                    }
                    MouseArea {
                        id: areaPowerOff
                        anchors.fill : parent
                        hoverEnabled: true
                        onClicked: shutdownProcess.running = true
                    }
                    Process {
                        id: shutdownProcess
                        command: ["systemctl", "poweroff"]
                        
                    }
                }
                
                Rectangle {
                    implicitHeight : 60
                    implicitWidth : 60
                    radius : 15
                    color: areaRestart.containsMouse ? Styles.hoverSecondary : Styles.secondaryColor
                    Text {
                        anchors.centerIn: parent
                        font.family : "Material Symbols Outlined"
                        text: "\uf053"  // o el codepoint de Material Symbols que uses, ej. "\ue8ac"
                        color: "black"
                        font.pixelSize: 30
                    }
                    MouseArea {
                        id: areaRestart
                        anchors.fill : parent
                        hoverEnabled: true
                        onClicked: restartProcess.running = true
                    }
                    Process {
                        id: restartProcess
                        command: ["systemctl", "reboot"]
                    }

                }
                Rectangle {
                    implicitHeight : 60
                    implicitWidth : 60
                    radius : 15
                    color: areaSuspend.containsMouse ? Styles.hoverSecondary : Styles.secondaryColor

                    Text{
                        font.family : "Material Symbols Outlined"
                        anchors.centerIn: parent
                        text: "\uef44"  // o el codepoint de Material Symbols que uses, ej. "\ue8ac"
                        color: "black"
                        font.pixelSize: 30

                    }
                    MouseArea {
                        id: areaSuspend
                        anchors.fill : parent
                        hoverEnabled: true
                        onClicked: suspendProcess.running = true
                    }
                    Process {
                        id: suspendProcess
                        command: ["systemctl", "suspend"]
                    }
                }
            }

            
        }
    }
}