local musicPlayer = {}

local backGroundMusic = audio.loadSound( "assets/sounds/music/backGroundMusic.wav" )
local gameOverScream = audio.loadSound( "assets/sounds/sfx/screamAudio.wav" )
local gameOverMusic = audio.loadSound( "assets/sounds/music/gameOverMusic.wav" )
--------------------------------
--------------------------------

function musicPlayer.musicStart()
    audio.play( backGroundMusic, {loops = -1} )
end

function musicPlayer.musicStop()
    audio.stop()
end

function musicPlayer.scream()
    audio.play( gameOverScream )
end

function musicPlayer.gameOver()
    audio.play( gameOverMusic )
end

return musicPlayer