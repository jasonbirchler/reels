-- reels.
--
-- @its_your_bedtime
-- llllllll.co/t/reels
--
--
-- hold btn 1 for settings
-- btn 2 play / pause
-- btn 3 rec on/off
--
-- enc 1 - switch track
-- enc 2 - overdub level
-- enc 3 - change speed
--
-- midi cc (params > reels midi)
-- cc 20 new reel
-- cc 21 change reel/track
-- cc 22 play/pause
-- cc 23 arm recording
-- cc 24 playback speed
-- cc 25 overdub volume
-- cc 26 record threshold

local reels = include('reels/lib/libreels')

function init()
  reels.active = true
  reels.init()
end

function key(n,z)
  reels:key(n,z)
end

function enc(n,d)
  reels:enc(n,d)
end

function redraw()
  reels:redraw()
end

function cleanup()
  poll:clear_all()
end
