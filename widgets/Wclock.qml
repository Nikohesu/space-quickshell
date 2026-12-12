// ClockWidget.qml

//este es un widget de reloj se actualiza por minuto y esta enlazado al proceso time
import QtQuick
import QtQuick.Layouts
import "../procesos"

Text {
  text: Time.time
  verticalAlignment: Text.AlignVCenter
  Layout.alignment: Qt.AlignVCenter 
}