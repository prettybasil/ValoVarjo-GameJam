local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskAButton
local countDownTimer

local taskADone = false
local secondsLeft = 10

local flashLight = {
    maskX,
    maskY,
}

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function mouseEvent(event)
    flashLight.x = event.x
    flashLight.y = event.y
end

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

local function gameOverTimer()
    print( secondsLeft )
    countDownTimer.alpha = 1
    countDownTimer.text = secondsLeft
    if not taskADone then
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
local function taskAReset()
    --print( "reset" )
    taskADone = false
    taskAButton.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOver" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskA()
    if not taskADone then
        print( "task A done, YAY!" )
        taskAButton.alpha = 0.5
        taskADone = true
        timer.cancel( "gameOver" )
        countDownTimer.alpha = 0
        secondsLeft = 10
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

    local darkness = display.newRect(
        sceneGroup, display.contentCenterX,
        display.contentCenterY,
        display.actualContentWidth,
        display.actualContentHeight
    )
    darkness:setFillColor(0,0,0)
    darkness.alpha = 0.9

    local flashLightMask = graphics.newMask( "assets/images/mask/darknessMask.png")
    darkness:setMask(flashLightMask)
    flashLightMask.x = flashLight.x
    flashLightMask.y = flashLight.y
    darkness.maskScaleX = 4
    darkness.maskScaleY = 4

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

-- Runtime Listenerit: --

Runtime:addEventListener("mouse", mouseEvent)

--------------------------------
--------------------------------

return scene