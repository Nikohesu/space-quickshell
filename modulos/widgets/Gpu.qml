// Gpu.qml
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root

    // AMD (amdgpu): /sys/class/drm/card0/device/gpu_busy_percent
    // Para NVIDIA o Intel, revisa las notas del manual (requieren Process en vez de FileView)
    property string gpuBusyPath: "/sys/class/drm/card0/device/gpu_busy_percent"
    property int pollInterval: 2000
    property real usage: 0

    implicitWidth: pill.implicitWidth
    implicitHeight: pill.implicitHeight

    FileView {
        id: gpuFile
        path: root.gpuBusyPath

        onLoaded: {
            const raw = parseInt(text().trim())
            if (!isNaN(raw)) {
                root.usage = raw
            }
        }
    }

    Timer {
        interval: root.pollInterval
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: gpuFile.reload()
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
                text: "\ue333" // gpu (Material Symbols)
                font.family: "Material Symbols Rounded"
                font.pixelSize: 16
                color: root.usage >= 90 ? Theme.dangerColor : Theme.textColor
            }

            Text {
                text: root.usage + "%"
                color: root.usage >= 90 ? Theme.dangerColor : Theme.textColor
                font.pixelSize: 13
            }
        }
    }
}
