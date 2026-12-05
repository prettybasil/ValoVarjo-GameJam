local composer = require("composer")

local scene = composer.newScene()

--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä

local taskCButton
local countDownTimer
local backgroundDark

local taskCDone = false
local secondsLeft = 10

--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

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
        composer.gotoScene( "scenes.roomD" )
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
local function taskCReset()
    --print( "reset" )
    taskCDone = false
    taskCButton.alpha = 1
    backgroundDark.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOver" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskC()
    if not taskCDone then
        print( "task C done, YAY!" )
        taskCButton.alpha = 0.5
        backgroundDark.alpha = 0

        taskCDone = true
        timer.cancel( "gameOver" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskCReset )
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

    --luo huoneen nimitekstin
    local roomName = display.newText({
        text = "Room C",
        x = 480,
        y = 60,
        fontSize = 44
    })
    sceneGroup:insert(roomName)

    taskCButton = display.newCircle( sceneGroup, 480, 320, 100 )
    taskCButton:addEventListener( "touch", simpleTaskC )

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

    display.setDefault( "background", 0, 0.5, 0 )

    print( "Scene C" )
end

--------------------------------
--------------------------------

-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

-- Runtime Listenerit: --



--------------------------------
--------------------------------

return scene