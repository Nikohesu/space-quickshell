pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Networking

Singleton {
    readonly property var networkStade : ConnectionState.toString(true)
}