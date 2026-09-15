// Ram.qml
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root

    property int pollInterval: 3000
    property real usage: 0
    property real usedGb: 0
    property real totalGb: 0

    implicitWidth: pill.implicitWidth
    implicitHeight: pill.implicitHeight

    FileView {
        id: memFile
        path: "/proc/meminfo"

        onLoaded: {
            const lines = text().split("\n")
            let total = 0
            let available = 0

            for (const line of lines) {
                if (line.startsWith("MemTotal:")) {
                    total = parseInt(line.split(/\s+/)[1])
                } else if (line.startsWith("MemAvailable:")) {
                    available = parseInt(line.split(/\s+/)[1])
                }
            }

            if (total > 0) {
                root.usage = Math.round((1 - available / total) * 100)
                root.totalGb = (total / 1048576).toFixed(1)
                root.usedGb = ((total - available) / 1048576).toFixed(1)
            }
        }
    }

    Timer {
        interval: root.pollInterval
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: memFile.reload()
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
                text: "\uf1c0" // ram (Material Symbols)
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
