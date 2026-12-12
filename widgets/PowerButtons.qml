import QtQuick
import Quickshell.Io

Row {
    id: root
    spacing: 10

    // Ajusta estos valores a tu Theme.qml
    property string iconFont: "Material Symbols Rounded"
    property int iconSize: 18
    property color normalColor: "#cdd6f4"
    property color rebootHover: "#89b4fa"
    property color powerHover: "#f38ba8"

    Process { id: rebootProc;   command: ["systemctl", "reboot"] }
    Process { id: poweroffProc; command: ["systemctl", "poweroff"] }

    component IconButton: Item {
        id: btn
        property string glyph
        property color hoverColor
        signal clicked()

        implicitWidth: root.iconSize + 6
        implicitHeight: root.iconSize + 6

        Text {
            anchors.centerIn: parent
            text: btn.glyph
            font.family: root.iconFont
            font.pixelSize: root.iconSize
            color: area.containsMouse ? btn.hoverColor : root.normalColor
            scale: area.pressed ? 0.85 : (area.containsMouse ? 1.15 : 1.0)

            Behavior on color { ColorAnimation { duration: 150 } }
            Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
        }

        MouseArea {
            id: area
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: btn.clicked()
        }
    }

    IconButton {
        glyph: "\uf053"          // restart_alt
        hoverColor: root.rebootHover
        onClicked: rebootProc.running = true
    }

    IconButton {
        glyph: "\ue8ac"          // power_settings_new
        hoverColor: root.powerHover
        onClicked: poweroffProc.running = true
    }
}