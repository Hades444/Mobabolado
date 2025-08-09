local Personagem = {}
Personagem.__index = Personagem

function Personagem:new()
    local instance = setmetatable({}, Personagem)
    instance.x = 750
    instance.y = 17101
    instance.speed = 900 -- pixels por segundo
    instance.targetX = 750 -- Destino inicial
    instance.targetY = 17101

    -- Carrega o spritesheet e configura as animações
    instance.spritesheet = love.graphics.newImage('sprites/p.png')
    instance.spritesheet:setFilter('nearest', 'nearest') -- Define o filtro de escala para "nearest"
    instance.frameWidth = 49
    instance.frameHeight = 56
    instance.scale = 10 -- Fator de escala para aumentar o tamanho do sprite
    instance.animations = {
        up = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 1, currentFrame = 1, timer = 0, duration = 0.1 },
        up_right = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 2, currentFrame = 1, timer = 0, duration = 0.1 },
        right = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 3, currentFrame = 1, timer = 0, duration = 0.1 },
        down_right = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 4, currentFrame = 1, timer = 0, duration = 0.1 },
        down = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 5, currentFrame = 1, timer = 0, duration = 0.1 },
        down_left = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 6, currentFrame = 1, timer = 0, duration = 0.1 },
        left = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 7, currentFrame = 1, timer = 0, duration = 0.1 },
        up_left = { frames = {1, 2, 3, 4, 5, 6}, idleFrame = 7, row = 8, currentFrame = 1, timer = 0, duration = 0.1 }
    }
    
    instance.currentAnimation = instance.animations.down

    -- Variáveis de vida e mana
    instance.health = 100
    instance.maxHealth = 100
    instance.mana = 100
    instance.maxMana = 100

    return instance
end

function Personagem:update(dt, camera, mapa)
    -- Verifica se o botão direito está sendo segurado
    if love.mouse.isDown(2) then
        -- Atualiza o destino para a posição atual do mouse
        self.targetX, self.targetY = camera:mousePosition()
    end

    -- Calcula a direção e a distância até o destino
    local dx = self.targetX - self.x
    local dy = self.targetY - self.y
    local distance = math.sqrt(dx * dx + dy * dy)

    -- Move o personagem em direção ao destino
    if distance > 1 then
        -- Reduz a velocidade conforme o personagem se aproxima do destino
        local moveSpeed = self.speed * dt
        local speedScale = math.min(1, distance / 15) -- Ajustar o divisor (10) para controlar a suavização
        local newX = self.x + (dx / distance) * moveSpeed * speedScale
        local newY = self.y + (dy / distance) * moveSpeed * speedScale

        -- Verifica colisão com as bordas do mapa
        local mapWidth = mapa.image:getWidth() * 15 -- Ajuste a escala conforme necessário
        local mapHeight = mapa.image:getHeight() * 14.8 -- Ajuste a escala conforme necessário

        if newX > 0 and newX < mapWidth then
            self.x = newX
        end

        if newY > 0 and newY < mapHeight then
            self.y = newY
        end

        -- Escolher a animação correta com base no movimento
        local angle = math.atan2(dy, dx)
        local direction = math.deg(angle)

        if direction >= -22.5 and direction < 22.5 then
            self.currentAnimation = self.animations.right
        elseif direction >= 22.5 and direction < 67.5 then
            self.currentAnimation = self.animations.down_right
        elseif direction >= 67.5 and direction < 112.5 then
            self.currentAnimation = self.animations.down
        elseif direction >= 112.5 and direction < 157.5 then
            self.currentAnimation = self.animations.down_left
        elseif direction >= 157.5 or direction < -157.5 then
            self.currentAnimation = self.animations.left
        elseif direction >= -157.5 and direction < -112.5 then
            self.currentAnimation = self.animations.up_left
        elseif direction >= -112.5 and direction < -67.5 then
            self.currentAnimation = self.animations.up
        elseif direction >= -67.5 and direction < -22.5 then
            self.currentAnimation = self.animations.up_right
        end

        -- Atualiza o frame da animação
        self.currentAnimation.timer = self.currentAnimation.timer + dt
        if self.currentAnimation.timer >= self.currentAnimation.duration then
            self.currentAnimation.timer = 0
            self.currentAnimation.currentFrame = self.currentAnimation.currentFrame % #self.currentAnimation.frames + 1
        end
    else
        -- Para o personagem exatamente no destino e define o frame 2 da animação atual
        self.x, self.y = self.targetX, self.targetY
        self.currentAnimation.currentFrame = self.currentAnimation.idleFrame
    end
end

function Personagem:draw()
    -- Desenha o personagem com a animação atual
    local frame
    if self.currentAnimation.currentFrame > #self.currentAnimation.frames then
        -- Se currentFrame não está em frames, use o idleFrame
        frame = self.currentAnimation.idleFrame
    else
        frame = self.currentAnimation.frames[self.currentAnimation.currentFrame]
    end
    local quad = love.graphics.newQuad(
        (frame - 1) * self.frameWidth, (self.currentAnimation.row - 1) * self.frameHeight,
        self.frameWidth, self.frameHeight,
        self.spritesheet:getWidth(), self.spritesheet:getHeight()
    )
    love.graphics.setColor(1, 1, 1, self.opacity or 1) -- Define a opacidade do personagem (padrão 1 se nil)
    love.graphics.draw(self.spritesheet, quad, self.x, self.y, 0, self.scale, self.scale, self.frameWidth / 2, self.frameHeight / 2)

end

function Personagem:setHealth(health)
    self.health = math.max(0, math.min(health, self.maxHealth))
end

function Personagem:setMana(mana)
    self.mana = math.max(0, math.min(mana, self.maxMana))
end

return Personagem