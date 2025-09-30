_G.love = require "love"

local world
local anchorBody, swingingBody
local ropeJoint
local anchorShape, anchorFixture
local boxShape, boxFixture

function love.load()
    love.window.setMode(800, 600)
    world = love.physics.newWorld(0, 9.81 * 64, true)

    -- Anchor (static)
    anchorBody = love.physics.newBody(world, 400, 200, "static")
    anchorShape = love.physics.newCircleShape(10)
    anchorFixture = love.physics.newFixture(anchorBody, anchorShape)

    -- Swinging box (dynamic)
    swingingBody = love.physics.newBody(world, 100, 300, "dynamic")
    boxShape = love.physics.newRectangleShape(40, 40)
    boxFixture = love.physics.newFixture(swingingBody, boxShape, 1)

    -- Create rope joint between the anchor and box
    ropeJoint = love.physics.newRopeJoint(
        anchorBody, swingingBody,
        anchorBody:getX(), anchorBody:getY(),
        swingingBody:getX(), swingingBody:getY(),
        200, -- Max length of the rope in pixels
        false -- collideConnected
    )
end

function love.update(dt)
    world:update(dt)
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    -- Draw rope
    love.graphics.setLineWidth(2)
    love.graphics.line(
        anchorBody:getX(), anchorBody:getY(),
        swingingBody:getX(), swingingBody:getY()
    )

    -- Draw anchor
    love.graphics.setColor(0, 0.8, 0)
    love.graphics.circle("fill", anchorBody:getX(), anchorBody:getY(), anchorShape:getRadius())

    -- Draw box
    love.graphics.setColor(0.8, 0.2, 0.2)
    love.graphics.polygon("fill", swingingBody:getWorldPoints(boxShape:getPoints()))
end
