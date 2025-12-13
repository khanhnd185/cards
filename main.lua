
require 'src/dependencies'

function love.load()
  love.window.setTitle('BigTwo')
  love.graphics.setDefaultFilter('nearest', 'nearest')
  math.randomseed(os.time())

  push:setupScreen(VW, VH, WIDTH, HEIGHT, {
    fullscreen = false,
    vsync = true,
    resizable = true
  })

  gStateStack = StateStack()
  gStateStack:push(DevModeState())

  love.keyboard.keysPressed = {}
end

function love.resize(w, h)
  push:resize(w, h)
end

function love.keypressed(key)
  if key == 'escape' then
    love.event.quit()
  end

  love.keyboard.keysPressed[key] = true
end

function love.keyboard.wasPressed(key)
  return love.keyboard.keysPressed[key]
end

function love.update(dt)
  Timer.update(dt)
  gStateStack:update(dt)

  love.keyboard.keysPressed = {}
end

function love.draw()
  push:start()
  love.graphics.clear(0.298, 0.357, 0.4, 1)
  gStateStack:render()
  push:finish()
end