import QtQuick 2.12
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.12

ColumnLayout {
    id: root
    Layout.fillWidth: true
    spacing: 16

    // ============ Signals để anh backend/MAVLink kết nối sau ============
    signal cleanHoseRequested()
    signal clearTrappedAirRequested()
    signal flowCalibrationRequested()
    signal tankCapacitySelected(string value)
    signal tankAlertSelected(string value)
    // Lưu ý: không đặt tên trùng "tankCapacityChanged"/"tankAlertChanged" vì QML
    // đã tự sinh sẵn signal đó cho property "tankCapacity"/"tankAlert" ở dưới,
    // đặt trùng tên sẽ gây lỗi biên dịch.

    // ============ State cục bộ (mock UI - sẽ được thay bằng binding thật sau) ============
    property bool sprayingEnabled: false
    property bool atomizedSprayEnabled: false
    property bool backwardSprayEnabled: false

    property real flowRate: 0          // L/min
    property real amountSprayed: 0     // L
    property real remainingLiquid: 0   // %
    property real pressureValue: 0     // kPa

    property var nozzleRpm: [0, 0, 0, 0]

    property string tankCapacity: "20gal"
    property string tankAlert: "Low Liquid Level"

    // ================== 1. System Toggles ==================
    SectionTitle { title: "Spraying System" }

    ToggleRow {
        Layout.fillWidth: true
        label: "Spraying and Spreading Systems"
        checked: root.sprayingEnabled
        onToggled: (value) => root.sprayingEnabled = value
    }

    ToggleRow {
        Layout.fillWidth: true
        label: "Atomized Spray"
        checked: root.atomizedSprayEnabled
        onToggled: (value) => root.atomizedSprayEnabled = value
    }

    ToggleRow {
        Layout.fillWidth: true
        label: "Backward Spraying Mode"
        checked: root.backwardSprayEnabled
        onToggled: (value) => root.backwardSprayEnabled = value
    }

    // ================== 2. Real-time Data ==================
    SectionTitle { title: "Real-time Data" }

    GridLayout {
        columns: 2
        columnSpacing: 24
        rowSpacing: 6
        Layout.fillWidth: true

        Text { text: "Flow rate"; color: "#333333"; font.pixelSize: 14 }
        Text { text: root.flowRate.toFixed(1) + " L/min"; color: "#1565C0"; font.pixelSize: 14; font.bold: true }

        Text { text: "Amount Sprayed"; color: "#333333"; font.pixelSize: 14 }
        Text { text: root.amountSprayed.toFixed(1) + " L"; color: "#1565C0"; font.pixelSize: 14; font.bold: true }

        Text { text: "Remaining Liquid"; color: "#333333"; font.pixelSize: 14 }
        Text { text: root.remainingLiquid.toFixed(0) + " %"; color: "#1565C0"; font.pixelSize: 14; font.bold: true }

        Text { text: "Pressure"; color: "#333333"; font.pixelSize: 14 }
        Text { text: root.pressureValue.toFixed(1) + " kPa"; color: "#1565C0"; font.pixelSize: 14; font.bold: true }
    }

    // ================== 3. Pump & Nozzle Table ==================
    SectionTitle { title: "Pump & Nozzle Speed" }

    GridLayout {
        columns: 4
        columnSpacing: 16
        rowSpacing: 6
        Layout.fillWidth: true

        Repeater {
            model: 4
            delegate: Text {
                text: "Nozzle " + (index + 1) + "\n" + root.nozzleRpm[index] + " rev/min"
                color: "#333333"
                font.pixelSize: 13
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }

    // ================== 4. Maintenance Buttons ==================
    SectionTitle { title: "Maintenance" }

    RowLayout {
        spacing: 12
        Layout.fillWidth: true

        Button {
            text: "Clean"
            Layout.fillWidth: true
            // UI-only: phát signal ra ngoài, anh làm backend sẽ connect và gọi lệnh thật
            onClicked: root.cleanHoseRequested()
        }

        Button {
            text: "Start"
            Layout.fillWidth: true
            onClicked: root.clearTrappedAirRequested()
        }

        Button {
            text: "Calibrate"
            Layout.fillWidth: true
            onClicked: root.flowCalibrationRequested()
        }
    }

    // ================== 5. Tank Capacity ==================
    SectionTitle { title: "Spray Tank Capacity" }

    SegmentedRow {
        Layout.fillWidth: true
        options: ["20gal", "26gal"]
        currentValue: root.tankCapacity
        onSelected: (value) => {
            root.tankCapacity = value
            root.tankCapacitySelected(value) // báo ra ngoài để backend lưu/áp dụng cấu hình
        }
    }

    // ================== 6. Tank Alert ==================
    SectionTitle { title: "Tank Alert" }

    SegmentedRow {
        Layout.fillWidth: true
        options: ["Low Liquid Level", "Empty Tank"]
        currentValue: root.tankAlert
        onSelected: (value) => {
            root.tankAlert = value
            root.tankAlertSelected(value)
        }
    }
}
