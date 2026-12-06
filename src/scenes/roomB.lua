local composer = require("composer")

local scene = composer.newScene()
local musicPlayer = require("scripts.musicPlayer")
local monsterManager = require("scripts.monsterManager")

--------------------------------
--------------------------------

-- Muuttujat:

-- taskien muuttujat täytyy todnäk kaikki julistaa täällä ensin,
-- muuten funktioiden scope ei riitä
local roomName
local sceneGroup
local randomNumber

local countDownTimer
local blueBottle
local redBottle
local yellowBottle
local greenbottle

local taskBDone = false
local secondsLeft = 10

local backgroundCDark



local instructionsList = {"Pick green", "Pick blue", "Pick red","Pick yellow"}



--------------------------------
--------------------------------

-- Funktiot: --

-- ennen Scene event -funktioita, jotta niiden sisäiset assetit
-- on funktioille näkyvissä

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
       display.remove( roomName )
        composer.gotoScene( "scenes.roomA" )
    end
    --print( event.phase )
end

local function rightTouch(event)
    --print( "Right Door" )
    if event.phase == "began" then
        display.remove( roomName )
        composer.gotoScene( "scenes.roomC" )
    end
    --print( event.phase )
end

local function gameOverTimer()
    print( secondsLeft )
    countDownTimer.alpha = 1
    countDownTimer.text = secondsLeft
    if not taskBDone then
        if secondsLeft == 0 then
            print( "Game Over!" )
            timer.cancelAll()
            countDownTimer.text = "Game Over!"
            musicPlayer.musicStop()
            monsterManager.gameOver(2)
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
local function taskBReset()
    --print( "reset" )
    taskBDone = false
    greenbottle.alpha = 1
    blueBottle.alpha = 1
    redBottle.alpha = 1
    yellowBottle.alpha = 1
    backgroundCDark.alpha = 1
    timer.performWithDelay( 1000, gameOverTimer, 11, "gameOverB" )
end

-- taskin suorittamista kuvaava esimerkkifunktio
local function simpleTaskB()
    if not taskBDone and randomNumber == 2 then
        print( "task A done, YAY!" )
        blueBottle.alpha =0.5
        backgroundCDark.alpha = 0
        taskBDone = true

       timer.cancel( "gameOverB" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskBReset )
    end
end

local function simpleTaskB1()
    if not taskBDone and randomNumber == 1  then 
        print( "task A done, YAY!" )
        greenbottle.alpha = 0.5
        backgroundCDark.alpha = 0
        taskBDone = true

        timer.cancel( "gameOverB" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskBReset )
    end
end

local function simpleTaskB2()
    if not taskBDone and randomNumber == 3 then
        redBottle.alpha = 0.5
        backgroundCDark.alpha = 0
        taskBDone = true

        timer.cancel( "gameOverB" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskBReset )
    end
end

local function simpleTaskB3()
    if not taskBDone and randomNumber == 4  then
        print( "task A done, YAY!" )
        yellowBottle.alpha = 0.5
        backgroundCDark.alpha = 0
        taskBDone = true

        timer.cancel( "gameOverB" )
        countDownTimer.alpha = 0
        secondsLeft = 10
        timer.performWithDelay( 5000, taskBReset )
    end
end

--------------------------------
--------------------------------

-- Scene Event -funktiot: --

-- kaikki graafiset elemmentit pitää luoda täällä, jotta ne
-- poistuu kohtauksen mukana
-- Muista lisätä kaikkiin assetteihin parentiksi sceneGroup!!

function scene:create( event )
     sceneGroup = self.view
     local backgroundC = display.newImage( sceneGroup, "assets/images/backgrounds/AlchemistRoom_Light_FINAL.PNG" )
    backgroundC.anchorX = 0
    backgroundC.anchorY = 0
    backgroundCDark = display.newImage( sceneGroup, "assets/images/backgrounds/AlchemistRoom_Dark_FINAL.PNG")
    backgroundCDark.anchorX = 0
    backgroundCDark.anchorY = 0

    local leftDoor = display.newRect( 55, 280, 120, 300 )
    leftDoor.alpha = 0.1
    leftDoor.rotation = -3
    leftDoor:addEventListener( "touch", leftTouch )
    sceneGroup:insert(leftDoor)

    local rightDoor = display.newRect( 905, 280, 120, 300 )
    rightDoor.alpha = 0.1
    rightDoor.rotation = 3
    rightDoor:addEventListener( "touch", rightTouch )
    sceneGroup:insert(rightDoor)

    

    
   blueBottle = display.newImageRect("assets/images/bottles/blue_bottle.PNG",100,100)
   blueBottle.x,blueBottle.y = 380, 320
   sceneGroup:insert(blueBottle)
   blueBottle:addEventListener( "touch", simpleTaskB )

  greenbottle = display.newImageRect("assets/images/bottles/green_bottle.PNG",100,100)
  greenbottle.x,greenbottle.y = 240, 320
  sceneGroup:insert(greenbottle)
  greenbottle:addEventListener( "touch", simpleTaskB1 )

  redBottle = display.newImageRect("assets/images/bottles/red_bottle.PNG",100,100)
  redBottle.x, redBottle.y = 720, 320
  sceneGroup:insert(redBottle)
  redBottle:addEventListener( "touch", simpleTaskB2 )

   yellowBottle = display.newImageRect("assets/images/bottles/yellow_bottle.PNG",100,100)
   yellowBottle.x,yellowBottle.y = 580, 320
   sceneGroup:insert(yellowBottle)
   yellowBottle:addEventListener( "touch", simpleTaskB3 )
 

 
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
     sceneGroup = self.view
     local phase = event.phase

     if (phase == "will") then
         display.setDefault( "background", 0, 0, 0.5 )
         randomNumber = math.random(#instructionsList)
          print(randomNumber)

        roomName = display.newText({
        text = instructionsList[randomNumber],
        x = 480,
        y = 60,
        fontSize = 44
    })
         sceneGroup:insert(roomName)
     end
 
  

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