// ClockWidget.qml
import QtQuick
import QtQuick.Layouts
import "../procesos"

Text {
  // we no longer need time as an input

  // directly access the time property from the Time singleton
  text: Time.time
  verticalAlignment: Text.AlignVCenter
  Layout.alignment: Qt.AlignVCenter 
}