const { app, BrowserWindow } = require('electron')
const path = require('path')

app.whenReady().then(() => {
  const version = app.getVersion()
  const window = new BrowserWindow({
    width: 520,
    height: 520,
    title: `Hello World ${version}`,
    autoHideMenuBar: true,
  })
  window.on('page-title-updated', (event) => event.preventDefault())
  window.loadFile(path.join(__dirname, 'index.html'), { query: { version } })
})

app.on('window-all-closed', () => app.quit())
