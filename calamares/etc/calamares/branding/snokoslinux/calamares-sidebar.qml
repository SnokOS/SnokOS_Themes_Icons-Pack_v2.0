// SPDX-License-Identifier: GPL-3.0-or-later
// Layout adapted from Devario OS's Calamares sidebar (Seafoam Labs,
// https://github.com/Seafoam-Labs/devario-os), recolored for SnokOS.
import QtQuick
import io.calamares.ui 1.0

Rectangle {
    id: sidebar
    color: "#222b2b"
    implicitWidth: 208

    Row {
        id: header
        x: 16; y: 16
        spacing: 10
        Image {
            source: "logo.png"
            width: 36; height: 36
            sourceSize: Qt.size(72, 72)
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: Branding.string(Branding.ProductName)
            color: "#ece3d2"
            font.family: "Inter"
            font.pixelSize: 18
            font.weight: Font.DemiBold
        }
    }

    ListView {
        anchors { top: header.bottom; topMargin: 24; left: parent.left; right: parent.right
                  bottom: parent.bottom; leftMargin: 12; rightMargin: 12; bottomMargin: 12 }
        model: ViewManager
        currentIndex: ViewManager.currentStepIndex
        spacing: 6
        clip: true
        interactive: false

        delegate: Rectangle {
            id: step
            required property int index
            required property string display
            readonly property bool current: index === ViewManager.currentStepIndex
            readonly property bool complete: index < ViewManager.currentStepIndex
            width: ListView.view.width
            height: Math.max(44, label.implicitHeight + 20)
            radius: 16
            color: current ? "#3f4d4b" : "transparent"
            Behavior on color { ColorAnimation { duration: 150 } }

            Text {
                id: number
                x: 10; width: 22
                anchors.verticalCenter: parent.verticalCenter
                text: step.complete ? "✓" : String(step.index + 1)
                color: step.current ? "#88a6ea" : "#88a6ea"
                font.family: "Inter"
                font.pixelSize: 14
                font.weight: Font.DemiBold
                horizontalAlignment: Text.AlignHCenter
            }
            Text {
                id: label
                anchors { left: number.right; leftMargin: 8; right: parent.right; rightMargin: 10
                          verticalCenter: parent.verticalCenter }
                text: step.display
                color: step.current ? "#88a6ea" : "#9aa5a0"
                font.family: "Inter"
                font.pixelSize: 14
                font.weight: step.current ? Font.DemiBold : Font.Normal
                wrapMode: Text.Wrap
            }
        }
    }
}
