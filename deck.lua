require "card"

Deck = { }

Deck.__index = Deck

function Deck:new()
    local self = setmetatable({}, Deck)
    self.cards = {}

    for suit, _ in pairs(CardSuit) do
        for value, _ in pairs(CardValue) do
            table.insert(self.cards, Card:new(value, suit))
        end
    end

    self:shuffle()

    self.initialCardCount = #self.cards

    return self
end

function Deck:draw(x, y)
    local image = self:getImage()
    local drawCount = math.min(self:cardsLeft(), self.initialCardCount)

    for i = 0, drawCount - 1 do
        local xOffset = i * 0.1
        drawCardImage(image, x + xOffset, y, 1.0)

    end
end

function Deck:addCard(card)
    table.insert(self.cards, card)
    self:shuffle()
end

function Deck:getImage()
    if self.image then
        return self.image
    end
    local image = "gfx/cards/CARD_BACK.png"
    self.image = love.graphics.newImage(image)
    return self.image
end

function Deck:shuffle()
    for i = #self.cards, 2, -1 do
        local j = love.math.random(1, i)
        self.cards[i], self.cards[j] = self.cards[j], self.cards[i]
    end
end

function Deck:drawCard()
    if #self.cards == 0 then
        return nil
    end
    return table.remove(self.cards, 1)
end

function Deck:cardsLeft()
    return #self.cards
end
