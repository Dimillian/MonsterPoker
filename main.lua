require "deck"
require "card"
require "player"
require "menu"

GameState = {
    MAIN_MENU = 1,
    GAME = 2,
    OPTIONS = 3,
}

local gameState = GameState.MAIN_MENU

function love.load()
    player = Player:new()
    ai = Player:new()
    mainMenu = Menu:new(mainMenuItems())
end

function love.update(dt)
    if gameState == GameState.GAME then
        player:update(dt)
    end
end

function love.draw()
    if gameState == GameState.MAIN_MENU then
        mainMenu:draw()
    elseif gameState == GameState.GAME then
        player:draw()
    end
end

function love.keypressed(key)

    if gameState == GameState.MAIN_MENU then
        mainMenu:keypressed(key)
    elseif gameState == GameState.GAME then
        player:keypressed(key)
    end

    if key == "space" then
        if gameState == GameState.MAIN_MENU then
            local item = mainMenu:getSelectedItem()
            if item == MAIN_MENU_ITEMS.START_GAME then
                gameState = GameState.GAME
            elseif item == MAIN_MENU_ITEMS.OPTIONS then
                gameState = GameState.OPTIONS
            elseif item == MAIN_MENU_ITEMS.QUIT then
                love.event.quit()
            end
        end
    elseif key == "escape" then
        if gameState == GameState.GAME or gameState == GameState.OPTIONS then
            gameState = GameState.MAIN_MENU
        elseif gameState == GameState.MAIN_MENU then
            love.event.quit()
        end
    end
end

function love.mousepressed(x, y, button, istouch, presses)
    player:mousepressed(x, y, button, istouch, presses)
end

function love.mousereleased(x, y, button, istouch, presses)
    player:mousereleased(x, y, button, istouch, presses)
end
