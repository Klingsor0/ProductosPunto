import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

ShellRoot {
    PanelWindow {
        id: win
        color: "transparent"
        implicitWidth: 630
        implicitHeight: 336
        anchors.top: true
        anchors.right: true
        margins.top: 38
        margins.right: 10
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.namespace: "quickshell-audio"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

        HyprlandFocusGrab {
            id: grab
            windows: [win]
            active: false
            onCleared: Qt.quit()
        }
        Timer { interval: 500; running: true; onTriggered: grab.active = true }

        Item {
            width: 900
            height: 480
            scale: 0.7
            transformOrigin: Item.TopLeft
            focus: true
            Keys.onEscapePressed: Qt.quit()
            MediaPopup { anchors.fill: parent }
        }
    }
}
