

local lib = require'lib.lib'
local sawblades = {}
sawblades.active = {}
sawblades.__index = sawblades

function sawblades:new(x, y, radius)

    local obj = {}
    table.insert(sawblades.active, obj)
    setmetatable(obj, sawblades)
    obj.x = x
    obj.y = y
    obj.radius = radius
    obj.maxLeniency = 150
    obj.leniency = obj.maxLeniency
    obj.baseLerp = 0.0015
    obj.color = {
        r = 0.8,
        g = 0.3,
        b = 0.3,
        a = 0.15
    }
    obj.startColor = obj.color
    return obj
end

function sawblades.update(player)
    for i, v in pairs(sawblades.active) do
        v.x = lib.lerp(v.x, player.x, 0.02)
        v.y = lib.lerp(v.y, player.y, 0.02)
        if lib.distance(v.x, v.y, player.x, player.y) <= player.hitboxRadius + v.radius then
            v.leniency = v.leniency - 1
            v:rgbLerp(0, 0, 0, 0.15)
            if v.leniency == 0 then return true end
        else
            print("FUCKCKKK")
            v.leniency = v.maxLeniency
            v:rgbLerp(0, 0, 0, -0.05)
        end
    end
end

function sawblades.draw()
    for i, v in pairs(sawblades.active) do
        love.graphics.setColor(v.color.r, v.color.g, v.color.b, lib.clamp(v.color.a, 0.2, 0.5))
        love.graphics.circle("fill", v.x, v.y, v.radius)
        love.graphics.setColor(v.color.r + 0.15, v.color.g + 0.15, v.color.b + 0.15, v.color.a)
        love.graphics.circle("line", v.x, v.y, (1 - v.leniency/v.maxLeniency) * v.radius)
    end
end

function sawblades:rgbLerp(r, g, b, a)
    self.color.r = lib.lerp(self.color.r, self.color.r + r, 0.15)
    self.color.g = lib.lerp(self.color.g, self.color.g + g, 0.15)
    self.color.b = lib.lerp(self.color.b, self.color.b + b, 0.15)
    self.color.a = lib.clamp(lib.lerp(self.color.a, self.color.a + a, 0.15), 0.10, 0.55)
end

return sawblades