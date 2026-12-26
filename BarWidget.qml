import QtQuick
import Quickshell
import qs.Ui

BarWidget {
  id: root
  moduleName: "robbie.antigravity"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string launcher: decodeURIComponent(Qt.resolvedUrl("launch-antigravity").toString().replace("file://", ""))

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "A"
    iconComponent: Component {
      Image {
        source: Qt.resolvedUrl("antigravity.png")
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        sourceSize: Qt.size(64, 64)
      }
    }
    tooltipText: "Open Antigravity"
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.LeftButton && root.bar) {
        root.bar.run("bash " + JSON.stringify(root.launcher))
      }
    }
  }
}
