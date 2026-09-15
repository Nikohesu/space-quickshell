// Bar.qml
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "widgets"
import "procesos" 


Scope {
  Variants {
    model: Quickshell.screens
  }

  PanelWindow {
      required property var modelDatav
      implicitHeight : 45
      anchors {
        top : true
        right: true
        left : true
      }
      color : "transparent"

      Rectangle {
        id : bar
        color: Styles.primaryColor
        anchors.fill : parent
        anchors.margins : 4
        radius : 6
        border.width : 2
        border.color : Styles.borderColorDark

      // Ya NO es un RowLayout, es un Item/contenedor simple.
      // Cada sección se ancla directo al "bar", así son independientes entre sí.

      // Modulo de la izquierda
        Rectangle {
          id : sect1
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          anchors.leftMargin : 8
          height : parent.height * 0.75
          implicitWidth : row1.implicitWidth + 40
          border.width: 1
          border.color : Styles.borderColorLight
          radius : 6
          color: Styles.secondaryColor

          RowLayout {
            id : row1
            anchors.centerIn : parent
            Wtime {}
          }
        }

        // Modulo central
        Rectangle {
          id : sect2
          anchors.centerIn: parent
          height : parent.height * 0.75
          implicitWidth : row2.implicitWidth + 40
          border.width: 1
          border.color : Styles.borderColorLight
          radius : 6
          color: Styles.secondaryColor

          RowLayout {
            id : row2
            anchors.centerIn : parent
            Wnetwork {
              
            }
            Wtem {

            }
            Wcpu{}
            Gpu{}
            Wram{}
          }
        }

        // Modulo de la derecha
        Rectangle {
          id : sect3
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          anchors.rightMargin : 8
          height : parent.height * 0.75
          implicitWidth : row3.implicitWidth * 1.3
          border.width: 1
          border.color : Styles.borderColorLight
          radius : 6
          color: Styles.secondaryColor

          RowLayout {
            id : row3
            anchors.centerIn : parent
            spacing : -10
            Wbattery {}
            Warch {}
          }
        }
      }
  }
}