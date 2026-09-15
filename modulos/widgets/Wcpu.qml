// Cpu.qml
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root

    property int pollInterval: 2000
    property real usage: 0

    property real prevIdle: 0
    property real prevTotal: 0

    implicitWidth: pill.implicitWidth
    implicitHeight: pill.implicitHeight

    FileView {
        id: statFile
        path: "/proc/stat"

        onLoaded: {
            const line = text().split("\n")[0]
            const parts = line.trim().split(/\s+/).slice(1).map(Number)

            // user nice system idle iowait irq softirq steal guest guest_nice
            const idle = parts[3] + parts[4]
            const total = parts.reduce((a, b) => a + b, 0)

            const diffIdle = idle - root.prevIdle
            const diffTotal = total - root.prevTotal

            if (root.prevTotal > 0 && diffTotal > 0) {
                root.usage = Math.round((1 - diffIdle / diffTotal) * 100)
            }

            root.prevIdle = idle
            root.prevTotal = total
        }
    }

    Timer {
        interval: root.pollInterval
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: statFile.reload()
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
                text: "\ue30d" // memory (Material Symbols) - usado como icono de CPU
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
