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
      implicitHeight : 40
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
      
        RowLayout {
          //panel 1
          implicitHeight : parent.height * 0.75
          implicitWidth : parent.width
          anchors.centerIn : parent

          Rectangle {
            Layout.fillHeight : true
            Layout.fillWidth : true
            RowLayout{
              implicitHeight : parent.height
              implicitWidth : parent.width
              Rectangle {
                id : sect1
                Layout.minimumWidth : 20
                Layout.fillHeight : true
                Layout.alignment: Qt.AlignLeft
                Layout.leftMargin : 8
                Layout.rightMargin : 8
                implicitWidth : row1.implicitWidth +40
                border.width: 1
                border.color : Styles.borderColorLight
                radius : 6
                color: Styles.secondaryColor

                RowLayout {
                  id : row1
                  anchors.centerIn : parent
        
                  Wtime {

                  }
                }

              }


            }
          }
          //fin de panel
          // un rowlayout funciona de forma incorrecta con propiedades de layout en un rowlayout
          Rectangle {
            Layout.fillHeight : true
            Layout.fillWidth : true
            
          }
          Rectangle {
            Layout.fillHeight : true
            Layout.fillWidth : true
          }
          /*
          // Modulo de la izquierda

      // Modulo central
          Rectangle {
            id : "sect2"
            Layout.minimumWidth : 20
            Layout.fillHeight : true
            Layout.alignment: Qt.AlignCenter
            Layout.leftMargin : 8
            Layout.rightMargin : 8
            implicitWidth : row2.implicitWidth +10
            border.width: 1
            border.color : Styles.borderColorLight
            radius : 6
            color: Styles.secondaryColor

            RowLayout {
              id :"row2"
              anchors.centerIn : parent
            }

          }

        // Modulo de la derecha
          Rectangle{
            id : "sect3"
            Layout.minimumWidth : 20
            Layout.fillHeight : true
            Layout.alignment: Qt.AlignRight
            Layout.leftMargin : 8
            Layout.rightMargin : 8
            implicitWidth : row3.implicitWidth +10
            border.width: 1
            border.color : Styles.borderColorLight
            radius : 6
            color: Styles.secondaryColor

            RowLayout {
              id : "row3"
              anchors.centerIn : parent
              Wbattery {
            
          }

            }


          }
          */
        }


        
      }

      /*
      property var panelHeight : 0
      property var panelWidth : 0
    

      screen: modelData

      color: '#f60a70' 

      anchors {
        top: true
        left: true
        right: true
      }

      implicitHeight: 30
      //aqui voy a poner el reloj
      
      Rectangle {
        anchors.left : parent.left
        anchors.verticalCenter : parent.verticalCenter
        implicitHeight: sect1.implicitHeight + 10
        implicitWidth : sect1.implicitWidth + 25
        radius : 15
        anchors.leftMargin : 5
        color: '#ffffff'  
          RowLayout {
            id : sect1
            anchors.centerIn : parent
  
            WtReloj {
            
          }
      }
      }
      //aqui el panel de los escritorios
      Rectangle {
        anchors.centerIn : parent
        anchors.verticalCenter : parent.verticalCenter
        implicitHeight: sect2.implicitHeight + 10
        implicitWidth : sect2.implicitWidth + 25
        radius : 15
        color: '#ffffff' 
        RowLayout {
          id : sect2
          anchors.centerIn : parent
          Ejactive {

          }

      }
      }

      //reproductores, bateria, bluethoot, wifi
      Rectangle {
        anchors.right : parent.right
        anchors.verticalCenter : parent.verticalCenter
        implicitHeight: sect3.implicitHeight + 10
        implicitWidth : sect3.implicitWidth + 25
        radius : 15
        color: '#ffffff' 
        RowLayout{
          id : sect3
          anchors.centerIn : parent

          Wbattery {
            
          }

      }
      }*/

      
}
}