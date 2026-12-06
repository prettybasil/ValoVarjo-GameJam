
local composer = require("composer")
local scene = composer.newScene()

local function nextScene()
    composer.gotoScene( "scenes.roomA" )
end


function scene:create( event )
    local sceneGroup = self.view

    display.newText( {
        text ="You find yourself deep in unfamiliar woods as the shadows start to grow longer and creep up on you. Standing on the grounds of an old seemingly forgotten building you hear a twig snap and see unfamiliar movement in the shadows. The old building might just save your life if you keep the lights on. ",
        x = 480,
        y = 500,
        fontSize = 52,
        parent = sceneGroup
    } )

end

function scene:show( event )
    local sceneGroup = self.view

    print( "prologue" )
end

timer.performWithDelay( 10000, nextScene )


scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

return scene