local Camera = {}
Camera.__index = Camera

function Camera:new()
    local instance = setmetatable({}, Camera)
    instance.x = 0
    instance.y = 0
    instance.scale = 0
    instance.targetScale = 1 -- Escala alvo para zoom suave
    instance.offsetX = 0 -- Deslocamento horizontal
    instance.offsetY = 0 -- Deslocamento vertical
    instance.freeMode = false -- Modo de câmera livre
    instance.deadZone = { width = 1000, height = 850 } -- Área central onde a câmera para
    instance.minScale = 0.2 -- Escala mínima
    instance.maxScale = 3 -- Escala máxima
    instance.mapWidth = 0 -- Largura do mapa
    instance.mapHeight = 0 -- Altura do mapa
    return instance
end

function Camera:setPosition(x, y)
    self.x = x
    self.y = y
end

function Camera:update(dt)
    if self.freeMode then
        local mx, my = love.mouse.getPosition()
        local screenWidth, screenHeight = love.graphics.getWidth(), love.graphics.getHeight()
        local deadZoneX = (screenWidth - self.deadZone.width) / 5
        local deadZoneY = (screenHeight - self.deadZone.height) / 5

        if mx < deadZoneX or mx > deadZoneX + self.deadZone.width or my < deadZoneY or my > self.deadZone.height then
            self.x = self.x + (mx - screenWidth / 2) * dt * 3
            self.y = self.y + (my - screenHeight / 2) * dt * 4
        end
    end

    -- Interpola suavemente entre a escala atual e a escala alvo
    local zoomSpeed = 2 -- Velocidade do zoom
    self.scale = self.scale + (self.targetScale - self.scale) * zoomSpeed * dt

    -- Limita a posição da câmera para não sair dos limites do mapa
    self.x = math.max(0, math.min(self.x, self.mapWidth))
    self.y = math.max(0, math.min(self.y, self.mapHeight))
end

function Camera:apply()
    love.graphics.push()
    love.graphics.scale(self.scale)
    love.graphics.translate(-self.x + love.graphics.getWidth() / 2 / self.scale, -self.y + love.graphics.getHeight() / 2 / self.scale)
end

function Camera:reset()
    love.graphics.pop()
end

function Camera:mousePosition()
    local mx, my = love.mouse.getPosition()
    mx = mx / self.scale + self.x - love.graphics.getWidth() / 2 / self.scale
    my = my / self.scale + self.y - love.graphics.getHeight() / 2 / self.scale
    return mx, my
end

function Camera:toggleFreeMode()
    self.freeMode = not self.freeMode
end

function Camera:zoom(factor)
    self.targetScale = self.targetScale * factor
    if self.targetScale < self.minScale then
        self.targetScale = self.minScale
    elseif self.targetScale > self.maxScale then
        self.targetScale = self.maxScale
    end
end

function Camera:setMapSize(width, height)
    self.mapWidth = width
    self.mapHeight = height
end

return Camera