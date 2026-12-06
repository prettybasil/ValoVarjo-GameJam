local composer = require("composer")

local scene = composer.newScene()
local musicPlayer = require("scripts.musicPlayer")



local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomA" )
        musicPlayer.musicStart()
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

function scene:create( event )
    local sceneGroup = self.view

    local menuBackground = display.newImageRect(
        sceneGroup,
        "assets/images/backgrounds/menuBackground.jpg",
         display.actualContentWidth,
         display.actualContentHeight
    )
    menuBackground.anchorX = 0
    menuBackground.anchorY = 0

    local startButton = display.newRect( 480, 360, 320, 80 )
    startButton:addEventListener( "touch", leftTouch )
    sceneGroup:insert(startButton)
    startButton.alpha = 0.1

    local quitButton = display.newRect( 480, 470, 220, 60 )
    quitButton:addEventListener( "touch", rightTouch )
    sceneGroup:insert(quitButton)
    quitButton.alpha = 0.1

end

function scene:show( event )
    local sceneGroup = self.view

    print( "Menu" )
end




scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

return scene