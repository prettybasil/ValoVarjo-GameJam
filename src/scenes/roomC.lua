local composer = require("composer")

local scene = composer.newScene()

local physics = require("physics")
--physics.setDrawMode( "hybrid" )
local musicPlayer = require("scripts.musicPlayer")
local monsterManager = require("scripts.monsterManager")
--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskCButton
local countDownTimer
local backgroundDark
local matchstick
local matchFlame
local candle

local taskCDone = false
local secondsLeft = 10

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function mouseEvent(event)
    matchstick.x = event.x
    matchstick.y = event.y
    matchFlame.x = event.x + 64
    matchFlame.y = event.y - 64
end

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomB" )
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
    if not taskCDone then
        if secondsLeft == 0 then
            print( "Game Over!" )
            timer.cancelAll()
            musicPlayer.musicStop()
            monsterManager.gameOver(3)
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
local function taskCReset()
    --print( "reset" )
    taskCDone = false
    candle.alpha = 1
    backgroundDark.alpha = 1
    matchstick.alpha = 1
    matchFlame.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOverC" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskC()
    if not taskCDone then
        print( "task C done, YAY!" )
        candle.alpha = 0
        backgroundDark.alpha = 0
        matchstick.alpha = 0
        matchFlame.alpha = 0

        taskCDone = true
        timer.cancel( "gameOverC" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskCReset )
    end
end

-- kynttilän sytyttäminen
local function onCollision(event)
    if event.phase == "began" then
        timer.performWithDelay( 3000, simpleTaskC, "lightCandle" )
    elseif event.phase == "ended" then
        --print( "too early" )
        timer.cancel( "lightCandle" )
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

    local backgroundC = display.newImage( sceneGroup, "assets/images/backgrounds/pixelartHallway.gif" )
    backgroundC.anchorX = 0
    backgroundC.anchorY = 0
    backgroundDark = display.newImage( sceneGroup, "assets/images/backgrounds/roomCDark.png")
    backgroundDark.anchorX = 0
    backgroundDark.anchorY = 0

    local leftDoor = display.newRect( 88, 376, 96, 200 )
    leftDoor:addEventListener( "touch", leftTouch )
    sceneGroup:insert(leftDoor)
    leftDoor.alpha = 0.1

    local rightDoor = display.newRect( 872, 376, 96, 200 )
    rightDoor:addEventListener( "touch", rightTouch )
    sceneGroup:insert(rightDoor)
    rightDoor.alpha = 0.1

    candle = display.newImage(
        sceneGroup,
        "assets/images/buttons/candle.png"
    )
    candle.anchorX = 0
    candle.anchorY = 0
    --luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room C",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    taskCButton = display.newCircle( sceneGroup, 685, 220, 50 )
    taskCButton.alpha = 0

    matchstick = display.newRect( sceneGroup, 480, 520, 16, 128 )
    matchstick.rotation = 45

    matchFlame = display.newCircle( sceneGroup, 544, 456, 32 )
    matchFlame:setFillColor(1, 0.5, 0)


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

    physics.start()
    physics.setGravity( 0, 0 )

    physics.addBody( taskCButton, "static", {radius = 50, isSensor = true} )
    taskCButton.id = "taskCButton"

    physics.addBody( matchFlame, "dynamic", {radius = 32} )
    matchFlame:addEventListener("collision", onCollision)
    matchFlame.id = "matchFlame"

    display.setDefault( "background", 0, 0.5, 0 )

    print( "Scene C" )
end

function scene:hide( event )
    local sceneGroup = self.view

    physics.pause()
end

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )

--------------------------------
--------------------------------

-- Runtime Listenerit: --

Runtime:addEventListener("mouse", mouseEvent)

--------------------------------
--------------------------------

return scene