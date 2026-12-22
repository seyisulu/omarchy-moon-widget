# Moon Phase for Omarchy

A bar widget that calculates the moon phase offline. Hover over the moon to see
its phase and estimated illumination. Click to see the next full and new moons
in local time. Dates are approximate and may differ by a day near midnight.

## Install

Use an Omarchy desktop with shell plugin support. From this directory, run
the following commands for a fresh installation. If the destination already
exists, check the installed copy before replacing it.

```sh
omarchy plugin validate "$PWD/local.moon"
mkdir -p ~/.config/omarchy/plugins
cp -rT --no-clobber local.moon ~/.config/omarchy/plugins/local.moon
omarchy bar put local.moon --after omarchy.weather
```

If the shell has not discovered the plugin yet, wait until it appears in
`omarchy plugin list` and repeat the last command. If the weather widget is
absent, use `omarchy bar put local.moon --section right`.

## Development

The plugin entry point is `local.moon/BarWidget.qml`. The moon drawing lives in
`Disc.qml`, the phase calculations in `Lunar.js`, and translations in `i18n/`.
No build step is required.

Run `node --test tests/lunar.test.js` with Node.js 20 or newer to check phase
boundaries and event estimates. Preview the widget without changing your bar
with `omarchy agent look plugin "$PWD/local.moon" --set angle=315`.
