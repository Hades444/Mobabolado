local Placar = {}
Placar.__index = Placar

function Placar:new()
    local instance = setmetatable({}, Placar)
    instance.abates = 0
    instance.mortes = 0
    instance.assistencias = 0
    instance.tempo = 0
    return instance
end

function Placar:update(dt)
    self.tempo = self.tempo + dt
end

function Placar:draw()
    -- Desenha o retângulo de fundo com opacidade baixa
    love.graphics.setColor(0, 0, 0, 0.5) -- Preto com 50% de opacidade
    love.graphics.rectangle("fill", 180, 8, 200, 20)

    -- Desenha o texto do placar
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(self.abates, 190, 10)
    love.graphics.print(self.mortes, 220, 10)
    love.graphics.print(self.assistencias, 250, 10)
    love.graphics.print(string.format("%02d:%02d", math.floor(self.tempo / 60), math.floor(self.tempo % 60)), 330, 10)
end

function Placar:incrementarAbates()
    self.abates = self.abates + 1
end

function Placar:incrementarMortes()
    self.mortes = self.mortes + 1
end

function Placar:incrementarAssistencias()
    self.assistencias = self.assistencias + 1
end

return Placar