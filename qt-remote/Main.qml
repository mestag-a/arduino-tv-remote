import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 350
    height: 480
    visible: true
    title: qsTr("CT-90326")

    ColumnLayout {
        width: parent.width
        height: parent.height

        GridLayout {
            width: parent.width
            columns: 4

            Button { text: "SOURCE"; onClicked: serial.button(text, 20) }
            Rectangle {}
            Rectangle {}
            Button { text: "POWER"; onClicked: serial.button(text, 18) }

            Button { text: "Still Picture"; onClicked: serial.button(text, 34) }
            Button { text: "TEXT"; onClicked: serial.button(text, 23) }
            Button { text: "SUBTITLE"; onClicked: serial.button(text, 12) }
            Button { text: "I/II"; onClicked: serial.button(text, 19) }
        }

        GridLayout {
            width: parent.width
            columns: 3

            Button { text: "1"; onClicked: serial.button(text, 1) }
            Button { text: "2"; onClicked: serial.button(text, 2) }
            Button { text: "3"; onClicked: serial.button(text, 3) }
            Button { text: "4"; onClicked: serial.button(text, 4) }
            Button { text: "5"; onClicked: serial.button(text, 5) }
            Button { text: "6"; onClicked: serial.button(text, 6) }
            Button { text: "7"; onClicked: serial.button(text, 7) }
            Button { text: "8"; onClicked: serial.button(text, 8) }
            Button { text: "9"; onClicked: serial.button(text, 9) }
            Button { text: "AD"; onClicked: serial.button(text, 98) }
            Button { text: "0"; onClicked: serial.button(text, 0) }
            Button { text: "ATV/DTV"; onClicked: serial.button(text, 68) }

            ColumnLayout {
                Button { text: "V+"; onClicked: serial.button(text, 26); }
                Button { text: "V-"; onClicked: serial.button(text, 30); }
            }
            ColumnLayout {
                Button { text: "INFO"; onClicked: serial.button(text, 22); }
                Button { text: "MUTE"; onClicked: serial.button(text, 16); }
                Button { text: "QUICK"; onClicked: serial.button(text, 99) }
            }
            ColumnLayout {
                Button { text: "Ch+"; onClicked: serial.button(text, 27); }
                Button { text: "Ch-"; onClicked: serial.button(text, 31); }
            }
        }

        GridLayout {
            width: parent.width
            columns: 3

            Button { text: "GUIDE"; onClicked: serial.button(text, 69) }
            Button { text: "UP"; onClicked: serial.button(text, 25) }
            Button { text: "EXIT"; onClicked: serial.button(text, 67) }
            Button { text: "LEFT"; onClicked: serial.button(text, 66) }
            Button { text: "OK"; onClicked: serial.button(text, 33) }
            Button { text: "RIGHT"; onClicked: serial.button(text, 64) }
            Button { text: "MENU"; onClicked: serial.button(text, 91) }
            Button { text: "DOWN"; onClicked: serial.button(text, 29) }
            Button { text: "RETURN"; onClicked: serial.button(text, 100) }
        }

        GridLayout {
            width: parent.width
            columns: 4

            Button { text: "RED"; onClicked: serial.button(text, 72) }
            Button { text: "GREEN"; onClicked: serial.button(text, 73) }
            Button { text: "YELLOW"; onClicked: serial.button(text, 74) }
            Button { text: "BLUE"; onClicked: serial.button(text, 75) }
            Button { text: "Question?"; onClicked: serial.button(text, 84) }
            Button { text: "Squash"; onClicked: serial.button(text, 83) }
            Button { text: "Expand"; onClicked: serial.button(text, 13) }
            Button { text: "Time"; onClicked: serial.button(text, 21) }
        }
    }
}
