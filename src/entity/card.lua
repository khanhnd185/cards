Card = Class{}

function Card:init(suit, rank, x, y)
  self.x      = x
  self.y      = y
  self.suit   = suit
  self.rank   = rank
  self.card   = gCards[suit+rank+1]
  self.back   = gCardBack['blue-1']
  self.fold   = false
  self.select = false
  self.hand   = false
end

function Card:update(dt)

end

function Card:render()
  local y = self.y
  if self.select then
    y = y-10
  end
  if self.hand then
    love.graphics.setColor(1, 1, 1, 1)
  else
    love.graphics.setColor(0.5, 0.5, 0.5, 1)
  end
  if self.fold then
    love.graphics.draw(self.back, self.x, y)
  else
    love.graphics.draw(self.card, self.x, y)
  end
  love.graphics.setColor(1, 1, 1, 1)
end
