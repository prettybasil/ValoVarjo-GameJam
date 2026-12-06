local composer = require("composer")

local scene = composer.newScene()

local musicPlayer = require("musicPlayer")

--------------------------------
--------------------------------

local startButton
local quitButton

--------------------------------
--------------------------------

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.menu" )
    end
    --print( event.phase )
end

local function rightTouch(event)
    --print( "Right Door" )
    if event.phase == "began" then
        os.exit()
    end
    --print( event.phase )
end

local function gameOverScream()
    musicPlayer.scream()
end

local function gameOverMusic()
    musicPlayer.gameOver()
    startButton.alpha = 1
    quitButton.alpha = 1
end
--------------------------------
--------------------------------

function scene:create( event )
    local sceneGroup = self.view

    startButton = display.newRect( 480, 250, 200, 100 )
    startButton.alpha = 0
    startButton:addEventListener( "touch", leftTouch )
    sceneGroup:insert(startButton)

    quitButton = display.newRect( 480, 500, 200, 100 )
    quitButton.alpha = 0
    quitButton:addEventListener( "touch", rightTouch )
    sceneGroup:insert(quitButton)

    --luo huoneen nimitekstin
    local Menutext = display.newText({
        text = "GameOver!!!",
        x = 480,
        y = 60,
        fontSize = 44
    })
    
    sceneGroup:insert(Menutext)

  local startGameText = display.newText({
        text = "PlayAgain",
        x = 480,
        y = 250,
        fontSize = 44
    })
    sceneGroup:insert(startGameText)
    startGameText:setFillColor(0,0,0)


    local quitGametext = display.newText({
        text = "QuitGame",
        x = 480,
        y = 500,
        fontSize = 44
    })
    sceneGroup:insert(quitGametext)
    quitGametext:setFillColor(0,0,0)
    
end   

function scene:show( event )
    local sceneGroup = self.view

    display.setDefault( "background", 0.1, 0, 0 )
    
    print( "GameEnd" )
end

--------------------------------
--------------------------------

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

timer.performWithDelay( 1000, gameOverScream )
timer.performWithDelay( 2500, gameOverMusic )

return scene