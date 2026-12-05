import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The pen in the bar. A click opens Vega's compose box; a right-click brings Vega forward.
//
// Both need Vega 0.17.0 or later. A Vega that is already running takes the request from the
// second launch (single instance) and comes forward, on whichever workspace it is; a Vega that is
// not running starts, with the compose box open for a click. uwsm-app gives the process its own
// scope, as Omarchy launches apps (`o.launch`). The plugin never sees the user's key and makes no
// network request: all it does is run `vega`.
BarWidget {
  id: root
  moduleName: "com.veganostr.vega"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  // Runs Vega with `args`, or says that Vega is not installed. The notice's words are the plugin's
  // own catalog strings, quoted for the shell: nothing from outside reaches this command line.
  function runVega(args) {
    if (!root.bar) return
    root.bar.run(
      "if command -v vega >/dev/null 2>&1; then exec uwsm-app -- vega " + args + "; " +
      "else omarchy-notification-send -g 󰏫 " +
      Util.shellQuote(strings.t("missing.title")) + " " + Util.shellQuote(strings.t("missing.body")) +
      "; fi")
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    // nf-md-pencil (U+F03EB), from the Nerd Font the bar uses.
    text: "󰏫"
    tooltipText: strings.t("tooltip")
    onPressed: function(pressedButton) {
      root.runVega(pressedButton === Qt.RightButton ? "" : "--compose")
    }
  }
}
