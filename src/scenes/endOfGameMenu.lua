local composer = require("composer")

local scene = composer.newScene()

local musicPlayer = require("scripts.musicPlayer")

--------------------------------
--------------------------------

local startButton
local quitButton
local startGameText

--------------------------------
--------------------------------

local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        musicPlayer.musicStop()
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
    startButton.alpha = 0.5
    startGameText.alpha = 1
end
--------------------------------
--------------------------------

function scene:create( event )
    local sceneGroup = self.view

    local backgroundEnd = display.newImage( sceneGroup, "assets/images/backgrounds/GameOverScreen.PNG" )
    backgroundEnd.anchorX = 0
    backgroundEnd.anchorY = 0

    startButton = display.newRect( 480, 450, 260, 100 )
    startButton.alpha = 0
    startButton:addEventListener( "touch", leftTouch )
    sceneGroup:insert(startButton)

  startGameText = display.newText({
        text = "Back to Menu",
        x = 480,
        y = 450,
        fontSize = 44
    })
    sceneGroup:insert(startGameText)
    startGameText:setFillColor(0,0,0)
    startGameText.alpha = 0

end  

function scene:show( event )
    local sceneGroup = self.view
    
    print( "GameEnd" )
end

--------------------------------
--------------------------------

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------
--------------------------------

timer.performWithDelay( 1000, gameOverScream )
timer.performWithDelay( 3000, gameOverMusic )

return scene