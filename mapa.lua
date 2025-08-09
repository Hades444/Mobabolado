local Mapa = {}
Mapa.__index = Mapa

function Mapa:new(imagePath)
    local instance = setmetatable({}, Mapa)
    instance.image = love.graphics.newImage(imagePath)
    instance.image:setFilter("nearest", "nearest") -- Define o filtro de interpolação para "nearest"
    instance.scale = 15 -- Escala do mapa
    instance.minimapScale = 0.2 -- Escala do minimapa
    return instance
end

function Mapa:draw()
    -- Desenhar o mapa
    love.graphics.draw(self.image, 0, 0, 0, self.scale, self.scale)
end

function Mapa:drawMinimap(playerX, playerY, camera)
    -- Desenhar o minimapa
    local minimapWidth = self.image:getWidth() * self.minimapScale
    local minimapHeight = self.image:getHeight() * self.minimapScale
    local minimapX = love.graphics.getWidth() - minimapWidth - 10
    local minimapY = 10

    -- Desenhar a borda preta ao redor do minimapa
    love.graphics.setColor(0, 0, 0)
    love.graphics.rectangle("fill", minimapX - 2, minimapY - 2, minimapWidth + 4, minimapHeight + 4)

    -- Desenhar o minimapa
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(self.image, minimapX, minimapY, 0, self.minimapScale, self.minimapScale)

    -- Desenhar a posição do jogador no minimapa
    local playerMinimapX = minimapX + (playerX / self.scale) * self.minimapScale
    local playerMinimapY = minimapY + (playerY / self.scale) * self.minimapScale

    love.graphics.setColor(1, 0, 0)
    love.graphics.circle("fill", playerMinimapX, playerMinimapY, 6)
    love.graphics.setColor(1, 1, 1)

    -- Desenhar a área de influência da câmera no minimapa
    local cameraMinimapX = minimapX + (camera.x / self.scale) * self.minimapScale - (love.graphics.getWidth() / 2 / self.scale / camera.scale) * self.minimapScale
    local cameraMinimapY = minimapY + (camera.y / self.scale) * self.minimapScale - (love.graphics.getHeight() / 2 / self.scale / camera.scale) * self.minimapScale
    local cameraMinimapWidth = (love.graphics.getWidth() / self.scale / camera.scale) * self.minimapScale
    local cameraMinimapHeight = (love.graphics.getHeight() / self.scale / camera.scale) * self.minimapScale

    love.graphics.setColor(0, 1, 0)
    love.graphics.rectangle("line", cameraMinimapX, cameraMinimapY, cameraMinimapWidth, cameraMinimapHeight)
    love.graphics.setColor(1, 1, 1)
end

return Mapa