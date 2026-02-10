-- Donald's Factory Game Implementation

-- Conveyor belt system
local conveyorBelt = Instance.new('Part')
conveyorBelt.Size = Vector3.new(20, 1, 5)
conveyorBelt.Position = Vector3.new(0, 0, 0)
conveyorBelt.Anchored = true
conveyorBelt.Parent = game.Workspace

function moveDoll(doll)
    if doll:IsA('Model') then
        local direction = Vector3.new(0, 0, -1)
        doll:Move(direction * 10)
    end
end

-- Doll spawning system
function spawnDoll()
    local doll = Instance.new('Model')
    local dollPart = Instance.new('Part')
    dollPart.Size = Vector3.new(2, 3, 1)
    dollPart.Color = Color3.new(1, 0, 0)
    dollPart.Parent = doll
    doll.Parent = game.Workspace
    moveDoll(doll)
end

-- Quality control sorting
function qualityControl(doll)
    local quality = math.random(1, 10)
    if quality > 5 then
        print('Doll passed quality control')
    else
        print('Doll failed quality control')
        doll:Destroy()
    end
end

-- Strike system
local strikes = 0
function incrementStrikes()
    strikes = strikes + 1
    print('Current strikes: ' .. strikes)
end

-- Respawn mechanic
function respawnDoll(doll)
    if doll:IsA('Model') then
        wait(5) -- wait for respawn
        spawnDoll()
    end
end

-- Atmospheric elements
local atmosphere = Instance.new('Sky')
atmosphere.Skybox = 'rbxassetid://123456' -- add your sky asset ID here
atmosphere.Parent = game.Lighting

-- Main loop function
while true do
    spawnDoll()
    wait(3) -- wait time between each spawn
end