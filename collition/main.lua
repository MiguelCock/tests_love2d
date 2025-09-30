_G.love = require "love"

local world
local groundBody, groundShape, groundFixture
local boxBody, boxShape, boxFixture
local canJump = true
local isOnGround = false
local jumpTimer = 0
local maxJumpTime = 0.2 -- Tiempo máximo que se puede mantener el salto (en segundos)
local isJumping = false

function love.load()
    love.window.setTitle("Physics World Example")
    love.window.setMode(800, 600)

    world = love.physics.newWorld(0, 9.81 * 2000, true)

    -- Ground
    groundBody = love.physics.newBody(world, 400, 550, "static")
    groundShape = love.physics.newRectangleShape(800, 50)
    groundFixture = love.physics.newFixture(groundBody, groundShape)

    -- Box
    boxBody = love.physics.newBody(world, 400, 100, "dynamic")
    boxShape = love.physics.newRectangleShape(50, 50)
    boxFixture = love.physics.newFixture(boxBody, boxShape, 1)
end

function love.update(dt)
    if love.keyboard.isDown("escape") then
        love.event.quit()
    end

    local _, y = boxBody:getLinearVelocity()
    local speed = 500
    if love.keyboard.isDown("a") then
        boxBody:setLinearVelocity(-speed, y) -- Apply a force to the left
    elseif  love.keyboard.isDown("d") then
        boxBody:setLinearVelocity(speed, y) -- Apply a force to the right
    else
        boxBody:setLinearVelocity(0, y)
    end

    -- Verificar si estamos tocando el suelo
    local contacts = boxBody:getContacts()
    isOnGround = false
    for _, contact in ipairs(contacts) do
        if contact:isTouching() then
            local fixtureA, fixtureB = contact:getFixtures()
            if (fixtureA == groundFixture and fixtureB == boxFixture) or
               (fixtureA == boxFixture and fixtureB == groundFixture) then
                isOnGround = true
                break
            end
        end
    end

    -- Resetear canJump si estamos en el suelo
    if isOnGround then
        canJump = true
    end

    -- Saltar solo si podemos y presionamos la tecla
    if (love.keyboard.isDown("up") or love.keyboard.isDown("w")) and canJump and isOnGround then
        boxBody:applyLinearImpulse(0, -2000)
        canJump = false
    end

    world:update(dt)
end

function love.draw()
    -- Draw ground
    love.graphics.setColor(0.28, 0.63, 0.05)
    love.graphics.polygon("fill", groundBody:getWorldPoints(groundShape:getPoints()))

    -- Draw box
    love.graphics.setColor(0.76, 0.18, 0.05)
    love.graphics.polygon("fill", boxBody:getWorldPoints(boxShape:getPoints()))
end
