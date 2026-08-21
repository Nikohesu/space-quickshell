import Quickshell
import QtQuick
import "../procesos"
import Quickshell.Networking

Text {
    text: {
        // Recorremos los dispositivos de red buscando alguno conectado
        for (var i = 1; i < Networking.devices.length; i++) {
            if (Networking.devices[i].connected) {
                return "Conectado";
            }
        }
        return "Sin conexión";
    }
    color: "white"
}