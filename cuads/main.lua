_G.love = require "love"
-- Load the sprite sheet

local spriteSheet
local quads = {
    w_up = love.graphics.newQuad(0, 0, 16, 16, 128, 32),
    w_down = love.graphics.newQuad(16, 0, 16, 16, 128, 32),
    a_up = love.graphics.newQuad(32, 0, 16, 16, 128, 32),
    a_down = love.graphics.newQuad(48, 0, 16, 16, 128, 32),
    s_up = love.graphics.newQuad(64, 0, 16, 16, 128, 32),
    s_down = love.graphics.newQuad(80, 0, 16, 16, 128, 32),
    d_up = love.graphics.newQuad(96, 0, 16, 16, 128, 32),
    d_down = love.graphics.newQuad(112, 0, 16, 16, 128, 32),
    arrow_up_up = love.graphics.newQuad(0, 16, 16, 16, 128, 32),
    arrow_up_down = love.graphics.newQuad(16, 16, 16, 16, 128, 32),
    arrow_left_up = love.graphics.newQuad(32, 16, 16, 16, 128, 32),
    arrow_left_down = love.graphics.newQuad(48, 16, 16, 16, 128, 32),
    arrow_down_up = love.graphics.newQuad(64, 16, 16, 16, 128, 32),
    arrow_down_down = love.graphics.newQuad(80, 16, 16, 16, 128, 32),
    arrow_right_up = love.graphics.newQuad(96, 16, 16, 16, 128, 32),
    arrow_right_down = love.graphics.newQuad(112, 16, 16, 16, 128, 32),
}

function love.load()
    love.graphics.setBackgroundColor(1, 1, 1, 1)
    love.graphics.setDefaultFilter("nearest", "nearest")

    spriteSheet = love.graphics.newImage("WASD.png")
end

local key_pressed = {
    w = false,
    a = false,
    s = false,
    d = false,
    up = false,
    down = false,
    left = false,
    right = false
}

function love.update(dt)
    key_pressed.w = love.keyboard.isDown("w")
    key_pressed.a = love.keyboard.isDown("a")
    key_pressed.s = love.keyboard.isDown("s")
    key_pressed.d = love.keyboard.isDown("d")
    key_pressed.up = love.keyboard.isDown("up")
    key_pressed.down = love.keyboard.isDown("down")
    key_pressed.left = love.keyboard.isDown("left")
    key_pressed.right = love.keyboard.isDown("right")
end

function love.draw()
    if key_pressed.w then
        love.graphics.draw(spriteSheet, quads.w_down, 200, 200, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.w_up, 200, 200, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.a then
        love.graphics.draw(spriteSheet, quads.a_down, 136, 264, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.a_up, 136, 264, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.s then
        love.graphics.draw(spriteSheet, quads.s_down, 200, 264, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.s_up, 200, 264, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.d then
        love.graphics.draw(spriteSheet, quads.d_down, 264, 264, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.d_up, 264, 264, 0, 4, 4) -- Scaled by 4 for visibility
    end

    -- ARROW KEYS

    if key_pressed.up then
        love.graphics.draw(spriteSheet, quads.arrow_up_down, 200, 50, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.arrow_up_up, 200, 50, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.left then
        love.graphics.draw(spriteSheet, quads.arrow_left_down, 136, 114, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.arrow_left_up, 136, 114, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.down then
        love.graphics.draw(spriteSheet, quads.arrow_down_down, 200, 114, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.arrow_down_up, 200, 114, 0, 4, 4) -- Scaled by 4 for visibility
    end

    if key_pressed.right then
        love.graphics.draw(spriteSheet, quads.arrow_right_down, 264, 114, 0, 4, 4) -- Scaled by 4 for visibility
    else
        love.graphics.draw(spriteSheet, quads.arrow_right_up, 264, 114, 0, 4, 4) -- Scaled by 4 for visibility
    end

end
