-- ESP para llaves 🍪
-- LocalScript en StarterPlayerScripts

if not game:IsLoaded() then game.Loaded:Wait() end
local Workspace = game:GetService("Workspace")

-- CONFIG
local BOX_TRANSPARENCY = 0.45
local SIZE_MULTIPLIER = 1

-- Toggle global
if _G.KEY_BOX_TOGGLE == nil then
    _G.KEY_BOX_TOGGLE = true
else
    _G.KEY_BOX_TOGGLE = not _G.KEY_BOX_TOGGLE
end

if _G.KEY_BOXES == nil then
    _G.KEY_BOXES = {}
end
local boxes = _G.KEY_BOXES

print("ESP Boxes de llaves:", _G.KEY_BOX_TOGGLE and "ACTIVADO ✅" or "DESACTIVADO ❌")

-----------------------------
-- FUNCIONES AUXILIARES
-----------------------------
local function isKey(obj)
    return obj:IsA("Tool") and obj:FindFirstChild("Handle")
end

local function getKeyColor(name)
    name = string.lower(name)
    if string.find(name, "purple") or string.find(name, "morado") or string.find(name, "violeta") then return Color3.fromRGB(170,0,255) end
    if string.find(name, "pink") or string.find(name, "rosa") or string.find(name, "rosado") then return Color3.fromRGB(255,105,180) end
    if string.find(name, "red") or string.find(name, "rojo") then return Color3.fromRGB(255,50,50) end
    if string.find(name, "yellow") or string.find(name, "amarillo") then return Color3.fromRGB(255,255,0) end
    if string.find(name, "blue") or string.find(name, "azul") then return Color3.fromRGB(0,170,255) end
    if string.find(name, "darkblue") or string.find(name, "azul oscuro") then return Color3.fromRGB(0,0,150) end
    if string.find(name, "orange") or string.find(name, "naranja") then return Color3.fromRGB(255,165,0) end
    if string.find(name, "green") or string.find(name, "verde") then return Color3.fromRGB(0,255,0) end
    return Color3.fromRGB(0,170,255)
end

-----------------------------
-- CREAR / REMOVER ESP
-----------------------------
local function addKeyESP(tool)
    if boxes[tool] then
        boxes[tool].Visible = _G.KEY_BOX_TOGGLE
        return
    end
    if not _G.KEY_BOX_TOGGLE then return end

    local handle = tool:FindFirstChild("Handle")
    if not handle then return end

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "KeyESP"
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Transparency = BOX_TRANSPARENCY
    box.Adornee = handle
    box.Size = handle.Size * SIZE_MULTIPLIER
    box.Color3 = getKeyColor(tool.Name)
    box.Visible = true
    box.Parent = handle

    boxes[tool] = box
end

local function removeESP(tool)
    if boxes[tool] then
        boxes[tool]:Destroy()
        boxes[tool] = nil
    end
end

-----------------------------
-- ESCANEAR EXISTENTES
-----------------------------
for _, obj in ipairs(Workspace:GetDescendants()) do
    if isKey(obj) then
        addKeyESP(obj)
    end
end

-----------------------------
-- DETECTAR NUEVAS LLAVES
-----------------------------
Workspace.DescendantAdded:Connect(function(obj)
    if isKey(obj) then
        task.wait(0.1)
        addKeyESP(obj)
    end
end)

Workspace.DescendantRemoving:Connect(function(obj)
    removeESP(obj)
end)

-----------------------------
-- SI EL TOGGLE ES FALSE, DESTRUIR TODOS
-----------------------------
if not _G.KEY_BOX_TOGGLE then
    for tool, box in pairs(boxes) do
        if box then
            box:Destroy()
            boxes[tool] = nil
        end
    end
end
