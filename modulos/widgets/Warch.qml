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
        hoverEnabled: true
        onEntered : Global.archPanelStade = !Global.archPanelStade      
    }

    RowLayout {
        id: fila
        anchors.centerIn: parent
        spacing: 6

        Text {
            id: icono
            font.family: "Material Symbols Outlined"
            font.pixelSize: 22
            color: "black"
            text: "architecture"

        }
    }
}