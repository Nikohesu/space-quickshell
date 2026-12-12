pragma Singleton

import Quickshell.Services.UPower
import Quickshell
import QtQuick


Singleton {
    id : root 
    readonly property var bat : UPower.displayDevice

}