local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function leftTouch(event)
    print( "Left Door" )
    composer.gotoScene( "scenes.roomD" )
end

local function rightTouch(event)
    print( "Right Door" )
    composer.gotoScene( "scenes.roomB" )
end

--------------------------------
--------------------------------

-- Scene Event -funktiot: --

-- kaikki graafiset elemmentit pitää luoda täällä, jotta ne
-- poistuu kohtauksen mukana

function scene:create( event )
    local sceneGroup = self.view

    local leftDoor = display.newRect( 120, 480, 64, 128 )
    leftDoor:setFillColor(1, 0.5, 0)
    leftDoor:addEventListener( "touch", leftTouch )
    sceneGroup:insert(leftDoor)

    local rightDoor = display.newRect( 840, 480, 64, 128 )
    rightDoor:setFillColor(1, 0.5, 0)
    rightDoor:addEventListener( "touch", rightTouch )
    sceneGroup:insert(rightDoor)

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
--------------------------------

-- UI: --

--vaihdetaan taustan väri jotta scenen vaihtumisen erottaa
display.setDefault( "background", 0.5, 0, 0 )
--voidaan hävittää siinä vaiheessa kun on joku
--placeholder kuva scenen taustana

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

return scene