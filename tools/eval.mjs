// 在页面里执行一段 JS 并输出结果，用于检查渲染结果
// 用法: node eval.mjs <url> "<expression>" [tokenK=v]
const [, , url, expr, token] = process.argv

const resp = await fetch('http://127.0.0.1:9222/json/new?about:blank', { method: 'PUT' })
const target = await resp.json()
const ws = new WebSocket(target.webSocketDebuggerUrl)
let id = 0
const pending = new Map()
const send = (method, params = {}) => {
  const mid = ++id
  ws.send(JSON.stringify({ id: mid, method, params }))
  return new Promise((r) => pending.set(mid, r))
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
await send('Page.navigate', { url: 'http://localhost:5174/' })
await new Promise((r) => setTimeout(r, 1200))
if (token) {
  const [k, v] = token.split('=')
  await send('Runtime.evaluate', { expression: `localStorage.setItem('${k}','${v}')` })
}
await send('Page.navigate', { url })
await new Promise((r) => setTimeout(r, 3000))
const result = await send('Runtime.evaluate', { expression: expr, returnByValue: true, awaitPromise: true })
console.log(JSON.stringify(result.result?.value ?? result, null, 2))
await fetch(`http://127.0.0.1:9222/json/close/${target.id}`)
ws.close()
