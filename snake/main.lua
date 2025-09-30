_G.love = require("love")

local world
local segments = {}
local joints = {}
local numSegments = 10
local segmentLength = 20

function love.load()
    love.window.setMode(800, 600)
    -- Mundo sin gravedad
    world = love.physics.newWorld(0, 0, true)

    local startX, startY = 400, 300
    local prevBody = nil

    for i = 1, numSegments do
        local body = love.physics.newBody(world, startX - (i - 1) * segmentLength, startY, "dynamic")
        body:setFixedRotation(true) -- evita que roten
        local shape = love.physics.newRectangleShape(10, 10)
        local fixture = love.physics.newFixture(body, shape, 1)
        fixture:setFriction(0.5)
        
        table.insert(segments, {
            body = body,
            shape = shape
        })

        if prevBody then
            -- Fixed length
            local joint1 = love.physics.newDistanceJoint(
                prevBody, body,
                prevBody:getX(), prevBody:getY(),
                body:getX(), body:getY(),
                false
            )
            -- Max length (acts as a backup limiter)
            local joint2 = love.physics.newRopeJoint(
                prevBody, body,
                prevBody:getX(), prevBody:getY(),
                body:getX(), body:getY(),
                segmentLength,
                false
            )

            table.insert(joints, joint1)
            table.insert(joints, joint2)
        end

        prevBody = body
    end
end

function love.update(dt)
    world:update(dt)

    -- Mover cabeza hacia el mouse
    local head = segments[1].body
    local mx, my = love.mouse.getPosition()
    local hx, hy = head:getPosition()
    local dx, dy = mx - hx, my - hy
    local len = math.sqrt(dx * dx + dy * dy)
    local speed = 50

    if len > 1 then
        dx, dy = dx / len, dy / len
        head:setLinearVelocity(dx * speed, dy * speed)
    else
        head:setLinearVelocity(0, 0)
    end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    for i, segment in ipairs(segments) do
        local body, shape = segment.body, segment.shape
        love.graphics.polygon("fill", body:getWorldPoints(shape:getPoints()))
    end

    -- Línea entre segmentos (opcional para ver la cuerda)
    love.graphics.setColor(0.2, 1, 0.2)
    for i = 2, #segments do
        local a = segments[i - 1].body
        local b = segments[i].body
        love.graphics.line(a:getX(), a:getY(), b:getX(), b:getY())
    end
end
