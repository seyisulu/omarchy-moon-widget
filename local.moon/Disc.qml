import QtQuick

Canvas {
  required property real angle
  required property color ink
  height: width
  onAngleChanged: requestPaint()
  onInkChanged: requestPaint()
  onWidthChanged: requestPaint()
  onPaint: {
    const ctx = getContext("2d")
    ctx.reset()
    const c = width / 2
    const r = c - 1
    ctx.strokeStyle = ink
    ctx.fillStyle = ink
    ctx.beginPath()
    ctx.arc(c, c, r, 0, 2 * Math.PI)
    ctx.globalAlpha = 0.14
    ctx.fill()
    ctx.globalAlpha = 0.7
    ctx.stroke()
    ctx.globalAlpha = 1
    const side = angle <= 180 ? 1 : -1
    const scale = Math.cos(angle * Math.PI / 180)
    ctx.beginPath()
    ctx.moveTo(c, c - r)
    for (let i = 0; i <= 128; ++i) {
      const t = Math.PI * Math.min(i, 128 - i) / 64
      ctx.lineTo(c + side * r * Math.sin(t) * (i <= 64 ? 1 : scale), c - r * Math.cos(t))
    }
    ctx.closePath()
    ctx.fill()
  }
}
