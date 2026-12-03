local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomA" )
    end
    --print( event.phase )
end

local function rightTouch(event)
    --print( "Right Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomC" )
    end
    --print( event.phase )
end

--------------------------------
--------------------------------

-- Scene Event -funktiot: --

-- kaikki graafiset elemmentit pitää luoda täällä, jotta ne
-- poistuu kohtauksen mukana

function scene:create( event )
    local sceneGroup = self.view

    local leftDoor = display.newRect( 120, 480, 64, 128 )
    leftDoor:addEventListener( "touch", leftTouch )
    sceneGroup:insert(leftDoor)

    local rightDoor = display.newRect( 840, 480, 64, 128 )
    rightDoor:addEventListener( "touch", rightTouch )
    sceneGroup:insert(rightDoor)

    -- luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room B",
        x = 480,
        y = 320,
        fontSize = 44
    })
    sceneGroup:insert(roomName)
end

function scene:show( event )
    local sceneGroup = self.view

    display.setDefault( "background", 0, 0, 0.5 )

    print( "Scene B" )
end

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

return scene