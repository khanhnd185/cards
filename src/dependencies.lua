Class = require 'lib/class'
Event = require 'lib/knife.event'
push  = require 'lib/push'
Timer = require 'lib/knife.timer'

require 'src/constants'
require 'src/statemachine'
require 'src/util'


require 'src/states/basestate'
require 'src/states/statestack'
require 'src/states/game/fadein'
require 'src/states/game/fadeout'
require 'src/states/game/start'
require 'src/states/game/dev'

require 'src/entity/card'
require 'src/entity/deck'
require 'src/entity/hand'
require 'src/ui/button'


gCards = {
    love.graphics.newImage('images/deck/Large/spade_1.png')
  , love.graphics.newImage('images/deck/Large/spade_2.png')
  , love.graphics.newImage('images/deck/Large/spade_3.png')
  , love.graphics.newImage('images/deck/Large/spade_4.png')
  , love.graphics.newImage('images/deck/Large/spade_5.png')
  , love.graphics.newImage('images/deck/Large/spade_6.png')
  , love.graphics.newImage('images/deck/Large/spade_7.png')
  , love.graphics.newImage('images/deck/Large/spade_8.png')
  , love.graphics.newImage('images/deck/Large/spade_9.png')
  , love.graphics.newImage('images/deck/Large/spade_10.png')
  , love.graphics.newImage('images/deck/Large/spade_11.png')
  , love.graphics.newImage('images/deck/Large/spade_12.png')
  , love.graphics.newImage('images/deck/Large/spade_13.png')
  , love.graphics.newImage('images/deck/Large/club_1.png')
  , love.graphics.newImage('images/deck/Large/club_2.png')
  , love.graphics.newImage('images/deck/Large/club_3.png')
  , love.graphics.newImage('images/deck/Large/club_4.png')
  , love.graphics.newImage('images/deck/Large/club_5.png')
  , love.graphics.newImage('images/deck/Large/club_6.png')
  , love.graphics.newImage('images/deck/Large/club_7.png')
  , love.graphics.newImage('images/deck/Large/club_8.png')
  , love.graphics.newImage('images/deck/Large/club_9.png')
  , love.graphics.newImage('images/deck/Large/club_10.png')
  , love.graphics.newImage('images/deck/Large/club_11.png')
  , love.graphics.newImage('images/deck/Large/club_12.png')
  , love.graphics.newImage('images/deck/Large/club_13.png')
  , love.graphics.newImage('images/deck/Large/diamond_1.png')
  , love.graphics.newImage('images/deck/Large/diamond_2.png')
  , love.graphics.newImage('images/deck/Large/diamond_3.png')
  , love.graphics.newImage('images/deck/Large/diamond_4.png')
  , love.graphics.newImage('images/deck/Large/diamond_5.png')
  , love.graphics.newImage('images/deck/Large/diamond_6.png')
  , love.graphics.newImage('images/deck/Large/diamond_7.png')
  , love.graphics.newImage('images/deck/Large/diamond_8.png')
  , love.graphics.newImage('images/deck/Large/diamond_9.png')
  , love.graphics.newImage('images/deck/Large/diamond_10.png')
  , love.graphics.newImage('images/deck/Large/diamond_11.png')
  , love.graphics.newImage('images/deck/Large/diamond_12.png')
  , love.graphics.newImage('images/deck/Large/diamond_13.png')
  , love.graphics.newImage('images/deck/Large/heart_1.png')
  , love.graphics.newImage('images/deck/Large/heart_2.png')
  , love.graphics.newImage('images/deck/Large/heart_3.png')
  , love.graphics.newImage('images/deck/Large/heart_4.png')
  , love.graphics.newImage('images/deck/Large/heart_5.png')
  , love.graphics.newImage('images/deck/Large/heart_6.png')
  , love.graphics.newImage('images/deck/Large/heart_7.png')
  , love.graphics.newImage('images/deck/Large/heart_8.png')
  , love.graphics.newImage('images/deck/Large/heart_9.png')
  , love.graphics.newImage('images/deck/Large/heart_10.png')
  , love.graphics.newImage('images/deck/Large/heart_11.png')
  , love.graphics.newImage('images/deck/Large/heart_12.png')
  , love.graphics.newImage('images/deck/Large/heart_13.png')
}

gCardBack = {
    ['blue-1'] = love.graphics.newImage('images/deck/Large/back_blue_1.png')
  , ['blue-2'] = love.graphics.newImage('images/deck/Large/back_blue_2.png')
  , ['grey-1'] = love.graphics.newImage('images/deck/Large/back_grey_1.png')
  , ['grey-2'] = love.graphics.newImage('images/deck/Large/back_grey_2.png')
  , ['red-1']  = love.graphics.newImage('images/deck/Large/back_red_1.png')
  , ['red-2']  = love.graphics.newImage('images/deck/Large/back_red_2.png')
}

gFonts = {
    ['small'] = love.graphics.newFont('fonts/font.ttf', 8)
  , ['medium'] = love.graphics.newFont('fonts/font.ttf', 16)
  , ['large'] = love.graphics.newFont('fonts/font.ttf', 32)
}

gSounds = {
    ['opening']     = love.audio.newSource('sounds/opening.mp3', 'static')
  , ['pallet-town'] = love.audio.newSource('sounds/pallet-town.mp3', 'static')
}