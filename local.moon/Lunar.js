var day = 86400000
var radians = Math.PI / 180

function sin(degrees) {
  return Math.sin(degrees * radians)
}

function wrap(angle) {
  return (angle % 360 + 360) % 360
}

// Geocentric Moon–Sun longitude difference. Retain the largest periodic
// terms in lunar longitude to account for varying orbital speed.
function angle(ms) {
  var d = ms / day - 10957.5 // days since J2000 noon
  var D = 297.8502 + 12.19074912 * d
  var M = 357.5291 + 0.98560028 * d
  var L = 134.9634 + 13.06499295 * d
  var F = 93.2721 + 13.22935024 * d
  var moon = 6.289 * sin(L) + 1.274 * sin(2*D-L) + 0.658 * sin(2*D)
    + 0.214 * sin(2*L) - 0.185 * sin(M) - 0.114 * sin(2*F)
    + 0.059 * sin(2*D-2*L) + 0.057 * sin(2*D-M-L)
    + 0.053 * sin(2*D+L) + 0.046 * sin(2*D-M)
    + 0.041 * sin(L-M) - 0.035 * sin(D) - 0.030 * sin(M+L)
  return wrap(D + moon - 1.915 * sin(M) - 0.020 * sin(2*M))
}

function nextEvent(ms, target) {
  var start = angle(ms)
  var distance = wrap(target - start) || 360
  var time = ms + distance * day / 12.19
  // Correct the mean-speed estimate using the shortest signed angular error.
  for (var i = 0; i < 7; ++i)
    time += (wrap(target - angle(time) + 180) - 180) * day / 12.19
  return new Date(time)
}

function phaseIndex(a) {
  // Reserve the four named milestones for roughly a day each.
  var quarter = Math.round(a / 90)
  return Math.abs(a - quarter * 90) <= 6 ? quarter * 2 % 8 : Math.floor(a / 90) * 2 + 1
}

function plain(text) {
  return text.replace(/</g, "‹").replace(/>/g, "›")
}
