
function drawCardImage(image, x, y, scale)
    local imageWidth, imageHeight = image:getDimensions()
    love.graphics.draw(image, x, y, 0,
    (cardWidth() * scale) / imageWidth,
    (cardHeight() * scale) / imageHeight,
    cardWidth() / 2, cardHeight() / 2)
end

function cardWidth()
    local windowWidth = love.graphics.getWidth()
    return math.floor(windowWidth * 0.1)
end

function cardHeight()
    local width = cardWidth()
    return math.floor(width * 1.25)
end
