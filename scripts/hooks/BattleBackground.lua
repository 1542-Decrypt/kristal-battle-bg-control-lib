---@class BattleBackground
---
---@field grid_color Color Color of the grid. Defaults to DELTARUNE's generic purple. <br>For consistency between sprite's end color and set color, change your sprite color to white / shades of it.
---
---@field grid_distort_amp number How distorted the background will be.
---@field grid_distort_speed number How fast background will warp.
---@field grid_distortion boolean Should grid be distorted.
---
---@field setDistortion fun(...) Set or Remove distortion shader.
---@field changeGridColor fun(...) Smoothly change grid color.<br> IMPORTANT: Color values range between 0 and 1 being 0 and 255 respectfully. <br> Divide by 255 every time you write it in a 255 format.
---@field setDistortionValues fun(...) Smoothly change distortion shader values.

local BattleBackground, super = HookSystem.hookScript(BattleBackground)
local shader = Assets.getShader("distortion")

function BattleBackground:init()
    super.init(self)

    -- Always false by default
    self.grid_distortion = false
    -- Move speed is already set in BattleBackground. If you wish to change base speed of ALL encounters, you can do it there.
    -- Dont set amplification bigger than 0.030, it gets super wonky past that number.
    self.grid_distort_amp = 0.005
    -- Never set past 1.2-1.3. Gets really wonky too.
    self.grid_distort_speed = 1
    -- Default DELTARUNE grid color.
    self.grid_color = {66/255, 0, 66/255}

    -- Don't touch it.
    self.timer = self:addChild(Timer())

    self:changeGridColor(self.grid_color, 0.1)
end
---@param value boolean Enable or Disable the shader.
function BattleBackground:setDistortion(value)
    self.grid_distortion = value
    
    local target_dist_amp = self.grid_distort_amp

    if (self.grid_distortion) then
        self.grid_distort_amp = 0
        self.timer:tween(1.0, self, { grid_distort_amp = target_dist_amp })
        self:addFX(ShaderFX(shader, {
            ["time"] = function() return Kristal.getTime() end,
            ["amplitude"] = function() return self.grid_distort_amp end,
            ["speed"] = function() return self.grid_distort_speed end
        }), "distortion")
    else 
        if (self:getFX("distortion") ~= nil) then
            self:removeFX("distortion")
        end
    end
end

-- COPYPASTED FROM SOURCE BattleBackground.lua with small tweaks to allow custom colors.
function BattleBackground:drawBackground()

    -- Draw the black background
    Draw.setColor(0, 0, 0, self.alpha)
    love.graphics.rectangle("fill", -10, -10, SCREEN_WIDTH + 20, SCREEN_HEIGHT + 20)

    -- Draw the background grid
    local background = Assets.getTexture("ui/battle/background")

    Draw.setColor(self.grid_color[1], self.grid_color[2], self.grid_color[3], self.alpha / 2)
    Draw.drawWrapped(background, true, true, MathUtils.round(-100 + self.position), MathUtils.round(-100 + self.position))
    Draw.setColor(self.grid_color[1], self.grid_color[2], self.grid_color[3], self.alpha)
    Draw.drawWrapped(background, true, true, MathUtils.round(-200 - self.position2), MathUtils.round(-210 - self.position2))
end

---@param color? Color Target Grid Color. Defaults to DELTARUNE's purple color.
---@param time? number Time of the ease-in. Defaults to 1.0
function BattleBackground:changeGridColor(color, time)
    local easetime = time or 1.0
    local targetcolor = color or {66/255, 0, 66/255}
    self.timer:tween(easetime, self, { grid_color = targetcolor }) 
end

---@param scroll? number Target speed of background scroll. Defaults to its original value.
---@param amplitude? number Target amplitude of background distortion. Defaults to its original value.
---@param distspeed? number Target speed of background distortion. Defaults to its original value.
---@param time? number Time of the ease-in. Defaults to 1.0;
function BattleBackground:setDistortionValues(scroll, amplitude, distspeed, time)

    local time = time or 1.0
    local scroll = scroll or 1
    local amp = amplitude or 0.005
    local distspeed = distspeed or 1.0

    if (self.move_speed ~= scroll) then 
        self.timer:tween(time, self, { move_speed = scroll }) 
    end

    if (self.grid_distort_amp ~= amp) then 
        self.timer:tween(time, self, { grid_distort_amp = amp })
    end

    if (self.grid_distort_speed ~= distspeed) then 
        self.timer:tween(time, self, { grid_distort_speed = distspeed })
    end
end

return BattleBackground