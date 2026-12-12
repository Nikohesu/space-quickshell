

import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import "../../procesos"
import "panelsComponents"

Rectangle {
    implicitHeight : 560
    implicitWidth : 350
    anchors.right : parent.right
    visible : Global.archPanelStade
    enabled : false
    radius : 15
    anchors.topMargin : Theme.marginTop
    anchors.rightMargin : Theme.marginRight
    color : Theme.primaryColor
    border.width : 2
    border.color : Theme.borderColorDark
    
}