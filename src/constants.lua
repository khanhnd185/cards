VW      = 1280 -- vertual width
VH      = 720  -- virtual height
WIDTH   = 1280 -- real width
HEIGHT  = 720  -- real height

-- rank enum
RANKA = 0
RANK2 = 1
RANK3 = 2
RANK4 = 3
RANK5 = 4
RANK6 = 5
RANK7 = 6
RANK8 = 7
RANK9 = 8
RANKX = 9
RANKJ = 10
RANKQ = 11
RANKK = 12
-- suit enum
SPADE   = 0
CLUB    = 13
DIAMOND = 26
HEART   = 39

-- hand type string
HAND_TYPE = {
    "T.B.D"
  , "High card"
  , "Pair"
  , "Two pair"
  , "Three of a kind"
  , "Straight"
  , "Flush"
  , "Full house"
  , "Four of a kind"
  , "Straight flush"
}

-- type-based score
SCORES = {
    {base=5  , multiplier=1}  -- high card
  , {base=10 , multiplier=2}  -- pair
  , {base=20 , multiplier=2}  -- two pair
  , {base=30 , multiplier=3}  -- three of a kind
  , {base=30 , multiplier=4}  -- straight
  , {base=35 , multiplier=4}  -- flush
  , {base=40 , multiplier=4}  -- full house
  , {base=60 , multiplier=7}  -- four of a kind
  , {base=100, multiplier=8}  -- straight flush
}