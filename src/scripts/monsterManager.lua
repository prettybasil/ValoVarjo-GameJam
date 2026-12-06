local monsterManager = {}
local horrorImage

local horrorFace = {
    "assets/images/monsters/horrorFaceA.jpg",
    "assets/images/monsters/monster_vane_FINAL.png",
    "assets/images/monsters/horrorFaceC.png"
}

local function imageHide()
    horrorImage.alpha = 0
end

function monsterManager.gameOver(room)
    horrorImage = display.newImageRect(
        horrorFace[room],
        display.actualContentWidth,
        display.actualContentHeight
    )
    horrorImage.anchorX = 0
    horrorImage.anchorY = 0
    timer.performWithDelay( 1500, imageHide )
end


return monsterManager