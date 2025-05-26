Menu = {}
Menu.__index = Menu

MAIN_MENU_ITEMS = {
    START_GAME = "Start Game",
    OPTIONS = "Options",
    QUIT = "Quit"
}

OPTIONS_MENU_ITEMS = {
    BACK = "Back"
}

function mainMenuItems()
    return {MAIN_MENU_ITEMS.START_GAME, MAIN_MENU_ITEMS.OPTIONS,
            MAIN_MENU_ITEMS.QUIT}
end

function Menu:new(items, x, y, selectedColor, unselectedColor)
    local self = setmetatable({}, Menu)
    self.items = items or {}
    self.selectedIndex = 1
    self.x = x or 50
    self.y = y or 50
    self.selectedColor = selectedColor or {1, 1, 0}
    self.unselectedColor = unselectedColor or {1, 1, 1}
    self.spacing = 10
    return self
end

function Menu:keypressed(key)
    if key == "down" then
        self.selectedIndex = math.min(self.selectedIndex + 1, #self.items)
    elseif key == "up" then
        self.selectedIndex = math.max(self.selectedIndex - 1, 1)
    end
end

function Menu:draw()
    local font = love.graphics.getFont()
    local fontHeight = font:getHeight()

    for i, item in ipairs(self.items) do
        local itemY = self.y + (i - 1) * (fontHeight + self.spacing)
        if i == self.selectedIndex then
            love.graphics.setColor(unpack(self.selectedColor))
            love.graphics.print("> " .. item, self.x, itemY)
        else
            love.graphics.setColor(unpack(self.unselectedColor))
            love.graphics.print(item, self.x, itemY)
        end
    end
    love.graphics.setColor(1, 1, 1) -- Reset color
end

function Menu:getSelectedItem()
    return self.items[self.selectedIndex]
end
