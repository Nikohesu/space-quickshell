import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../procesos"

Rectangle {
    id: root
    implicitWidth: fila.implicitWidth + 16
    implicitHeight: fila.implicitHeight + 8
    color : "transparent"

    MouseArea {
        anchors.fill : parent
        hoverEnabled : true 
        onEntered : Global.batteryPanelStade = true
        
        //onExited : Global.batteryPanelStade = false
    }

    RowLayout {
        id: fila
        anchors.centerIn: parent
        spacing: 6

        Text {
            id: icono
            font.family: "Material Symbols Outlined"
            font.pixelSize: 22
            color: {
                if (Battery.bat.percentage < 0.15) return "#ff0500"
                if (Battery.bat.state === UPowerDeviceState.Charging) return "#19ad00"
                return "#000000"
            }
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
    }
}