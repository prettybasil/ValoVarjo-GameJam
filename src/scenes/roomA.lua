local composer = require("composer")
local scene = composer.newScene()
math.randomseed(os.time())

local musicPlayer = require("scripts.musicPlayer")
local monsterManager = require("scripts.monsterManager")
--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskAButton
local countDownTimer
local darkness

local taskADone = false
local secondsLeft = 60

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function mouseEvent(event)
    darkness.maskX = event.x - 480
    darkness.maskY = event.y - 320
end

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
            timer.cancelAll()
            musicPlayer.musicStop()
            monsterManager.gameOver(1)
            composer.gotoScene( "scenes.endOfGameMenu")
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
    darkness.alpha = 0.9
    taskAButton.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOverA" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskA()
    if not taskADone then
        print( "task A done, YAY!" )
        darkness.alpha = 0
        taskAButton.alpha = 0.5
        taskADone = true

        timer.cancel( "gameOverA" )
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

    local backgroundA = display.newImageRect(
        sceneGroup,
        "assets/images/backgrounds/roomABackground.jpg",
        display.actualContentWidth,
        display.actualContentHeight
    )
    backgroundA.anchorX = 0
    backgroundA.anchorY = 0

    local leftDoor = display.newRect( 115, 220, 60, 100 )
    leftDoor:addEventListener( "touch", leftTouch )
    sceneGroup:insert(leftDoor)
    leftDoor.alpha = 0.5

    local rightDoor = display.newRect( 845, 270, 60, 100 )
    rightDoor:addEventListener( "touch", rightTouch )
    sceneGroup:insert(rightDoor)
    rightDoor.alpha = 0.5

    --luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room A",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    taskAButton = display.newImageRect( sceneGroup, "assets/images/buttons/lantern.jpg", 48, 72 )
    taskAButton:addEventListener( "touch", simpleTaskA )

    darkness = display.newRect(
        sceneGroup,
        display.contentCenterX,
        display.contentCenterY,
        display.actualContentWidth,
        display.actualContentHeight
    )
    darkness:setFillColor(0,0,0)
    darkness.alpha = 0.9

    local flashLightMask = graphics.newMask( "assets/images/mask/darknessMask.png")
    darkness:setMask(flashLightMask)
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
    taskAButton.x = math.random(140, 820)
    taskAButton.y = math.random(50, 590)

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