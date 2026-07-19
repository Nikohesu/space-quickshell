import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../procesos"

PanelWindow {
    implicitHeight : 200
    implicitWidth : 300
    exclusiveZone : 0
    visible :  Global.batteryPanelStade
    anchors {
        top: true
        right : true
    }
    margins.top : 10
    margins.right: 10
    color : "transparent"

    Rectangle {
        color : "#ff0000"
        anchors.fill : parent 
        radius : 15
        
        ColumnLayout {
            anchors.centerIn : parent
            Text {
                id: icono
                font.family: "Material Symbols Outlined"
                font.pixelSize: 100
                color: "#000000"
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
                font.pixelSize : 40
                text : (Battery.bat.percentage * 100) + "%"

            }
            
        }
    }
}