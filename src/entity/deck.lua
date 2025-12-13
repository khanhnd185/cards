Deck = Class{}

function Deck:init()
  self.cards = {}
  for i = 0,4 do
    for j =0,11 do
      table.insert(self.cards, Card(i*12,j,j*CARDW+16,i*CARDH+16))
    end
  end
  self.ptr_x = 0
  self.ptr_y = 0
  self.cards[self.ptr_x+self.ptr_y+1].select=true
  self.hand = Hand()
end

function Deck:update(dt)
  self.cards[self.ptr_x+self.ptr_y+1].select=false
  if love.keyboard.wasPressed('w') then  -- up
    if self.ptr_y>0 then
      self.ptr_y = self.ptr_y-13
    end
  elseif love.keyboard.wasPressed('s') then -- down
    if self.ptr_y<39 then
      self.ptr_y = self.ptr_y+13
    end
  elseif love.keyboard.wasPressed('a') then -- left
    if self.ptr_x>0 then
      self.ptr_x = self.ptr_x-1
    end
  elseif love.keyboard.wasPressed('d') then -- right
    if self.ptr_x<12 then
      self.ptr_x = self.ptr_x+1
    end
  end
  self.cards[self.ptr_x+self.ptr_y+1].select=true

  if love.keyboard.wasPressed('space') then -- flip
    self.cards[self.ptr_x+self.ptr_y+1].fold= (self.cards[self.ptr_x+self.ptr_y+1].fold==false)
  end
  if love.keyboard.wasPressed('q') then -- select
    self.cards[self.ptr_x+self.ptr_y+1].hand= (self.cards[self.ptr_x+self.ptr_y+1].hand==false)
    if self.cards[self.ptr_x+self.ptr_y+1].hand then
      self.hand:add(self.ptr_x+self.ptr_y)
    else
      self.hand:del(self.ptr_x+self.ptr_y)
    end
  end
end

function Deck:render()
  for i,v in ipairs(self.cards) do
    v:render()
  end
  self.hand:render()
end
