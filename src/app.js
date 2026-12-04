const version = new URLSearchParams(location.search).get('version') || '1.0.0'
const major = Number(version.split('.')[0])
const color = { 1: '#2563eb', 2: '#16a34a', 3: '#9333ea' }[major] || '#ea580c'

document.getElementById('header').style.background = color
document.getElementById('version').textContent = `Version ${version}`

// New in 2.0: a click counter.
const counter = document.getElementById('counter')
let clicks = 0
counter.hidden = major < 2
counter.addEventListener('click', () => {
  clicks++
  counter.textContent = `Clicked ${clicks} times`
})
