// 用 Chrome DevTools Protocol 登录后再截图，便于检查页面真实效果
// 用法: node shot.mjs <url> <out.png> [adminToken|userToken] [width] [height]
const [, , url, out, token, w = '1440', h = '900'] = process.argv

const resp = await fetch('http://127.0.0.1:9222/json/new?' + encodeURIComponent('about:blank'), { method: 'PUT' })
const target = await resp.json()
const ws = new WebSocket(target.webSocketDebuggerUrl)

let id = 0
const pending = new Map()
const send = (method, params = {}) => {
  const mid = ++id
  ws.send(JSON.stringify({ id: mid, method, params }))
  return new Promise((resolve) => pending.set(mid, resolve))
}

ws.onmessage = (ev) => {
  const msg = JSON.parse(ev.data)
  if (msg.id && pending.has(msg.id)) {
    pending.get(msg.id)(msg.result)
    pending.delete(msg.id)
  }
}

await new Promise((r) => (ws.onopen = r))
await send('Page.enable')
await send('Runtime.enable')
await send('Emulation.setDeviceMetricsOverride', { width: Number(w), height: Number(h), deviceScaleFactor: 1, mobile: false })
await send('Page.navigate', { url: 'http://localhost:5174/' })
await new Promise((r) => setTimeout(r, 1500))

if (token) {
  const [key, value] = token.split('=')
  await send('Runtime.evaluate', { expression: `localStorage.setItem('${key}','${value}')` })
}

await send('Page.navigate', { url })
await new Promise((r) => setTimeout(r, 3500))
const shot = await send('Page.captureScreenshot', { format: 'png' })
await import('node:fs').then((fs) => fs.writeFileSync(out, Buffer.from(shot.data, 'base64')))
await fetch(`http://127.0.0.1:9222/json/close/${target.id}`)
ws.close()
console.log('saved', out)
