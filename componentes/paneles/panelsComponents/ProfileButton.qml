
import Quickshell
import QtQuick
import QtQuick.Layouts
import "../../../contenedores"

RowLayout {
    Layout.fillWidth: true
    Layout.preferredHeight: parent.height * 0.3
    spacing: 8

    Repeater {
        model: [
            { label: "Ahorro",      icon: Icons.powerSaver,  profile: PowerProfile.PowerSaver },
            { label: "Equilibrado", icon: Icons.balanced,    profile: PowerProfile.Balanced },
            { label: "Rendimiento", icon: Icons.performance, profile: PowerProfile.Performance }
        ].filter(p => p.profile !== PowerProfile.Performance
                      || PowerProfiles.hasPerformanceProfile)

        delegate: ProfileButton {
            required property var modelData

            label: modelData.label
            icon: modelData.icon
            active: PowerProfiles.profile === modelData.profile
            onClicked: PowerProfiles.profile = modelData.profile
        }
    }
}