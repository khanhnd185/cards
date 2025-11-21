
DevModeState = Class{__includes = BaseState}

function DevModeState:init()

  -- gSounds['pallet-town']:setLooping(true)
  -- gSounds['pallet-town']:play()
  self.deck = Deck()
  self.base_but = Button(VW-100,10,90,50,{0.36, 0.25, 0.83})
  self.mult_but = Button(VW-200,10,90,50,{0.24, 0.71, 1.0})
end

function DevModeState:update(dt)
  self.deck:update(dt)
end

function DevModeState:render()
  self.deck:render()
  if self.deck.hand.type>0 then
    self.base_but:render(tostring(SCORES[self.deck.hand.type].base))
    self.mult_but:render(tostring(SCORES[self.deck.hand.type].multiplier))
  else
    self.base_but:render("-")
    self.mult_but:render("-")
  end
end