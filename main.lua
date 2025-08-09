-- chama as variaveis de config

require('config')

function love.load()

    -- Cria uma nova instância de Personagem
    personagem = Personagem:new()

    -- Cria uma nova instância de Mapa
    mapa = Mapa:new("sprites/mapamenor.png")

    -- Cria uma nova instância de Camera
    camera = Camera:new()
    camera:setMapSize(mapa.image:getWidth() * mapa.scale, mapa.image:getHeight() * mapa.scale)

    -- Carrega o cursor personalizado
    cursor = Cursor:new('sprites/cursor.png') -- Ajuste o fator de escala conforme necessário

    -- Cria uma nova instância de Placar
    placar = Placar:new()

end

function love.keypressed(key)
    if key == "f" then
        isFullscreen = not isFullscreen -- Alterna o estado de tela cheia
        love.window.setFullscreen(isFullscreen) -- Alterna entre tela cheia e janela
    end

    if key == "escape" then -- tecla esc
        love.event.quit()
    end

    if key == "u" then
        camera:toggleFreeMode() -- Alterna o modo de câmera livre
    end
end

function love.wheelmoved(x, y)
    if y > 0 then
        camera:zoom(1.5) -- Zoom in
    elseif y < 0 then
        camera:zoom(-6) -- Zoom out
    end
end

function love.update(dt)
    if isGameStarted then
        personagem:update(dt, camera, mapa)
        camera:update(dt)
        placar:update(dt) -- Atualiza o placar
        if not camera.freeMode then
            camera:setPosition(personagem.x, personagem.y)
        end
    end
end

function love.draw()
    if isGameStarted then
        camera:apply()
        mapa:draw() -- Desenha o mapa primeiro
        personagem:draw() -- Desenha o personagem depois
        camera:reset()
    local currentFPS = love.timer.getFPS() -- desenha o FPS
    love.graphics.print("FPS: " .. currentFPS, 125, 10) -- Display FPS at coordinates (10, 10)

        -- Desenha o minimapa
        mapa:drawMinimap(personagem.x, personagem.y, camera)

        -- Desenha o placar
        placar:draw()

        -- Exibe as coordenadas do personagem
        love.graphics.setColor(1, 1, 1)
        love.graphics.print("X: " .. math.floor(personagem.x) .. " Y: " .. math.floor(personagem.y), 10, 10)
    end
end