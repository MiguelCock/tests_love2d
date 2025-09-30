-- main.lua
local love = require("love")

local ps -- the ParticleSystem

function love.load()
  love.window.setTitle("LÖVE Particles - minimal")

  -- Create a tiny round particle image on the fly (no asset file needed).
  local size = 16
  local data = love.image.newImageData(size, size)
  data:mapPixel(function(x, y, r, g, b, a)
    local cx, cy = (x - size/2 + 0.5), (y - size/2 + 0.5)
    local dist = math.sqrt(cx*cx + cy*cy)
    local alpha = dist <= (size*0.45) and 1 or 0
    return 1, 1, 1, alpha
  end)
  local img = love.graphics.newImage(data)
  img:setFilter("linear", "linear")

  -- Create the particle system
  ps = love.graphics.newParticleSystem(img, 1024) -- (texture, buffer)

  -- Core behavior
  ps:setParticleLifetime(0.4, 1.2)           -- seconds (min, max)
  ps:setEmissionRate(0)                      -- we'll emit manually on click
  ps:setSizes(0.6, 0.2)                      -- start big -> shrink
  ps:setSizeVariation(1)
  ps:setSpeed(120, 260)                      -- pixels/second
  ps:setLinearDamping(1.5, 2.2)              -- slow down over time
  ps:setSpread(math.rad(70))                 -- cone spread
  ps:setDirection(-math.pi / 2)              -- upwards by default
  ps:setEmissionArea("ellipse", 12, 6, 0, true)
  ps:setRotation(0, math.pi * 2)
  ps:setSpin( -2, 2 )
  ps:setRadialAcceleration(-40, -10)         -- slight suction
  ps:setTangentialAcceleration(-20, 20)

  -- Color over lifetime (tints). RGBA are 0..1 in LÖVE 11.x
  ps:setColors(
    1, 0.9, 0.6, 1,   -- warm start
    1, 0.4, 0.2, 0.6, -- mid
    0.2, 0.1, 0.0, 0  -- fade out
  )

  -- Start with emitter at screen center
  ps:setPosition(love.graphics.getWidth()/2, love.graphics.getHeight()/2)
end

function love.update(dt)
  ps:update(dt)
  -- Follow mouse while left button held: continuous emission
  if love.mouse.isDown(1) then
    local mx, my = love.mouse.getPosition()
    ps:setPosition(mx, my)
    ps:emit(30) -- burst per frame while held
  end
end

function love.draw()
  love.graphics.clear(0.08, 0.09, 0.11) -- background
  love.graphics.draw(ps)
  love.graphics.print("Hold left mouse: bursts\nClick right mouse: explosion", 10, 10)
end

-- Right-click for one-shot explosion
function love.mousepressed(x, y, button)
  if button == 2 then
    ps:setPosition(x, y)
    ps:setSpread(math.rad(360))
    ps:setSpeed(220, 420)
    ps:emit(180)
    -- restore cone settings after the burst
    ps:setSpread(math.rad(70))
    ps:setSpeed(120, 260)
  end
end
