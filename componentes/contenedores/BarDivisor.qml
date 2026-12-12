import Quickshell
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../../procesos"

Rectangle {
    default property alias contenedores: row.data
    id : divisor
    height : parent.height * 0.75
    implicitWidth : row.implicitWidth + 40
    border.width: 1
    border.color : Theme.borderColorLight
    anchors.leftMargin : 8
    anchors.rightMargin : 8
    radius : 6
    color: Theme.secondaryColor


    RowLayout {
        id : row
        anchors.centerIn : parent
        
    }
}