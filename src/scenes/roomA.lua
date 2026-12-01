local composer = require("composer")

local scene = composer.newScene()

--------
---- Scene Event -funktiot: ----

function scene:create( event )
    local sceneGroup = self.view
    print( "Scene A" )
end

function scene:show( event )
    local sceneGroup = self.view
    --vaihdetaan taustan väri jotta scenen vaihtumisen erottaa
    display.setDefault( "background", 1, 0, 0 )
end

--------
---- Funktiot: ----

local function leftTouch(event)
    print( "Left Door" )
end

local function rightTouch(event)
    print( "Right Door" )
end

--------
---- UI: ----

local roomName = display.newText({
    text = "Room A",
    x = 480,
    y = 320,
    fontSize = 44
})

local leftDoor = display.newRect( 120, 480, 64, 128 )
leftDoor:addEventListener( "touch", leftTouch )

local rightDoor = display.newRect( 840, 480, 64, 128 )
rightDoor:addEventListener( "touch", rightTouch )

--------

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )

--------

return scene