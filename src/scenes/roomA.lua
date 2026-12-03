local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskAButton
local taskADone = false

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomD" )
    end
    --print( event.phase )
end

local function rightTouch(event)
    --print( "Right Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomB" )
    end
    --print( event.phase )
end

local function taskAReset()
    --print( "reset" )
    taskADone = false
    taskAButton.alpha = 1
end

local function simpleTaskA()
    if not taskADone then
        print( "task A done, YAY!" )
        taskAButton.alpha = 0.5
        taskADone = true
        timer.performWithDelay( 5000, taskAReset )
    end
end

--------------------------------
--------------------------------

-- Scene Event -funktiot: --

-- kaikki graafiset elemmentit pitää luoda täällä, jotta ne
-- poistuu kohtauksen mukana
-- Muista lisätä kaikkiin assetteihin parentiksi sceneGroup!!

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
        text = "Room A",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    taskAButton = display.newCircle( sceneGroup, 480, 320, 100 )
    taskAButton:addEventListener( "touch", simpleTaskA )
end

function scene:show( event )
    local sceneGroup = self.view

    display.setDefault( "background", 0.5, 0, 0 )

    print( "Scene A" )
end

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

return scene