Class = require 'lib/class'
Event = require 'lib/knife.event'
push  = require 'lib/push'
Timer = require 'lib/knife.timer'

require 'src/constants'
require 'src/statemachine'
require 'src/util'

CARDH = 64
CARDW = 48

require 'src/states/basestate'
require 'src/states/statestack'
require 'src/states/game/dev'

require 'src/entity/card'
require 'src/entity/deck'
require 'src/entity/hand'
require 'src/ui/button'

gCardSprite = love.graphics.newImage("images/card.png")
gCardEffect = love.graphics.newImage("images/card-effect.png")
gCardSpriteQuads  = GenerateQuads(gCardSprite,CARDW,CARDH)
gCardEffectQuads  = GenerateQuads(gCardEffect,CARDW,CARDH)

gSounds = {
    ['card'] = love.audio.newSource('sounds/card.ogg', 'static'),
}