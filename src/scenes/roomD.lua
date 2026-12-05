local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskDButton
local countDownTimer

local taskDDone = false
local secondsLeft = 10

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

local function gameOverTimer()
    print( secondsLeft )
    countDownTimer.alpha = 1
    countDownTimer.text = secondsLeft
    if not taskDDone then
        if secondsLeft == 0 then
            print( "Game Over!" )
            countDownTimer.text = "Game Over!"
        else
            secondsLeft = secondsLeft -1
        end
    else
        secondsLeft = 10
    end
end


--ajastimen aktivoima funktio, joka nollaa taskin suorittamisen
--(ennen taskia jotta sen timerin scope yltää)
local function taskDReset()
    --print( "reset" )
    taskDDone = false
    taskDButton.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOverD" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskD()
    if not taskDDone then
        print( "task D done, YAY!" )
        taskDButton.alpha = 0.5
        taskDDone = true
        timer.cancel( "gameOverD" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskDReset )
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
        text = "Room D",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    taskDButton = display.newCircle( sceneGroup, 480, 320, 100 )
    taskDButton:addEventListener( "touch", simpleTaskD )

    countDownTimer = display.newText( {
        text = secondsLeft,
        x = 480,
        y = 500,
        fontSize = 52,
        parent = sceneGroup
    } )
    countDownTimer.alpha = 0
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