Tooltip = {}
Tooltip.__index = Tooltip

function Tooltip:new(card)
    local self = setmetatable({}, Tooltip)
    self.card = card
    self.width = 120
    self.height = 50
    self.spacing = 30
    return self
end

function Tooltip:draw(x, y)
    local startX = x - 20
    local startY = y - self.height - self.spacing

    love.graphics.setColor(0.8, 0.9, 1)
    love.graphics.rectangle("fill", startX, startY, self.width, self.height)
    love.graphics.setColor(0.5, 0.5, 0.5)
    love.graphics.rectangle("line", startX, startY, self.width, self.height)
    love.graphics.setColor(0, 0, 0)
    love.graphics.print(self.card.value .. " of " .. self.card.suit, startX + 6, startY + 6)
    love.graphics.print("Score: " .. CardValue[self.card.value], startX + 6, startY + 26)
    love.graphics.setColor(1, 1, 1)
end
