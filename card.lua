require "helper"
require "tooltip"

CardValue = {
    ACE = 1, TWO = 2, THREE = 3, FOUR = 4, FIVE = 5,
    SIX = 6, SEVEN = 7, EIGHT = 8, NINE = 9, TEN = 10,
    JACK = 11, QUEEN = 12, KING = 13
}

CardSuit = {
    HEARTS = "HEARTS",
    DIAMONDS = "DIAMONDS",
    CLUBS = "CLUBS",
    SPADES = "SPADES"
}

Card = { }
Card.__index = Card

function Card:new(value, suit, onClick)
    assert(CardValue[value], "Invalid card value")
    assert(CardSuit[suit], "Invalid card suit")
    local self = setmetatable({}, Card)
    self.value = value
    self.suit = suit
    self.currentScale = 1
    self.hoverScale = 1.1
    self.hoverTime = 0
    self.isHovered = false
    self.isDragging = false
    self.dragOffsetX = 0
    self.dragOffsetY = 0
    self.x = 0
    self.y = 0
    self.onClick = onClick
    return self
end

function Card:getValue()
    if CardValue[self.value] <= 10 then
        return CardValue[self.value]
    else
        return self.value
    end
end


function Card:draw(x, y, angle)
    self.x = x
    self.y = y

    love.graphics.setColor(1, 1, 1)

    local mx, my = love.mouse.getPosition()
    local targetScale = 1
    local bounceAmplitude = 0.05
    local bounceSpeed = 5

    if self.isDragging then
        x = mx - self.dragOffsetX
        y = my - self.dragOffsetY
    elseif self.isHovered then
        targetScale = self.hoverScale
        self.hoverTime = self.hoverTime + love.timer.getDelta()
    else
        self.hoverTime = 0
    end

    if self.hoverTime > 0 then
        targetScale = targetScale + math.sin(self.hoverTime * bounceSpeed) * bounceAmplitude
    end

    self.currentScale = self.currentScale + (targetScale - self.currentScale) * 0.1

    if self.hoverTime > 0 then
        self:drawImage(x, y)
        self:drawTooltip(x, y)
    else
        love.graphics.push()
        love.graphics.translate(self.x + cardWidth() / 2, self.y + cardHeight() / 2)
        love.graphics.rotate(angle)
        love.graphics.translate(-cardWidth() / 2, -cardHeight() / 2)
        self:drawImage(0, 0)
        love.graphics.pop()
    end
end

function Card:drawImage(x, y)
    local image = self:getImage()
    drawCardImage(image, x, y, self.currentScale)
end

function Card:drawTooltip(x, y)
    if not self.tooltip then
        self.tooltip = Tooltip:new(self)
    end
    self.tooltip:draw(x, y)
end

function Card:update()
    local mx, my = love.mouse.getPosition()
    if mx >= self.x and mx <= self.x + cardWidth() and my >= self.y and my <= self.y + cardHeight() then
        self.isHovered = true
    else
        self.isHovered = false
    end
end

function Card:getImage()
    if self.image then
        return self.image
    end
    local image = "gfx/cards/" .. self.suit .. "_" .. CardValue[self.value] .. ".png"
    self.image = love.graphics.newImage(image)
    self.image:setFilter("nearest", "nearest")
    return self.image
end

function Card:mousepressed(x, y, button, istouch, presses)
    if button == 1 then
        local mx, my = x, y
        if mx >= self.x and mx <= self.x + cardWidth() and my >= self.y and my <= self.y + cardHeight() then
            self.isDragging = true
            self.dragOffsetX = mx - self.x
            self.dragOffsetY = my - self.y
        end
    end
end

function Card:mousereleased(x, y, button, istouch, presses)
    if button == 1 then
        if self.isDragging then
            self.isDragging = false
            if self.onClick then
                self.onClick()
            end
        end
    end
end
