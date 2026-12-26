pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls as Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "io.github.robbieuk1.antigravity"
  ipcTarget: "io.github.robbieuk1.antigravity"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string launcher: decodeURIComponent(Qt.resolvedUrl("launch-antigravity").toString().replace("file://", ""))
  readonly property string usageScript: decodeURIComponent(Qt.resolvedUrl("fetch-usage").toString().replace("file://", ""))

  property var usageData: ({
    ok: false,
    loading: true,
    updatedAt: "",
    tooltip: "Antigravity\nLeft-click: Open · Right-click: Usage",
    error: "",
    groups: []
  })
  property bool refreshing: false

  function openClient() {
    if (root.bar) {
      root.bar.run("bash " + JSON.stringify(root.launcher))
    } else {
      Quickshell.execDetached(["bash", root.launcher])
    }
  }

  function refreshUsage() {
    if (usageProc.running) return
    root.refreshing = true
    usageProc.running = true
  }

  function barColor(fraction) {
    if (fraction < 0.15) return "#e05252"
    if (fraction < 0.40) return "#e5a93c"
    return Commons.Color.accent
  }

  onOpenedChanged: {
    if (opened) refreshUsage()
  }

  Process {
    id: usageProc
    command: ["bash", root.usageScript]
    running: false
    stdout: StdioCollector {
      onStreamFinished: {
        root.refreshing = false
        try {
          var parsed = JSON.parse(text)
          if (parsed && typeof parsed === "object") {
            root.usageData = parsed
          }
        } catch (_) {
          root.usageData = {
            ok: false,
            updatedAt: "",
            tooltip: "Antigravity\nLeft-click: Open · Right-click: Usage",
            error: "Could not read Antigravity usage",
            groups: []
          }
        }
      }
    }
    onExited: function(code) {
      if (code !== 0) root.refreshing = false
    }
  }

  Timer {
    id: startupTimer
    interval: 2500
    running: true
    repeat: false
    onTriggered: root.refreshUsage()
  }

  Timer {
    interval: 300000
    running: true
    repeat: true
    onTriggered: root.refreshUsage()
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "A"
    active: root.opened
    iconComponent: Component {
      Image {
        source: Qt.resolvedUrl("antigravity.svg")
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        sourceSize: Qt.size(64, 64)
      }
    }
    tooltipText: root.usageData.tooltip || "Antigravity\nLeft-click: Open · Right-click: Usage"
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.RightButton) {
        root.toggle()
      } else if (mouseButton === Qt.MiddleButton) {
        root.refreshUsage()
      } else if (mouseButton === Qt.LeftButton) {
        root.close()
        root.openClient()
      }
    }
  }

  component ActionBtn: Controls.Button {
    id: actionBtn
    property bool primary: false
    implicitHeight: Style.space(28)
    leftPadding: Style.space(10)
    rightPadding: Style.space(10)
    font.family: Style.font.family
    font.pixelSize: Style.font.caption
    font.weight: Font.Medium
    background: Rectangle {
      radius: Style.space(6)
      color: actionBtn.primary
        ? Commons.Color.accent
        : Qt.rgba(Commons.Color.popups.text.r, Commons.Color.popups.text.g, Commons.Color.popups.text.b, actionBtn.hovered ? 0.14 : 0.06)
      border.color: Commons.Color.popups.border
      border.width: actionBtn.primary ? 0 : 1
    }
    contentItem: Text {
      text: actionBtn.text
      font: actionBtn.font
      color: actionBtn.primary ? Commons.Color.popups.background : Commons.Color.popups.text
      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter
    }
  }

  KeyboardPanel {
    id: popup
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    contentWidth: fittedContentWidth(Style.space(350))
    contentHeight: cappedContentHeight(body.implicitHeight + padding * 2)

    ColumnLayout {
      id: body
      anchors.fill: parent
      spacing: Style.space(12)

      RowLayout {
        Layout.fillWidth: true
        spacing: Style.space(8)

        Image {
          Layout.preferredWidth: Style.space(20)
          Layout.preferredHeight: Style.space(20)
          source: Qt.resolvedUrl("antigravity.svg")
          fillMode: Image.PreserveAspectFit
          smooth: true
          mipmap: true
          sourceSize: Qt.size(64, 64)
        }

        Text {
          text: "Antigravity Usage"
          color: Commons.Color.popups.text
          font.family: Style.font.family
          font.pixelSize: Style.font.title
          font.weight: Font.DemiBold
        }

        Item { Layout.fillWidth: true }

        ActionBtn {
          text: root.refreshing ? "…" : "↻"
          enabled: !root.refreshing
          onClicked: root.refreshUsage()
          Accessible.name: "Refresh usage"
        }

        ActionBtn {
          text: "Open ↗"
          primary: true
          onClicked: {
            root.close()
            root.openClient()
          }
          Accessible.name: "Open Antigravity"
        }
      }

      Text {
        visible: !root.usageData.ok
        Layout.fillWidth: true
        wrapMode: Text.WordWrap
        text: root.refreshing
          ? "Loading Antigravity quota…"
          : (root.usageData.error || "Sign in via `agy` to view Antigravity quota.")
        color: Commons.Color.popups.text
        opacity: 0.75
        font.family: Style.font.family
        font.pixelSize: Style.font.bodySmall
      }

      Repeater {
        model: root.usageData.ok ? (root.usageData.groups || []) : []
        delegate: ColumnLayout {
          id: groupCol
          required property var modelData
          Layout.fillWidth: true
          spacing: Style.space(6)

          Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Commons.Color.popups.border
            opacity: 0.5
          }

          ColumnLayout {
            Layout.fillWidth: true
            spacing: Style.space(2)

            Text {
              Layout.fillWidth: true
              text: groupCol.modelData.name || ""
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.heading
              font.weight: Font.DemiBold
            }

            Text {
              visible: (groupCol.modelData.models || "") !== ""
              Layout.fillWidth: true
              wrapMode: Text.WordWrap
              text: groupCol.modelData.models || ""
              color: Commons.Color.popups.text
              opacity: 0.55
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
            }
          }

          Repeater {
            model: groupCol.modelData.buckets || []
            delegate: ColumnLayout {
              id: bucketCol
              required property var modelData
              Layout.fillWidth: true
              spacing: Style.space(4)

              RowLayout {
                Layout.fillWidth: true
                spacing: Style.space(6)

                Text {
                  text: bucketCol.modelData.label || ""
                  color: Commons.Color.popups.text
                  opacity: 0.85
                  font.family: Style.font.family
                  font.pixelSize: Style.font.bodySmall
                }

                Item { Layout.fillWidth: true }

                Text {
                  visible: (bucketCol.modelData.resetText || "") !== ""
                  text: bucketCol.modelData.resetText || ""
                  color: Commons.Color.popups.text
                  opacity: 0.6
                  font.family: Style.font.family
                  font.pixelSize: Style.font.caption
                }

                Text {
                  text: String(bucketCol.modelData.percent) + "%"
                  color: root.barColor(Number(bucketCol.modelData.fraction || 0))
                  font.family: Style.font.family
                  font.pixelSize: Style.font.bodySmall
                  font.weight: Font.DemiBold
                }
              }

              Rectangle {
                Layout.fillWidth: true
                implicitHeight: Style.space(6)
                radius: height / 2
                color: Qt.rgba(Commons.Color.popups.text.r, Commons.Color.popups.text.g, Commons.Color.popups.text.b, 0.12)

                Rectangle {
                  width: Math.max(0, Math.min(parent.width, parent.width * Number(bucketCol.modelData.fraction || 0)))
                  height: parent.height
                  radius: height / 2
                  color: root.barColor(Number(bucketCol.modelData.fraction || 0))
                }
              }
            }
          }
        }
      }

      RowLayout {
        Layout.fillWidth: true
        spacing: Style.space(8)

        Text {
          text: root.usageData.updatedAt ? ("Updated " + root.usageData.updatedAt) : ""
          color: Commons.Color.popups.text
          opacity: 0.55
          font.family: Style.font.family
          font.pixelSize: Style.font.caption
        }

        Item { Layout.fillWidth: true }

        Text {
          text: "Left-click: Open · Right-click: Usage"
          color: Commons.Color.popups.text
          opacity: 0.55
          font.family: Style.font.family
          font.pixelSize: Style.font.caption
        }
      }
    }
  }
}
