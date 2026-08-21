import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../procesos"

PanelWindow {
    implicitHeight : 280
    implicitWidth : 325
    exclusiveZone : 0
    visible : Global.batteryPanelStade
    anchors {
        top: true
        right : true
    }
    margins.top : Styles.marginTop
    margins.right: Styles.marginRight
    color : "transparent"

    Rectangle {
        color : Styles.primaryColor
        border.width : 2
        border.color : Styles.borderColorDark
        anchors.fill : parent 
        radius : 15
        
        MouseArea {
            anchors.fill : parent
            hoverEnabled : true
            onExited : Global.batteryPanelStade = false
        }
        ColumnLayout {
            anchors.centerIn : parent
            implicitWidth : parent.width *0.8
            spacing : 45
            ColumnLayout {
                spacing : -25
                anchors.horizontalCenter : parent.horizontalCenter
                Text {
                id: icono
                font.family: "Material Symbols Outlined"
                font.pixelSize: 100 
                color: "white"
                text: {
                    if (Battery.bat.state === UPowerDeviceState.Charging) return "battery_android_frame_bolt"
                    if (Battery.bat.percentage > 0.8) return "battery_android_frame_full"
                    if (Battery.bat.percentage > 0.6) return "battery_android_frame_5"
                    if (Battery.bat.percentage > 0.5) return "battery_android_frame_4"
                    if (Battery.bat.percentage > 0.4) return "battery_android_frame_3"
                    if (Battery.bat.percentage > 0.3) return "battery_android_frame_2"
                    if (Battery.bat.percentage > 0.2) return "battery_android_frame_1"
                    if (Battery.bat.percentage > 0.05) return "battery_android_0"
                    return "electric_bolt"
                }
            }
            Text {
                id : "texto"
                font.family : "Sergamon"
                font.pixelSize : 25
                color : "white"
                text : (Battery.bat.percentage * 100) + "%"
                anchors.horizontalCenter : parent.horizontalCenter
                

            }

            }
            
            RowLayout {
                implicitHeight : parent.height *0.3
                implicitWidth : parent.width
                Rectangle {
                    Layout.fillWidth : true
                    Layout.fillHeight : true
                    radius : 15
                    color : Styles.secondaryColor
                    border.width : 2
                    border.color : Styles.borderColorLight
                }
                Rectangle {
                    Layout.fillWidth : true
                    Layout.fillHeight : true
                    radius : 15
                    color : Styles.secondaryColor
                    border.width : 2
                    border.color : Styles.borderColorLight
                }
                Rectangle {
                    Layout.fillWidth : true
                    Layout.fillHeight : true
                    radius : 15
                    color : Styles.secondaryColor
                    border.width : 2
                    border.color : Styles.borderColorLight
                }
            }
            
        }
    }
}