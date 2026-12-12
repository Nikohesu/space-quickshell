// ProfileButton.qml
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    property string icon
    property string label
    property bool active: false
    signal clicked()

    Layout.fillWidth: true
    Layout.fillHeight: true
    radius: 15
    color: active ? Styles.accentColor : Styles.secondaryColor   // usa tu token de acento
    border.width: 2
    border.color: Styles.borderColorLight

    Behavior on color { ColorAnimation { duration: 150 } }

    Column {
        anchors.centerIn: parent
        spacing: 4

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.icon
            font.family: "Material Symbols Rounded"   // la fuente que ya usas
            font.pixelSize: 22
            color: Styles.textColor
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.label
            font.pixelSize: 12
            color: Styles.textColor
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}