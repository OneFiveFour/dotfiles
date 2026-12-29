import "../theme"
import QtQuick
import QtQuick.Controls

Button {
    id: control
    property bool destructive: false
    property bool selected: false
    property string tooltipText: ""
    implicitHeight: 40
    hoverEnabled: true
    font.family: Theme.font
    font.pixelSize: 13
    leftPadding: 14
    rightPadding: 14
    background: Rectangle {
        radius: 10
        color: control.down ? Theme.hover : control.hovered ? Theme.hover : control.selected ? Theme.selected : Theme.surface
        border.width: control.activeFocus ? 1 : 0
        border.color: Theme.accent
    }
    contentItem: Text {
        text: control.text
        color: !control.enabled ? Theme.muted : control.destructive ? Theme.danger : Theme.text
        font: control.font
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    ToolTip {
        id: tooltip
        visible: control.hovered && control.tooltipText.length > 0
        delay: 650
        text: control.tooltipText
        padding: 10
        width: Math.min(340, implicitWidth)
        contentItem: Text {
            text: tooltip.text
            textFormat: Text.PlainText
            wrapMode: Text.Wrap
            color: Theme.text
            font.family: Theme.font
            font.pixelSize: 12
        }
        background: Rectangle {
            color: Theme.panel
            radius: 8
            border.width: 1
            border.color: Theme.border
        }
    }
}
