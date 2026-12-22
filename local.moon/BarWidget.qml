import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Lunar.js" as Lunar

BarWidget {
  id: root
  moduleName: "local.moon"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight
  property bool popupOpen: false
  function close() { popupOpen = false }

  SystemClock { id: clock; precision: SystemClock.Minutes }
  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }
  readonly property double nowMs: clock.date.getTime()
  property real angle: Lunar.angle(nowMs)
  readonly property string phaseName: strings.t("phase" + Lunar.phaseIndex(angle))
  readonly property string illumination: strings.t("light").arg(Commons.I18n.formatNumber(
    Math.round(50 * (1 - Math.cos(angle * Math.PI / 180)))))
  readonly property date fullMoon: Lunar.nextEvent(nowMs, 180)
  readonly property date newMoon: Lunar.nextEvent(nowMs, 0)

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    hasVisualContent: true
    fixedWidth: vertical ? barSize : Style.bar.iconSlot
    fixedHeight: vertical ? Style.bar.iconSlot : barSize
    tooltipText: Lunar.plain(strings.t("tooltip").arg(root.phaseName).arg(root.illumination))
    onPressed: root.popupOpen = !root.popupOpen
    Disc {
      anchors.centerIn: parent
      width: Style.space(16)
      ink: button.foreground
      angle: root.angle
    }
  }

  component Label: Text {
    textFormat: Text.PlainText
    color: Commons.Color.popups.text
    font.family: Style.font.family
    font.pixelSize: Style.font.body
  }

  PopupCard {
    id: popup
    anchorItem: root
    owner: root
    bar: root.bar
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(290))
    contentHeight: popup.fittedContentHeight(column.implicitHeight)
    Column {
      id: column
      width: parent.width
      spacing: Style.space(9)
      Row {
        spacing: Style.space(14)
        Disc {
          width: Style.space(56)
          ink: Commons.Color.popups.text
          angle: root.angle
        }
        Column {
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(4)
          Label { text: root.phaseName; font.bold: true; font.pixelSize: Style.font.subtitle }
          Label { text: root.illumination; opacity: 0.8 }
        }
      }
      Rectangle { width: parent.width; height: 1; color: Commons.Color.popups.text; opacity: 0.18 }
      Repeater {
        model: 2
        delegate: Item {
          required property int index
          readonly property bool full: (index === 0) === (root.fullMoon < root.newMoon)
          width: column.width
          height: name.implicitHeight
          Label { id: name; text: strings.t(parent.full ? "full" : "new") }
          Label {
            anchors.right: parent.right
            text: Qt.locale(Commons.I18n.formatLocale).toString(parent.full ? root.fullMoon : root.newMoon, "ddd d MMM")
            font.bold: true
          }
        }
      }
    }
  }
}
