love = require("love")
Personagem = require("player")
Mapa = require("mapa")
Camera = require("camera")
HUD = require("hud")
Cursor = require('cursor')
Placar = require('placar')

isFullscreen = false -- Variável para rastrear o estado de tela cheia
isGameStarted = true -- Variável para rastrear o estado do jogo

-- Configurações iniciais do jogo