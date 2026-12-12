import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../../procesos"
import "panelsComponents"

Rectangle {
    implicitHeight : 280
    implicitWidth : 350
    visible : Global.batteryPanelStade
    enabled : Global.batteryPanelStade
    anchors.right : parent.right
    radius : 15
    anchors.topMargin : Theme.marginTop
    anchors.rightMargin : Theme.marginRight
    color : Theme.primaryColor
    border.width : 2
    border.color : Theme.borderColorDark
    
    ColumnLayout {
        anchors.centerIn : parent
        implicitWidth : parent.width *0.8
        spacing : 45
        ColumnLayout {
            // este column contiene el simbolo del nivel de baterias mas un texto que indica la cantidad exacta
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
                text : Math.round((Battery.bat.percentage * 100)) + "%"
                anchors.horizontalCenter : parent.horizontalCenter
                

            }
        }

        
    }
}