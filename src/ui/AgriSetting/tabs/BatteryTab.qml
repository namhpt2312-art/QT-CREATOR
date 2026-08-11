import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

Rectangle {
    id: root
    anchors.fill: parent
    color: "#FFFFFF"

    // ==========================================
    // Chuẩn hoá font & spacing
    // ==========================================
    readonly property int fontSmall: 13
    readonly property int fontMedium: 15
    readonly property int fontTitle: 19
    readonly property int paddingBase: 20
    readonly property int controlHeight: 44

    // ==========================================
    // Signals để backend/MAVLink kết nối sau
    // ==========================================
    signal expandRequested()
    signal lowBatteryActionRequested()   // mở picker chọn Warning / Return-to-Home
    signal thresholdsChanged(real landingPercent, real warningPercent)

    // ==========================================
    // State cục bộ (mock UI - N/A khi chưa có vehicle kết nối)
    // ==========================================
    property bool vehicleConnected: false

    property real batteryLevel: 0        // %
    property real maxTemp: 0             // °F
    property real batteryCurrent: 0      // A
    property real batteryPower: 0        // kW
    property real batteryVoltage: 0      // V
    property int  cycleCount: 0

    property string lowBatteryAction: "Warning"   // cố định label hiển thị, có thể đổi qua picker

    property real landingThreshold: 10   // %
    property real warningThreshold: 30   // %

    function fmt(value, unit) {
        return root.vehicleConnected ? (value.toFixed(0) + unit) : ("N/A" + unit)
    }

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: root.width
            spacing: root.paddingBase
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: root.paddingBase
            anchors.rightMargin: root.paddingBase
            anchors.topMargin: root.paddingBase

            // ================== 1. Battery header + stats ==================
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: statsColumn.implicitHeight + root.paddingBase * 2
                color: "#F8F9FA"
                radius: 8
                border.color: "#E0E0E0"

                ColumnLayout {
                    id: statsColumn
                    anchors.fill: parent
                    anchors.margins: root.paddingBase
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            text: "Battery"
                            font.pixelSize: root.fontTitle
                            font.bold: true
                            color: "#333333"
                            Layout.fillWidth: true
                        }
                        MouseArea {
                            width: expandRow.implicitWidth
                            height: expandRow.implicitHeight
                            onClicked: root.expandRequested()
                            RowLayout {
                                id: expandRow
                                spacing: 4
                                Text { text: "Expand"; font.pixelSize: root.fontMedium; color: "#555555" }
                                Text { text: "\u2304"; font.pixelSize: root.fontMedium; color: "#555555" }
                            }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 6
                        columnSpacing: 16
                        rowSpacing: 4

                        // --- Battery Level ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.fmt(root.batteryLevel, "%"); font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Battery\nLevel"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                        // --- Max Temp ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.fmt(root.maxTemp, "°F"); font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Max Temp"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                        // --- Battery Current ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.fmt(root.batteryCurrent, "A"); font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Battery\nCurrent"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                        // --- Power ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.fmt(root.batteryPower, "kW"); font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Power"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                        // --- Voltage ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.fmt(root.batteryVoltage, "V"); font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Voltage"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                        // --- Cycle Count ---
                        ColumnLayout {
                            spacing: 2
                            Text { text: root.vehicleConnected ? root.cycleCount.toString() : "N/A"; font.pixelSize: root.fontMedium; font.bold: true; color: "#333333" }
                            Text { text: "Cycle\nCount"; font.pixelSize: root.fontSmall; color: "#777777" }
                        }
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: "Using single-battery mode will limit flight performance with max horizontal speed 15.0 m/s and max vertical speed 4.0 m/s"
                font.pixelSize: root.fontSmall
                color: "#999999"
            }

            // ================== 2. At Low Battery ==================
            Text { text: "At Low Battery"; font.pixelSize: root.fontTitle; font.bold: true; color: "#333333" }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 6

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    Rectangle { width: 4; height: 20; radius: 2; color: "#F5A623" } // thanh cam
                    Text {
                        text: "At Low Battery (below " + root.warningThreshold.toFixed(0) + "%)"
                        font.pixelSize: root.fontMedium
                        color: "#333333"
                        Layout.fillWidth: true
                    }
                    MouseArea {
                        width: warningRow.implicitWidth
                        height: warningRow.implicitHeight
                        onClicked: root.lowBatteryActionRequested()
                        RowLayout {
                            id: warningRow
                            spacing: 2
                            Text { text: root.lowBatteryAction; font.pixelSize: root.fontMedium; color: "#00A86B" }
                            Text { text: "\u276F"; font.pixelSize: root.fontMedium; color: "#00A86B" }
                        }
                    }
                }

                Text {
                    Layout.fillWidth: true
                    Layout.leftMargin: 12
                    wrapMode: Text.WordWrap
                    text: "When battery level is low, remote controller will vibrate to alert or aircraft will return to home automatically"
                    font.pixelSize: root.fontSmall
                    color: "#777777"
                }
            }

            // ================== 3. Critically Low Battery ==================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 6

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    Rectangle { width: 4; height: 20; radius: 2; color: "#E53935" } // thanh đỏ
                    Text {
                        text: "Critically Low Battery (below " + root.landingThreshold.toFixed(0) + "%)"
                        font.pixelSize: root.fontMedium
                        color: "#333333"
                        Layout.fillWidth: true
                    }
                    // Hành động cố định "Landing" - không cho đổi (theo tài liệu gốc)
                    Text { text: "Landing"; font.pixelSize: root.fontMedium; color: "#333333" }
                }

                Text {
                    Layout.fillWidth: true
                    Layout.leftMargin: 12
                    wrapMode: Text.WordWrap
                    text: "When battery level is critically low, remote controller will vibrate to alert, and aircraft will land automatically"
                    font.pixelSize: root.fontSmall
                    color: "#777777"
                }
            }

            // ================== 4. Low & Critical Battery Thresholds ==================
            Text { text: "Low & Critical Battery Thresholds"; font.pixelSize: root.fontTitle; font.bold: true; color: "#333333" }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                RangeSlider {
                    id: thresholdSlider
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    first.value: root.landingThreshold
                    second.value: root.warningThreshold
                    first.onMoved: {
                        root.landingThreshold = first.value
                        root.thresholdsChanged(root.landingThreshold, root.warningThreshold)
                    }
                    second.onMoved: {
                        root.warningThreshold = second.value
                        root.thresholdsChanged(root.landingThreshold, root.warningThreshold)
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    ColumnLayout {
                        spacing: 2
                        Text { text: root.landingThreshold.toFixed(0) + "%"; font.pixelSize: root.fontSmall; color: "#E53935" }
                        Text { text: "Landing"; font.pixelSize: root.fontSmall; color: "#333333" }
                    }
                    Item { Layout.fillWidth: true }
                    ColumnLayout {
                        spacing: 2
                        Text { text: root.warningThreshold.toFixed(0) + "%"; font.pixelSize: root.fontSmall; color: "#F5A623"; horizontalAlignment: Text.AlignRight }
                        Text { text: "Warning"; font.pixelSize: root.fontSmall; color: "#333333"; horizontalAlignment: Text.AlignRight }
                    }
                }
            }

            Item { Layout.preferredHeight: 30 }
        }
    }
}