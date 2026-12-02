local composer = require("composer")

local scene = composer.newScene()

--------------------------------
-- Scene Event -funktiot: --

--tehty solar2D dokumentaation composer -pohjan mukaan
--kannattaa verrata siihen niin ymmärtää tätä sotkua ehkä paremmin

--näiden sisälle pitäis saada kaikki graffat ja napit,
--että ne tulee ja menee toimivasti kun sceneä vaihtaa

function scene:create( event )
    local sceneGroup = self.view

    --luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room A",
        x = 480,
        y = 320,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    print( "Scene A" )
end

function scene:show( event )
    local sceneGroup = self.view
end

--------------------------------
-- Funktiot: --


local function leftTouch(event)
    print( "Left Door" )
end

local function rightTouch(event)
    print( "Right Door" )
    composer.hideOverlay()
    composer.gotoScene( "scenes.roomB" )
end

--------------------------------
-- UI: --

--vaihdetaan taustan väri jotta scenen vaihtumisen erottaa
display.setDefault( "background", 0.5, 0, 0 )
--voidaan hävittää siinä vaiheessa kun on joku
--placeholder kuva scenen taustana

--luodaan vasen ja oikea ovi ja tehdään niistä napit
local leftDoor = display.newRect( 120, 480, 64, 128 )
leftDoor:setFillColor(1, 0.5, 0)
leftDoor:addEventListener( "touch", leftTouch )

local rightDoor = display.newRect( 840, 480, 64, 128 )
rightDoor:setFillColor(1, 0.5, 0)
rightDoor:addEventListener( "touch", rightTouch )
--nämä täytyisi saada scene event funktioiden sisälle,
--että napit häviää kohtauksen vaihtuessa

--------------------------------
-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------

return scene