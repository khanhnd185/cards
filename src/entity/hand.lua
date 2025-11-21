Hand = Class{}

function Hand:init()
  self.cards = {}
  self.ncards = 0
  self.type = 0
end

function Hand:add(card)
  if not self.cards[card] and self.ncards<5 then
    self.cards[card]=true
    self.ncards = self.ncards+1
    self.type = self:eval()
  end
end

function Hand:del(card)
  if self.cards[card] and self.ncards>0 then
    self.cards[card]=nil
    self.ncards = self.ncards-1
    self.type = 0
  end
end

function Hand:eval()
  if self.ncards < 5 then
    return 0  -- not enough cards
  end

  -- Extract ranks and suits
  local ranks = {}  -- rank -> count
  local suits = {}  -- suit -> count
  local rankList = {} -- for sorting
  for card,_ in pairs(self.cards) do
    local rank = card % 13
    local suit = math.floor(card / 13)
    ranks[rank] = (ranks[rank] or 0) + 1
    suits[suit] = (suits[suit] or 0) + 1
    table.insert(rankList, rank)
  end

  table.sort(rankList)  -- ascending order

  -- Check flush
  local isFlush = false
  for _, count in pairs(suits) do
    if count == 5 then
      isFlush = true
      break
    end
  end

  -- Check straight
  local isStraight = false
  local sortedRanks = {}
  for _, r in ipairs(rankList) do sortedRanks[r+1] = true end

  -- Handle Ace-low straight (A-2-3-4-5)
  local aceLow = {0,1,2,3,4}  -- ranks 0=A,1=2,...
  local straightCount = 0
  for _, r in ipairs(aceLow) do
    if sortedRanks[r+1] then
      straightCount = straightCount + 1
    end
  end
  if straightCount == 5 then
    isStraight = true
  else
    -- Normal straight
    table.sort(rankList)
    local consecutive = 1
    for i = 2,#rankList do
      if rankList[i] == rankList[i-1]+1 then
        consecutive = consecutive + 1
        if consecutive == 5 then
          isStraight = true
          break
        end
      elseif rankList[i] ~= rankList[i-1] then
        consecutive = 1
      end
    end
  end

  -- Count duplicates
  local counts = {}  -- how many ranks have x-of-a-kind
  for _, cnt in pairs(ranks) do
    counts[cnt] = (counts[cnt] or 0) + 1
  end

  -- Determine hand type
  if isStraight and isFlush then
    return 9  -- straight flush
  elseif counts[4] then
    return 8  -- four of a kind
  elseif counts[3] and counts[2] then
    return 7  -- full house
  elseif isFlush then
    return 6  -- flush
  elseif isStraight then
    return 5  -- straight
  elseif counts[3] then
    return 4  -- three of a kind
  elseif counts[2] and counts[2] > 1 then
    return 3  -- two pair
  elseif counts[2] then
    return 2  -- pair
  else
    return 1  -- high card
  end
end

function Hand:render()
  love.graphics.printf(HAND_TYPE[self.type+1], 0, VH-30, VW-30, 'right')
end
