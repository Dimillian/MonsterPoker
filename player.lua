require "card"
require "button"

Player = {}
Player.__index = Player

function Player:new()
    local self = setmetatable({}, Player)
    self.deck = Deck:new()
    self.hand = {}
    self.discard = {}
    self.maxHandSize = 7
    self.score = 0
    self.drawCardButton = Button:new("Draw", function() self:drawCard() end)
    self.discardCardButton = Button:new("Discard", function() self:discardSelectedCards() end)
    return self
end

function Player:drawCard()
    if #self.hand < self.maxHandSize then
        local card = self.deck:drawCard()
        card.onClick = function() self:selectCard(card) end
        table.insert(self.hand, card)
    end
end


function Player:discardSelectedCards()
    local cardsToDiscard = {}
    for i = #self.hand, 1, -1 do
        local card = self.hand[i]
        if card.selected then
            table.insert(cardsToDiscard, table.remove(self.hand, i))
        end
    end
    for _, card in ipairs(cardsToDiscard) do
        table.insert(self.discard, card)
    end
end

function Player:selectCard(card)
    card.selected = not card.selected
end

function Player:draw()
    love.graphics.setBackgroundColor(0.137, 0.294, 0.137)
    love.graphics.print("Player:", 10, 10)
    love.graphics.print("Deck: " .. #self.deck.cards, 10, 30)
    self:drawDeck()
    if self.hand then
       self:drawHand()
    else
        love.graphics.print("No card in hand", 10, 30)
    end
    self:drawUI()
end


function Player:drawDeck()
    local x = love.graphics.getWidth() - cardWidth() - 20
    local y = love.graphics.getHeight() - cardHeight() - 20
    self.deck:draw(x, y)
end

function Player:calculateCardAngle(index, totalCards)
    if totalCards == 1 then
        return 0
    end
    local maxAngle = math.rad(15)
    local angleStep = (2 * maxAngle) / (totalCards - 1)
    local angle = -maxAngle + (index - 1) * angleStep
    return angle
end


function Player:drawHand()
    love.graphics.print("Hand:" .. #self.hand .. "/" .. self.maxHandSize, 10, 50)
    local spacing = 2
    local startX = 0
    local animationSpeed = 0.1
    for i, card in ipairs(self.hand) do
        local x = startX + i * (cardWidth() + spacing)
        local angle = self:calculateCardAngle(i, #self.hand)
        local baseY = love.graphics.getHeight() - cardHeight() - 40
        local hoverY = baseY - 20
        if card.selected then
            hoverY = baseY - 50
        end
        card.handY = card.handY or baseY
        if card.hoverTime > 0 or card.selected then
            card.handY = card.handY + (hoverY - card.handY) * animationSpeed
        else
            card.handY = card.handY + (baseY - card.handY) * animationSpeed
        end
        card:draw(x, card.handY, card.selected and 0 or angle)
    end
end

function Player:drawUI()
    local x = love.graphics.getWidth() - self.drawCardButton.width - 20
    local y = love.graphics.getHeight() - self.drawCardButton.height - 150
    self.drawCardButton:draw(x, y)
    x = love.graphics.getWidth() - self.discardCardButton.width - 20
    y = love.graphics.getHeight() - self.discardCardButton.height - 190
    self.discardCardButton:draw(x, y)
end

function Player:update(dt)
    for i, card in ipairs(self.hand) do
        card:update(dt)
    end
end

function Player:keypressed(key)
    if key == "space" then
        self:drawCard()
    end
end

function Player:mousepressed(x, y, button, istouch, presses)
    self.drawCardButton:mousepressed(x, y, button, istouch, presses)
    self.discardCardButton:mousepressed(x, y, button, istouch, presses)
    for i, card in ipairs(self.hand) do
        card:mousepressed(x, y, button, istouch, presses)
    end
end

function Player:mousereleased(x, y, button, istouch, presses)
    self.drawCardButton:mousereleased(x, y, button, istouch, presses)
    self.discardCardButton:mousereleased(x, y, button, istouch, presses)
    for i, card in ipairs(self.hand) do
        card:mousereleased(x, y, button, istouch, presses)
    end
end

function table.contains(table, element)
    for i, value in pairs(table) do
      if value == element then
        return i
      end
    end
    return -1
end
