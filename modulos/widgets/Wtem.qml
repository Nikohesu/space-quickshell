// Temperature.qml
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root

    property string thermalZone: "/sys/class/thermal/thermal_zone0/temp"
    property int temperature: 0
    property int pollInterval: 3000

    implicitWidth: pill.implicitWidth
    implicitHeight: pill.implicitHeight

    FileView {
        id: tempFile
        path: root.thermalZone

        onLoaded: {
            const raw = parseInt(text().trim())
            if (!isNaN(raw)) {
                root.temperature = Math.round(raw / 1000)
            }
        }
    }

    Timer {
        interval: root.pollInterval
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: tempFile.reload()
    }

    Rectangle {
        id: pill
        implicitWidth: row.implicitWidth + 16
        implicitHeight: 28
        radius: height / 2
        color: Theme.surfaceColor

        RowLayout {
            id: row
            anchors.centerIn: parent
            spacing: 4

            Text {
                text: "\ue1ff" // device_thermostat (Material Symbols)
                font.family: "Material Symbols Rounded"
                font.pixelSize: 16
                color: root.temperature >= 80 ? Theme.dangerColor : Theme.textColor
            }

            Text {
                text: root.temperature + "°C"
                color: root.temperature >= 80 ? Theme.dangerColor : Theme.textColor
                font.pixelSize: 13
            }
        }
    }
}