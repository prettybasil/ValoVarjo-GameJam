local composer = require("composer")

local scene = composer.newScene()

--------------------------------
-- Scene Event -funktiot: --

function scene:create( event )
    local sceneGroup = self.view
    print( "Scene A" )
end

function scene:show( event )
    local sceneGroup = self.view
end

--------------------------------
-- Funktiot: --

local function leftTouch(event)
    print( "Left Door" )
end

local function rightTouch(event)
    print( "Right Door" )
end

--------------------------------
-- UI: --

--vaihdetaan taustan väri jotta scenen vaihtumisen erottaa
display.setDefault( "background", 0, 0, 0.5 )

local roomName = display.newText({
    text = "Room B",
    x = 480,
    y = 320,
    fontSize = 44
})

local leftDoor = display.newRect( 120, 480, 64, 128 )
leftDoor.alpha = 0.5
leftDoor:addEventListener( "touch", leftTouch )

local rightDoor = display.newRect( 840, 480, 64, 128 )
rightDoor:addEventListener( "touch", rightTouch )

--------------------------------
-- Scene Event Listenerit: --

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------------------------------

return scene