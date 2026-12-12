import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

import "../widgets"
import "../procesos"
import "contenedores"


Scope {
    /*variant por si se quiere multiplicar en varias pantallas*/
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
        color: Theme.primaryColor
        anchors.fill : parent
        anchors.margins : 4
        radius : 6
        border.width : 2
        border.color : Theme.borderColorDark

        BarDivisor {
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          Wclock {

          }

        }
        BarDivisor {
          anchors.centerIn: parent
          
        }
        BarDivisor {
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter

          Wbattery {

          }

          Warch{

          }
          Cpu {

          }
          Ram {

          }
          Gpu {
            
          }
          PowerButtons {
            
          }


            
        }
        
      }
    }
}
