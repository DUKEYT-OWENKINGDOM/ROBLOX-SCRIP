--==================================================
-- 🧍 SERVICES
--==================================================
local Players = game:GetService("Players")
local player = Players.LocalPlayer

--==================================================
-- 🎨 R6 BODY COLOR (WHITE)
--==================================================
local COLOR = {
    Head      = Color3.fromRGB(255,255,255),
    Torso     = Color3.fromRGB(255,255,255),
    LeftArm   = Color3.fromRGB(255,255,255),
    RightArm  = Color3.fromRGB(255,255,255),
    LeftLeg   = Color3.fromRGB(255,255,255),
    RightLeg  = Color3.fromRGB(255,255,255),
}

local function applyBodyColor(char)
    local bodyColors = char:FindFirstChildOfClass("BodyColors")
    if not bodyColors then
        bodyColors = Instance.new("BodyColors")
        bodyColors.Parent = char
    end

    bodyColors.HeadColor3      = COLOR.Head
    bodyColors.TorsoColor3    = COLOR.Torso
    bodyColors.LeftArmColor3  = COLOR.LeftArm
    bodyColors.RightArmColor3 = COLOR.RightArm
    bodyColors.LeftLegColor3  = COLOR.LeftLeg
    bodyColors.RightLegColor3 = COLOR.RightLeg

    local parts = {
        ["Head"] = COLOR.Head,
        ["Torso"] = COLOR.Torso,
        ["Left Arm"] = COLOR.LeftArm,
        ["Right Arm"] = COLOR.RightArm,
        ["Left Leg"] = COLOR.LeftLeg,
        ["Right Leg"] = COLOR.RightLeg,
    }

    for name, col in pairs(parts) do
        local part = char:FindFirstChild(name)
        if part then
            part.Color = col
            part.Material = Enum.Material.SmoothPlastic
        end
    end
end

--==================================================
-- 🎩 ACCESSORY FUNCTION
--==================================================
local function addAccessory(char, parentPartName, name, meshId, textureId, cframe, scale)
    local parentPart = char:WaitForChild(parentPartName)

    local acc = Instance.new("Accessory")
    acc.Name = name
    acc.AccessoryType = Enum.AccessoryType.Hat
    acc.Parent = char

    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(1,1,1)
    handle.CanCollide = false
    handle.Massless = true
    handle.Parent = acc

    local mesh = Instance.new("SpecialMesh")
    mesh.MeshId = meshId
    mesh.TextureId = textureId
    mesh.Scale = scale or Vector3.new(1,1,1)
    mesh.Parent = handle

    local weld = Instance.new("Weld")
    weld.Part0 = parentPart
    weld.Part1 = handle
    weld.C0 = cframe
    weld.Parent = handle
end

--==================================================
-- 👕 SHIRT / PANTS
--==================================================
local function addShirt(char, id)
    local shirt = char:FindFirstChildOfClass("Shirt") or Instance.new("Shirt", char)
    shirt.ShirtTemplate = "rbxassetid://" .. id
end

local function addPants(char, id)
    local pants = char:FindFirstChildOfClass("Pants") or Instance.new("Pants", char)
    pants.PantsTemplate = "rbxassetid://" .. id
end

--==================================================
-- ✅ APPLY ALL
--==================================================
local function applyAll(char)
    applyBodyColor(char)

    -- 🎩 หมวก 6 อัน
    addAccessory(char,"Head","Horns",
        "rbxassetid://15342928691","rbxassetid://15342957953",
        CFrame.new(0,0.9,0))

    addAccessory(char,"Head","WM Emo BW Cap",
        "rbxassetid://103271282127655","rbxassetid://92201714055106",
        CFrame.new(0,0.35,0.05))

    addAccessory(char,"Head","Valk",
        "rbxassetid://83487943665219","rbxassetid://101121337118531",
        CFrame.new(0,0.9,0.27))

    addAccessory(char,"Head","3D Evil Fang Smile V3",
        "rbxassetid://97449122812583","rbxassetid://89035446210279",
        CFrame.new(0,-0.25,-0.55))

    addAccessory(char,"Head","White head",
        "rbxassetid://13953154271","rbxassetid://13953154297",
        CFrame.new(0,0,0))

    addAccessory(char,"Head","Shadow half head",
        "rbxassetid://14156677253","rbxassetid://14160073134",
        CFrame.new(0,0.29,0))

    -- 🧣 ผ้าพันคอ
    addAccessory(char,"Head","BufandaNegra",
        "rbxassetid://16332029352","rbxassetid://16337743271",
        CFrame.new(0.2,-0.41,-0.09))

    -- 🦾 ไหล่ซ้าย (R6)
    addAccessory(char,"Left Arm","Left Shoulder Rock",
        "rbxassetid://134558568291042","rbxassetid://110719211696893",
        CFrame.new(-0.3,1.4,0.1))

    -- 👕 เสื้อ / กางเกง
    addShirt(char,115882037007953)
    addPants(char,15901064828)
end

--==================================================
-- ▶️ RUN ONCE
--==================================================
if player.Character then
    applyAll(player.Character)
end

--==================================================
-- 🔔 CREDIT (BOTTOM / LAST)
--==================================================
local StarterGui = game:GetService("StarterGui")
pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "MOVESET Loaded!",
        Text = "made by DUKEYT | OWENKINGDOM FB",
        Icon = "rbxassetid://86953545033598",
        Duration = 4
    })
end)
