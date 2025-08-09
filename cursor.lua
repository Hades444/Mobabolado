local Cursor = {}
Cursor.__index = Cursor

function Cursor:new(imagePath)
    local instance = setmetatable({}, Cursor)
    instance.image = love.graphics.newImage(imagePath)
    -- Define o hotspot na ponta do cursor (canto superior esquerdo)
    instance.cursor = love.mouse.newCursor(imagePath, 0, 0)
    love.mouse.setCursor(instance.cursor)
    return instance
end

return Cursor