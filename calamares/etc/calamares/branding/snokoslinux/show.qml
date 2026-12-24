import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation {
    id: presentation

    Timer {
        id: advanceTimer
        interval: 12000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        anchors.fill: parent
        Rectangle {
            color: "#2e3938"
            anchors.fill: parent
            Column {
                anchors.centerIn: parent
                spacing: 24
                Image {
                    source: "logo.png"
                    width: 180; height: 180
                    fillMode: Image.PreserveAspectFit
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text {
                    text: "Welcome to SnokOS"
                    color: "#ece3d2"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text {
                    text: "Debian Trixie with XFCE"
                    color: "#9aa5a0"
                    font.pixelSize: 16
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }

    Slide {
        anchors.fill: parent
        Rectangle {
            color: "#2e3938"
            anchors.fill: parent
            Column {
                anchors.centerIn: parent
                spacing: 24
                Text {
                    text: "BTRFS + Timeshift"
                    color: "#ece3d2"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text {
                    text: "Your system is installed on BTRFS with subvolumes\nconfigured for Timeshift snapshots.\n\nRoll back to any snapshot if something goes wrong."
                    color: "#9aa5a0"
                    font.pixelSize: 16
                    horizontalAlignment: Text.AlignHCenter
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }

    Slide {
        anchors.fill: parent
        Rectangle {
            color: "#2e3938"
            anchors.fill: parent
            Column {
                anchors.centerIn: parent
                spacing: 24
                Text {
                    text: "After Installation"
                    color: "#ece3d2"
                    font.pixelSize: 28
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text {
                    text: "Timeshift is already set up and snapshots before every apt upgrade.\nSnapshots appear in GRUB via grub-btrfsd on next boot.\nzram-tools provides compressed swap — no swap partition needed."
                    color: "#9aa5a0"
                    font.pixelSize: 16
                    horizontalAlignment: Text.AlignHCenter
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }

    function onActivate() { presentation.currentSlide = 0; }
    function onLeave() {}
}
