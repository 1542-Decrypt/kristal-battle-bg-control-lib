BattleBGControlLib = {}

--- Sets values of:
--- 
--- scroll speed;
--- 
--- warp amplitude;
--- 
--- warp speed, better keep it at 1. Other values may give unexpected results.
--- 
--- ease-in time;
function BattleBGControlLib:setDistortionValues(...)
    Game.battle.background:setDistortionValues(...)
end
--- Sets distortion on and off
function BattleBGControlLib:setDistortion(...)
    Game.battle.background:setDistortion(...)
end
--- Changes grid color, receives RGB value and ease-in time.
function BattleBGControlLib:changeGridColor(...)
    Game.battle.background:changeGridColor(...)
end
return BattleBGControlLib