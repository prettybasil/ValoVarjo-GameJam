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
        composer.gotoScene( "scenes.roomC" )
    end
    --print( event.phase )
end

local function rightTouch(event)
    --print( "Right Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomA" )
    end
    --print( event.phase )
end

  local function simpleTask()
    print( "task D done, YAY!" )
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

    --luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room D",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    local taskButton = display.newCircle( sceneGroup, 480, 320, 100 )
    taskButton:addEventListener( "touch", simpleTask )
end

function scene:show( event )
    local sceneGroup = self.view

    display.setDefault( "background", 1, 0.5, 0 )

    print( "Scene D" )
end

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

return scene