_G.love = require "love"
local Shader = require "shader"

local shader
local img
local x = 0
local y = 0



function love.load()
    love.filesystem.setIdentity("screenshot_example")
    love.graphics.setDefaultFilter("nearest", "nearest")  -- if you're doing pixel art or want hard edges
    love.filesystem.setIdentity("screenshot_example")
    -- shader code as string
    shader = love.graphics.newShader("shader.glsl")

    -- Optionally send initial values
    shader:send("threshold", 0.9)
    shader:send("ditherSize", 4)
    shader:send("useDither", true)
    shader:send("useThreshold", true)

    -- shader:send("numLevels", 64.0)
    -- shader:send("ditherSize", 4.0)

    img = love.graphics.newImage("img (2).jpg")  -- replace with your image
    Shader.load(img:getWidth(), img:getHeight())

    love.window.setMode(img:getWidth(), img:getHeight())
end

function love.update(dt)
    Shader.update(dt)

    if love.keyboard.isDown("escape") then
        love.event.quit()
    end

    if love.keyboard.isDown("a") then
        x = x + 300 * dt
    end
    if love.keyboard.isDown("d") then
        x = x - 300 * dt
    end
    if love.keyboard.isDown("w") then
        y = y + 300 * dt
    end
    if love.keyboard.isDown("s") then
        y = y - 300 * dt
    end
end

function love.keypressed(key)
    if key == "e" then
        -- Capture the current screen
        love.graphics.captureScreenshot(os.time() .. ".png")
    end
end

function love.draw()
    --Shader:draw(function ()
        love.graphics.clear(1, 1, 1)
        love.graphics.setShader(shader)
        love.graphics.draw(img, x, y, 0, 1, 1)
        love.graphics.setShader()  -- disable for other draws
    --end)
end
