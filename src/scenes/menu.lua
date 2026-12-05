local composer = require("composer")

local scene = composer.newScene()



local function leftTouch(event)
    --print( "Left Door" )
    if event.phase == "began" then
        composer.gotoScene( "scenes.roomA" )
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

function scene:create( event )
    local sceneGroup = self.view

    local startButton = display.newRect( 480, 250, 200, 100 )
    startButton:addEventListener( "touch", leftTouch )
    sceneGroup:insert(startButton)

    local quitButton = display.newRect( 480, 500, 200, 100 )
    quitButton:addEventListener( "touch", rightTouch )
    sceneGroup:insert(quitButton)

    --luo huoneen nimitekstin
    local Menutext = display.newText({
        text = "Main Menu",
        x = 480,
        y = 60,
        fontSize = 44
    })
    
    sceneGroup:insert(Menutext)

  local startGameText = display.newText({
        text = "StartGame",
        x = 480,
        y = 250,
        fontSize = 44
    })
    startGameText:setFillColor(0,0,0)
    sceneGroup:insert(startGameText)


    local quitGametext = display.newText({
        text = "QuitGame",
        x = 480,
        y = 500,
        fontSize = 44
    })
    quitGametext:setFillColor(0,0,0)
    sceneGroup:insert(quitGametext)
    
end   

function scene:show( event )
    local sceneGroup = self.view

    display.setDefault( "background", 0.0, 0, 0 )
    
    print( "Menu" )
end




scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

return scene