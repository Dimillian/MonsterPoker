Button = {}
Button.__index = Button

function Button:new(text, onClick)
    local self = setmetatable({}, Button)
    self.text = text
    self.onClick = onClick
    self.isPressed = false
    local font = love.graphics.getFont()
    self.width = font:getWidth(self.text) + 20
    self.height = font:getHeight(self.text) + 10
    return self
end

function Button:draw(x, y)
    self.x = x
    self.y = y
    if self.isPressed then
        love.graphics.setColor(0.7, 0.7, 0.7)
    else
        love.graphics.setColor(0.2, 0.4, 0.8)
    end
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    love.graphics.setColor(1, 1, 1)
    if not self.isPressed then
        love.graphics.rectangle("line", self.x, self.y, self.width, self.height)
    end
    love.graphics.setColor(0, 0, 0)
    love.graphics.print(self.text, self.x + 7, self.y + 4)
    love.graphics.setColor(1, 1, 1)
end

function Button:mousepressed(x, y, button, istouch, presses)
    if button == 1 then
        local mx, my = x, y
        if mx >= self.x and mx <= self.x + self.width and my >= self.y and my <= self.y + self.height then
            self.isPressed = true
        end
    end
end

function Button:mousereleased(x, y, button, istouch, presses)
    if button == 1 and self.isPressed then
        self.onClick()
        self.isPressed = false
    end
end
