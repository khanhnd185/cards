
StartState = Class{__includes = BaseState}

function StartState:init()
  -- gSounds['opening']:play()
  self.spriteX  = VW/2-56
  self.spriteY  = VH/2-64
  self.scale    = 1.0
end

function StartState:update(dt)
  if love.keyboard.wasPressed('p') then
    gSounds['opening']:stop()

    gStateStack:pop()
    gStateStack:push(DevModeState())
  end
end

function StartState:render()
  love.graphics.clear(188/255,188/255,188/255,1)

  love.graphics.setColor(24/255,24/255,24/255,1)
  love.graphics.setFont(gFonts['large'])
  love.graphics.printf('Big Two',0,VH/2-100,VW,'center')
  love.graphics.setFont(gFonts['medium'])
  love.graphics.printf('Press P for Dev Mode',0,VH/2+90,VW,'center')
  love.graphics.setFont(gFonts['large'])

  love.graphics.setColor(45/255,184/255,45/255,124/255)
  love.graphics.ellipse('fill',VW/2,VH/2+32,72,24)

  love.graphics.setColor(1, 1, 1, 1)
  love.graphics.draw(gCards[#gCards], self.spriteX, self.spriteY, 0, self.scale, self.scale)
end