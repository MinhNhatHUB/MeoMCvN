---@source Оrіgіnal Соԁе Dеоbfusсаtеԁ Вy LeаκD
---@see https://leakd.fr

local httpService = game:GetService("HttpService")
local guiService = game:GetService("GuiService")
local virtualUser = game:GetService("VirtualUser")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local statsService = game:GetService("Stats")
local teleportService = game:GetService("TeleportService")
local userInputService = game:GetService("UserInputService")
local lighting = game:GetService("Lighting")
local coreGui = game:GetService("CoreGui")
local players2, localPlayer, v1, runService2, v2

do
  local v3 = { [77900175935766] = true, [109001332046330] = true, [103482638954920] = true }
  players2 = players
  localPlayer = players2.LocalPlayer

  if not v3[game.PlaceId] then
    pcall(function()
      localPlayer:Kick([[
[MEOMC HUB - ERROR 268]
This game is not supported!]])
    end)
    return
  end

  v1 = game.PlaceId == 77900175935766
  runService2 = runService
  v2 = statsService
end

workspace:FindFirstChildOfClass("Terrain")
local currentCamera = workspace.CurrentCamera
local playerGui = localPlayer:WaitForChild("PlayerGui")

local function f1(object)
  local function f2()
    object.Parent = coreGui
  end

  if not pcall(f2) or not object.Parent then
    object.Parent = playerGui
  end
end

for _, value in ipairs({
  "MeoMCHubNoel_CleanHeaderTest", "MeoMCHubV1", "MeoMCStatsFloating", "MeoMCShowDieGUI",
  "MeoMCAimFloating", "MeoMCAutoKillPlayerHud", "MeoMCTargetLootGunHud", "MeoMCHitboxFloating",
  "MeoMCSusLoading", "WelcomeToMeoMCHub", "MeoMCWelcomeDark5s", "MeoMCTracerFallbackGui",
  "MeoMC2DEspGui", "SingleTestAutoLootGun", "TestAutoLootGunGui", "MeoMC_Test_GunESP_Gui",
  "MeoMC_Test_PlayAgain_1Func", "MeoMC_Test_AutoPlayAgain", "MeoMC_Test_Replay_Toggle",
  "MeoMC_ReplayScan_Menu", "MeoMC_ReplayScan_Boxes",
}) do
  for _, value2 in ipairs({ coreGui, playerGui }) do
    pcall(function()
      local findFirstChild = value2:FindFirstChild(value)

      if findFirstChild then
        findFirstChild:Destroy()
      end
    end)
  end
end

pcall(function()
  local meoMCMainSafeFloor = workspace:FindFirstChild("MeoMC_Main_SafeFloor")

  if meoMCMainSafeFloor then
    meoMCMainSafeFloor:Destroy()
  end
end)
local color = Color3.fromRGB(0, 145, 255)
local color2 = Color3.fromRGB(58, 64, 76)
local window

do
  local ok, result = pcall(function()
    return loadstring(
      game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
    )()
  end)

  if not ok or not result then
    warn("WindUI: Failed to load")
    return
  end

  window = result:CreateWindow({
    Title = "MeoMC Hub Noel",
    Icon = "swords",
    Author = "MeoMC Team • V2.0",
    Folder = "MeoMCHubConfig",
    Size = UDim2.fromOffset(520, 360),
    Transparent = true,
    Theme = "Dark",
    Accent = color,
  })
end

pcall(function()
  if window.SetAccentColor then
    window:SetAccentColor(color)
  end
end)

local function f3(toggle, value3)
  if not toggle then
    return
  end

  pcall(function()
    for _, value4 in ipairs({
      toggle.Instance, toggle.Frame, toggle.Root, toggle.Button, toggle.Toggle, toggle.Holder,
    }) do
      if typeof(value4) == "Instance" then
        for _, value5 in ipairs(value4:GetDescendants()) do
          local lower = string.lower(value5.Name)

          if value5:IsA("UIStroke") then
            value5.Color = value3 and color or Color3.fromRGB(75, 82, 96)
          elseif value5:IsA("GuiObject")
            and not value5:IsA("TextLabel")
            and (string.find(lower, "toggle", 1, true) or string.find(lower, "switch", 1, true)
              or string.find(lower, "indicator", 1, true) or string.find(lower, "fill", 1, true)
              or string.find(lower, "active", 1, true) or string.find(lower, "check", 1, true)) then
            value5.BackgroundColor3 = value3 and color or color2
          end
        end
      end
    end
  end)
end

local v4, v5, v6, rounded, rounded2, map, map2, vector

do
  local function f4()
  end

  v4 = false
  v5 = {
    Name = false,
    Distance = false,
    Health = false,
    EspGun = false,
    FullBrightEnabled = false,
    FullBrightValue = 50,
    RemoveFog = false,
    ShowAimHud = false,
    AimLockEnabled = false,
    HitboxEnabled = false,
    ShowFPS = true,
    ShowPing = true,
    ShowServerTime = true,
    AntiAfk = true,
    AntiDisconnect = true,
    InfZoom = false,
    CameraShakerRemover = false,
    AutoReconnect = true,
    AutoFarmPlayer = false,
    AutoKillEngaged = false,
    AutoFarm = false,
    AutoJoinGame = false,
    AutoReplay = false,
    NoClip = true,
    SafeMode = false,
    TargetLootGun = false,
    InfJump = false,
    GhostMode = false,
    WaterWalk = false,
    TpFollow = false,
    Spectate = false,
    VXFFixLag = false,
    WalkSpeedEnabled = false,
    WalkSpeedValue = 20,
    JumpPowerEnabled = false,
    JumpPowerValue = 50,
    FOVEnabled = false,
    FOVValue = 70,
  }
  v6 = tick()
  rounded = 60
  rounded2 = 0
  map = {}
  map2 = {}
  vector = Vector3.new(4.5, 4.5, 4.5)
end

local function f5()
  if v4 then
    return
  end

  local copy = table.clone(v5)
  copy.AimLockEnabled = false

  pcall(function()
    if shared then
      shared.MeoMCHubAutoSave = copy
    end
  end)
  pcall(function()
    if writefile then
      writefile("MeoMC_Hub_AutoSave.json", httpService:JSONEncode(copy))
    end
  end)
end

local map3

do
  map3 = {}
  local jsonDecode

  local function f6()
    if readfile and isfile and isfile("MeoMC_Hub_AutoSave.json") then
      jsonDecode = httpService:JSONDecode(readfile("MeoMC_Hub_AutoSave.json"))
    end
  end

  if type(jsonDecode) ~= "table" and shared and type(shared.MeoMCHubAutoSave) == "table" then
    jsonDecode = shared.MeoMCHubAutoSave
  end

  if type(jsonDecode) == "table" then
    for key, value6 in pairs(jsonDecode) do
      if v5[key] ~= nil then
        v5[key] = value6
      end
    end

    if jsonDecode.BrightnessSliderEnabled ~= nil then
      v5.FullBrightEnabled = not not jsonDecode.BrightnessSliderEnabled
    end

    if jsonDecode.BrightnessSliderValue ~= nil then
      v5.FullBrightValue = tonumber(jsonDecode.BrightnessSliderValue) or 50
    end

    if jsonDecode.AutoLootGun ~= nil then
      v5.TargetLootGun = not not jsonDecode.AutoLootGun
    end
  end

  v5.NoClip = true
  v5.SafeMode = false
  v5.AimLockEnabled = false
  v5.AutoReplay = not not v5.AutoReplay
  v5.WalkSpeedValue = math.clamp(tonumber(v5.WalkSpeedValue) or 20, 16, 40)
  v5.JumpPowerValue = math.clamp(tonumber(v5.JumpPowerValue) or 50, 50, 90)
  v5.FOVValue = math.clamp(tonumber(v5.FOVValue) or 70, 70, 120)
end

local function getToggle(p1, ui, key2, p2)
  local callback = ui.Callback
  ui.Value = not not v5[key2]
  local toggle2

  function ui.Callback(p3)
    local v7 = not not p3
    f3(toggle2, v7)
    v5[key2] = v7
    f5()

    if callback then
      pcall(callback, v7)
    end

    if p2 then
      pcall(p2, v7)
    end
  end

  toggle2 = p1:Toggle(ui)
  f3(toggle2, ui.Value)
  map[key2] = function(p4)
    local v8 = not not p4
    v5[key2] = v8
    f3(toggle2, v8)
    pcall(function()
      if toggle2.Set then
        toggle2:Set(v8)
      elseif toggle2.SetValue then
        toggle2:SetValue(v8)
      end
    end)
    f5()

    if p2 then
      pcall(p2, v8)
    end
  end
  return toggle2
end

local meoMC2DEspGui = Instance.new("ScreenGui")
meoMC2DEspGui.Name = "MeoMC2DEspGui"
meoMC2DEspGui.ResetOnSpawn = false
meoMC2DEspGui.IgnoreGuiInset = true
meoMC2DEspGui.DisplayOrder = 950

f1(meoMC2DEspGui)
local highest = 0
local list = {}

local function connect(frame)
  frame.Active = true
  local inputBegan = frame.InputBegan
  local v9, v10, position, position2, cframe
  inputBegan:Connect(function(p5)
    if not v9
      and (p5.UserInputType == Enum.UserInputType.MouseButton1
        or p5.UserInputType == Enum.UserInputType.Touch) then
      local position3 = p5.Position
      local position4 = frame.Position

      v9 = true
      v10 = p5
      position = position3
      position2 = position4
      frame:SetAttribute("IsDraggingHud", true)
      highest = highest + 1
      local currentCamera2 = workspace.CurrentCamera

      if currentCamera2 then
        cframe = currentCamera2.CFrame
      end
    end
  end)
  userInputService.InputChanged:Connect(function(input)
    if v9
      and input == v10
      and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
      local v11 = input.Position - position
      local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        or Vector2.new(1280, 720)
      local x = frame.AbsoluteSize.X > 0 and frame.AbsoluteSize.X or frame.Size.X.Offset
      local y = frame.AbsoluteSize.Y > 0 and frame.AbsoluteSize.Y or frame.Size.Y.Offset

      frame.Position = UDim2.new(position2.X.Scale, math.clamp(
        position2.X.Offset + v11.X, 0, math.max(0, viewportSize.X - x)
      ), position2.Y.Scale, math.clamp(
        position2.Y.Offset + v11.Y, 0, math.max(0, viewportSize.Y - y)
      ))
      local cframe2 = cframe
      local currentCamera3 = workspace.CurrentCamera

      if cframe2 and currentCamera3 and currentCamera3.CameraType == Enum.CameraType.Custom then
        local lookVector = cframe.LookVector

        if lookVector.Magnitude > 0.001 then
          currentCamera3.CFrame = CFrame.lookAt(
            currentCamera3.CFrame.Position, currentCamera3.CFrame.Position + lookVector.Unit
          )
        end
      end
    end
  end)

  local function f7(p6)
    if v9 and (not p6 or p6 == v10) then
      v9 = false
      v10 = nil
      position = nil
      position2 = nil
      cframe = nil
      frame:SetAttribute("IsDraggingHud", false)
      highest = math.max(0, highest - 1)
    end
  end

  userInputService.InputEnded:Connect(function(input2)
    if input2 == v10 then
      f7(input2)
    end
  end)
  userInputService.TouchEnded:Connect(function(part)
    if part == v10 then
      f7(part)
    end
  end)
end

local function makeScreenGui(name, displayOrder, p7, p8, p9, p10)
  local screenGui = Instance.new("ScreenGui")
  screenGui.Name = name
  screenGui.ResetOnSpawn = false
  screenGui.DisplayOrder = displayOrder

  f1(screenGui)

  local frame2 = Instance.new("Frame")
  frame2.Size = p10 and UDim2.new(0, 114, 0, 0) or UDim2.new(0, 114, 0, 58)
  frame2.AutomaticSize = p10 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
  frame2.Position = UDim2.new(0, p7, 0, p8)
  frame2.BackgroundColor3 = Color3.fromRGB(9, 12, 22)
  frame2.BackgroundTransparency = 0.14
  frame2.BorderSizePixel = 0
  frame2.Active = true
  frame2.Visible = p9 ~= false
  frame2.Parent = screenGui

  Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 8)

  local instance = Instance.new("UIStroke", frame2)
  instance.Color = color
  instance.Thickness = 1.2

  connect(frame2)
  table.insert(list, frame2)
  return frame2
end

local v12

do
  v12 = makeScreenGui("MeoMCStatsFloating", 998, 16, 146, true, true)

  local instance2 = Instance.new("UIListLayout", v12)
  instance2.HorizontalAlignment = Enum.HorizontalAlignment.Center
  instance2.SortOrder = Enum.SortOrder.LayoutOrder
  instance2.Padding = UDim.new(0, 1)

  local instance3 = Instance.new("UIPadding", v12)
  local udim = UDim.new(0, 2)
  local udim2 = UDim.new(0, 4)

  instance3.PaddingTop = udim
  instance3.PaddingBottom = udim2
end

local instance4 = Instance.new("TextLabel", v12)
instance4.Size = UDim2.new(1, 0, 0, 14)
instance4.BackgroundTransparency = 1
instance4.Text = "STATS"

local gothamBold = Enum.Font.GothamBold

instance4.TextColor3 = color
instance4.TextSize = 8.5

local function makeTextLabel(text)
  local instance5 = Instance.new("Frame", v12)
  instance5.Size = UDim2.new(1, -8, 0, 13)
  instance5.BackgroundTransparency = 1

  local instance6 = Instance.new("TextLabel", instance5)
  instance6.Size = UDim2.new(0.46, 0, 1, 0)
  instance6.BackgroundTransparency = 1
  instance6.Text = text

  local color3 = Color3.fromRGB(148, 163, 184)
  local gothamMedium = Enum.Font.GothamMedium
  local left = Enum.TextXAlignment.Left

  instance6.TextColor3 = color3
  instance6.TextSize = 8.5
  instance6.Font = gothamMedium
  instance6.TextXAlignment = left

  local instance7 = Instance.new("TextLabel", instance5)
  local udim3 = UDim2.new(0.54, 0, 1, 0)
  local udim4 = UDim2.new(0.46, 0, 0, 0)

  instance7.Size = udim3
  instance7.Position = udim4
  instance7.BackgroundTransparency = 1
  instance7.Text = "--"

  local color4 = Color3.fromRGB(248, 250, 252)
  local gothamBold2 = Enum.Font.GothamBold
  local right = Enum.TextXAlignment.Right

  instance7.TextColor3 = color4
  instance7.TextSize = 8.5
  instance7.Font = gothamBold2
  instance7.TextXAlignment = right

  return instance7
end

instance4.Font = gothamBold
local fps = makeTextLabel("FPS:")
local ping = makeTextLabel("Ping:")
local v13 = makeTextLabel("Time:")

local function f8()
  local rounded3 = math.floor(tick() - v6)
  fps.Parent.Visible = not not v5.ShowFPS
  ping.Parent.Visible = not not v5.ShowPing
  v13.Parent.Visible = not not v5.ShowServerTime
  fps.Text = tostring(rounded)
  ping.Text = tostring(rounded2) .. " ms"
  v13.Text = string.format("%02dm %02ds", math.floor(rounded3 / 60), rounded3 % 60)
  v12.Visible = not not (v5.ShowFPS or v5.ShowPing or v5.ShowServerTime)
end

local frame3, instance8

do
  frame3 = makeScreenGui("MeoMCTargetLootGunHud", 1002, 138, 146, false, false)
  instance8 = Instance.new("TextLabel", frame3)
  local udim5 = UDim2.new(1, -6, 0, 13)
  local udim6 = UDim2.new(0, 3, 0, 2)

  instance8.Size = udim5
  instance8.Position = udim6
end

do
  instance8.BackgroundTransparency = 1
  instance8.Text = "LOOT GUN"

  local gothamBold3 = Enum.Font.GothamBold

  instance8.TextColor3 = color
  instance8.TextSize = 8
  instance8.Font = gothamBold3
end

local instance9

do
  instance9 = Instance.new("TextLabel", frame3)
  local udim7 = UDim2.new(1, -8, 0, 14)
  local udim8 = UDim2.new(0, 4, 0, 16)

  instance9.Size = udim7
  instance9.Position = udim8
end

do
  instance9.BackgroundTransparency = 1
  instance9.Text = "Gun: None"

  local color5 = Color3.fromRGB(248, 250, 252)
  local gothamBold4 = Enum.Font.GothamBold
  local left2 = Enum.TextXAlignment.Left

  instance9.TextColor3 = color5
  instance9.TextSize = 8
  instance9.Font = gothamBold4
  instance9.TextXAlignment = left2
end

local instance10

do
  instance10 = Instance.new("TextButton", frame3)
  local udim9 = UDim2.new(1, -8, 0, 21)
  local udim10 = UDim2.new(0, 4, 0, 32)

  instance10.Size = udim9
  instance10.Position = udim10
end

do
  instance10.BackgroundColor3 = color
  instance10.Text = "TP Gun"

  local color6 = Color3.fromRGB(10, 15, 25)
  local gothamBold5 = Enum.Font.GothamBold

  instance10.TextColor3 = color6
  instance10.TextSize = 8.5
  instance10.Font = gothamBold5
end

local v14, instance11

do
  instance10.BorderSizePixel = 0
  Instance.new("UICorner", instance10).CornerRadius = UDim.new(0, 5)
  v14 = makeScreenGui("MeoMCAimFloating", 996, 16, 214, false, false)
  instance11 = Instance.new("TextLabel", v14)
  local udim11 = UDim2.new(1, -6, 0, 13)
  local udim12 = UDim2.new(0, 3, 0, 2)

  instance11.Size = udim11
  instance11.Position = udim12
end

do
  instance11.BackgroundTransparency = 1
  instance11.Text = "MEOAIMBOT"

  local gothamBold6 = Enum.Font.GothamBold

  instance11.TextColor3 = color
  instance11.TextSize = 8
  instance11.Font = gothamBold6
end

local instance12

do
  instance12 = Instance.new("TextLabel", v14)
  local udim13 = UDim2.new(1, -8, 0, 13)
  local udim14 = UDim2.new(0, 4, 0, 16)

  instance12.Size = udim13
  instance12.Position = udim14
end

do
  instance12.BackgroundTransparency = 1
  instance12.Text = "Target: None"

  local color7 = Color3.fromRGB(248, 250, 252)
  local gothamMedium2 = Enum.Font.GothamMedium

  instance12.TextColor3 = color7
  instance12.TextSize = 8
  instance12.Font = gothamMedium2
end

local instance13

do
  instance13 = Instance.new("TextButton", v14)
  local udim15 = UDim2.new(1, -8, 0, 20)
  local udim16 = UDim2.new(0, 4, 0, 33)
  local color8 = Color3.fromRGB(235, 50, 50)

  instance13.Size = udim15
  instance13.Position = udim16
  instance13.BackgroundColor3 = color8
end

do
  instance13.Text = "AIM: OFF"
  local color9 = Color3.new(1, 1, 1)
  local gothamBold7 = Enum.Font.GothamBold

  instance13.TextColor3 = color9
  instance13.TextSize = 8
  instance13.Font = gothamBold7
end

local v15, instance14

do
  instance13.BorderSizePixel = 0
  Instance.new("UICorner", instance13).CornerRadius = UDim.new(0, 5)
  v15 = makeScreenGui("MeoMCAutoKillPlayerHud", 1001, 138, 214, false, false)
  instance14 = Instance.new("TextLabel", v15)
  local udim17 = UDim2.new(1, -6, 0, 12)
  local udim18 = UDim2.new(0, 3, 0, 1)

  instance14.Size = udim17
  instance14.Position = udim18
end

do
  instance14.BackgroundTransparency = 1
  instance14.Text = "AUTO KILL"

  local gothamBold8 = Enum.Font.GothamBold

  instance14.TextColor3 = color
  instance14.TextSize = 7.8
  instance14.Font = gothamBold8
end

local instance15

do
  instance15 = Instance.new("TextLabel", v15)
  local udim19 = UDim2.new(0.45, 0, 0, 11)
  local udim20 = UDim2.new(0, 4, 0, 13)

  instance15.Size = udim19
  instance15.Position = udim20
end

do
  instance15.BackgroundTransparency = 1
  instance15.Text = "OFF"

  local color10 = Color3.fromRGB(248, 113, 113)
  local gothamBold9 = Enum.Font.GothamBold
  local left3 = Enum.TextXAlignment.Left

  instance15.TextColor3 = color10
  instance15.TextSize = 7.5
  instance15.Font = gothamBold9
  instance15.TextXAlignment = left3
end

local instance16

do
  instance16 = Instance.new("TextLabel", v15)
  local udim21 = UDim2.new(1, -8, 0, 11)
  local udim22 = UDim2.new(0, 4, 0, 24)

  instance16.Size = udim21
  instance16.Position = udim22
end

do
  instance16.BackgroundTransparency = 1
  instance16.Text = "<35%: None"

  local color11 = Color3.fromRGB(248, 250, 252)
  local gothamMedium3 = Enum.Font.GothamMedium
  local left4 = Enum.TextXAlignment.Left

  instance16.TextColor3 = color11
  instance16.TextSize = 7.2
  instance16.Font = gothamMedium3
  instance16.TextXAlignment = left4
end

local instance17

do
  instance17 = Instance.new("TextButton", v15)
  local udim23 = UDim2.new(1, -8, 0, 18)
  local udim24 = UDim2.new(0, 4, 0, 36)
  local color12 = Color3.fromRGB(235, 50, 50)

  instance17.Size = udim23
  instance17.Position = udim24
  instance17.BackgroundColor3 = color12
end

do
  instance17.Text = "KILL: OFF"
  local color13 = Color3.new(1, 1, 1)
  local gothamBold10 = Enum.Font.GothamBold

  instance17.TextColor3 = color13
  instance17.TextSize = 7.8
  instance17.Font = gothamBold10
end

instance17.BorderSizePixel = 0
local new = Instance.new

local function f9(p11)
  local character = localPlayer.Character

  if not character then
    return
  end

  for _, value7 in ipairs(character:GetDescendants()) do
    if value7:IsA("BasePart") then
      if p11 then
        if value7.CanCollide then
          value7.CanCollide = false
        end
      elseif value7.Name ~= "HumanoidRootPart"
        and (value7.Name == "Head" or value7.Name == "Torso" or value7.Name == "UpperTorso"
          or value7.Name == "LowerTorso") then
        if not value7.CanCollide then
          value7.CanCollide = true
        end
      end
    end
  end
end

local v16 = new("UICorner", instance17)
local map4

local function f10(key3, p12)
  if not key3 or not key3.Parent then
    return
  end

  local v17 = map4[key3]

  if p12 then
    if key3.CanCollide ~= true then
      key3.CanCollide = true
    end

    if key3.Transparency ~= 0.6 then
      key3.Transparency = 0.6
    end
  elseif v17 then
    if key3.CanCollide ~= v17.CanCollide then
      key3.CanCollide = v17.CanCollide
    end

    if key3.Transparency ~= v17.Transparency then
      key3.Transparency = v17.Transparency
    end
  end
end

v16.CornerRadius = UDim.new(0, 5)
local part2

local function f11(humanoidRootPart)
  if not humanoidRootPart then
    return 0
  end

  local raycastParams = RaycastParams.new()
  raycastParams.FilterType = Enum.RaycastFilterType.Exclude

  local filterDescendantsInstances = {}

  if localPlayer.Character then
    table.insert(filterDescendantsInstances, localPlayer.Character)
  end

  if part2 then
    table.insert(filterDescendantsInstances, part2)
  end

  raycastParams.FilterDescendantsInstances = filterDescendantsInstances
  local raycast = workspace:Raycast(Vector3.new(
    humanoidRootPart.Position.X, humanoidRootPart.Position.Y + 10, humanoidRootPart.Position.Z
  ), Vector3.new(0, -1500, 0), raycastParams)
  return raycast and raycast.Position.Y or 0
end

local function f12(descendant)
  if not descendant or not descendant:IsA("BasePart") then
    return false
  end

  if descendant.Material == Enum.Material.Water then
    return true
  end

  local lower2 = descendant.Name:lower()
  return lower2:find("water") or lower2:find("river") or lower2:find("sea")
    or lower2:find("ocean") or lower2:find("lake")
end

local function makePart(x2, p13, z)
  if not part2 or not part2.Parent then
    part2 = Instance.new("Part")
    local meoMCMainSafeFloor2 = part2
    local part3 = part2
    local part4 = part2
    local part5 = part2
    meoMCMainSafeFloor2.Name = "MeoMC_Main_SafeFloor"
    part3.Anchored = true
    part4.CanCollide = true
    part5.Transparency = 1
    local part6 = part2
    local part7 = part2
    local part8 = part2
    local vector2 = Vector3.new(140, 2, 140)
    local smoothPlastic = Enum.Material.SmoothPlastic
    local v18 = workspace
    part6.Size = vector2
    part7.Material = smoothPlastic
    part8.Parent = v18
  end

  part2.Position = Vector3.new(x2, p13, z)
end

local v19, v20

local function destroy()
  if part2 and part2.Parent then
    part2:Destroy()
  end

  part2 = nil
  v19 = nil
  v20 = nil
end

local cframe3

local function findFirstChild2(p14)
  local character2 = localPlayer.Character
  local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
  local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

  if p14 then
    if humanoidRootPart2 then
      cframe3 = cframe3 or humanoidRootPart2.CFrame
      v20 = f11(humanoidRootPart2) + 150
      v19 = v20 - 3.1
      makePart(humanoidRootPart2.Position.X, v19, humanoidRootPart2.Position.Z)
      local zero = Vector3.zero
      local zero2 = Vector3.zero

      humanoidRootPart2.AssemblyLinearVelocity = zero
      humanoidRootPart2.AssemblyAngularVelocity = zero2
      humanoidRootPart2.CFrame = CFrame.new(
        humanoidRootPart2.Position.X, v20, humanoidRootPart2.Position.Z
      ) * humanoidRootPart2.CFrame.Rotation
    end

    if humanoid then
      humanoid.PlatformStand = false
    end
  else
    destroy()

    if humanoidRootPart2 and cframe3 then
      pcall(function()
        local zero3 = Vector3.zero
        local zero4 = Vector3.zero

        humanoidRootPart2.AssemblyLinearVelocity = zero3
        humanoidRootPart2.AssemblyAngularVelocity = zero4
        humanoidRootPart2.CFrame = cframe3
      end)
    end

    cframe3 = nil
  end
end

map4 = {}
local list2 = {}
local flag = false

local function f13(descendant2)
  if f12(descendant2) and not map4[descendant2] then
    map4[descendant2] = {
      CanCollide = descendant2.CanCollide,
      Transparency = descendant2.Transparency,
    }
    table.insert(list2, descendant2)

    if v5.WaterWalk then
      pcall(f10, descendant2, true)
    end
  end
end

local live = {}
local v21 = 0

local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
overlapParams.MaxParts = 100

local function f14()
  for key4, value8 in pairs(live) do
    if key4 and key4.Parent then
      pcall(function()
        if v5.WaterWalk and map4[key4] then
          f10(key4, true)
        else
          local transparency = value8.Transparency
          local canCollide = value8.CanCollide

          key4.Transparency = transparency
          key4.CanCollide = canCollide
        end
      end)
    end

    live[key4] = nil
  end
end

local f15

local function f16(humanoidRootPart3)
  local now = os.clock()

  if now - v21 < 0.15 then
    return
  end

  v21 = now
  overlapParams.FilterDescendantsInstances = localPlayer.Character and { localPlayer.Character }
    or {}
  local getPartBoundsInRadius = workspace:GetPartBoundsInRadius(
    humanoidRootPart3.Position, 12, overlapParams
  )
  local seen = {}

  for i = 1, #getPartBoundsInRadius do
    local instance18 = getPartBoundsInRadius[i]

    if instance18:IsA("BasePart") and instance18.Anchored and not f15(instance18) then
      seen[instance18] = true

      if not live[instance18] then
        live[instance18] = {
          Transparency = instance18.Transparency,
          CanCollide = instance18.CanCollide,
        }
      end

      if instance18.Transparency ~= 0.85 or instance18.CanCollide ~= false then
        pcall(function()
          instance18.Transparency = 0.85
          instance18.CanCollide = false
        end)
      end
    end
  end

  for key5 in pairs(live) do
    if not seen[key5] or f15(key5) then
      if key5 and key5.Parent then
        local v22 = live[key5]

        local function f17()
          if v5.WaterWalk and map4[key5] then
            f10(key5, true)
          else
            local transparency2 = v22.Transparency
            local canCollide2 = v22.CanCollide

            key5.Transparency = transparency2
            key5.CanCollide = canCollide2
          end
        end
      end

      live[key5] = nil
    end
  end
end

function f15(key6)
  return v5.WaterWalk and (map4[key6] or f12(key6))
end

local items = {
  "AK47", "AML80", "Amerigun", "Aug", "AWP", "Barret", "Blaster", "DMR", "G3", "G36", "Garand",
  "Henry", "M4", "M14", "M16", "M110", "Musket", "Sniper", "MP5", "P90", "Sterling", "Tommy",
  "Uzi", "CZ75", "Flintlock", "Gumblade", "Hyperlaser", "Luger", "M1911", "Magnum", "Mouser",
  "Quadshooter", "Raygun", "Revolver", "Socom", "Benelli", "Blunderbuss", "Doublebarrel",
  "Striker", "Trenchgun", "BBgun", "Desertstorm", "Flamethrower", "Minigun", "Railgun",
  "Rainbowgun", "RPG", "Steamgun", "AT40",
}

local function getGsub(gunName)
  return tostring(gunName or ""):lower():gsub("[%s%-_]+", "")
end

local v23 = {}

for _, value9 in ipairs(items) do
  local gsub = getGsub(value9)

  if gsub ~= "" then
    v23[gsub] = value9
  end
end

local function findFirstChild3(obj)
  if not obj or not obj.Parent then
    return nil
  elseif obj:IsA("BasePart") then
    return obj
  end

  if obj:IsA("Tool") then
    local handle = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true)
    return handle and handle:IsA("BasePart") and handle or nil
  end

  if obj:IsA("Model") then
    local findFirstChildWhichIsA = obj:FindFirstChildWhichIsA("Tool", true)

    if findFirstChildWhichIsA then
      local handle2 = findFirstChildWhichIsA:FindFirstChild("Handle")
        or findFirstChildWhichIsA:FindFirstChildWhichIsA("BasePart", true)

      if handle2 and handle2:IsA("BasePart") then
        return handle2
      end
    end

    if obj.PrimaryPart and obj.PrimaryPart:IsA("BasePart") then
      return obj.PrimaryPart
    end

    local findFirstChild4 = obj:FindFirstChild("Handle", true)
    return findFirstChild4 and findFirstChild4:IsA("BasePart") and findFirstChild4
      or obj:FindFirstChildWhichIsA("BasePart", true)
  end

  return nil
end

local f18

local function findFirstChild5()
  local v24 = {}

  for _, value10 in ipairs({
    localPlayer:FindFirstChild("Backpack"), localPlayer.Character,
    localPlayer:FindFirstChild("StarterGear"),
  }) do
    if value10 then
      for _, value11 in ipairs(value10:GetChildren()) do
        if value11:IsA("Tool") then
          local v25 = f18(value11.Name)

          if v25 then
            v24[getGsub(v25)] = true
          end
        end
      end
    end
  end

  return v24
end

function f18(p15)
  if not p15 or tostring(p15) == "" then
    return nil
  end

  local gsub2 = getGsub(p15)

  if v23[gsub2] then
    return v23[gsub2]
  end

  for match in tostring(p15):lower():gmatch("[a-z0-9%-]+") do
    local gsub3 = getGsub(match)

    if v23[gsub3] then
      return v23[gsub3]
    end
  end

  return nil
end

local f19

local function getPlayers(obj2, part9)
  if not obj2 or not obj2.Parent then
    return true
  end

  for _, value12 in ipairs(players2:GetPlayers()) do
    if value12.Character
      and (obj2 == value12.Character or obj2:IsDescendantOf(value12.Character)) then
      return true
    end

    for _, value13 in ipairs({ "Backpack", "StarterGear" }) do
      local findFirstChild6 = value12:FindFirstChild(value13)

      if findFirstChild6 and (obj2 == findFirstChild6 or obj2:IsDescendantOf(findFirstChild6)) then
        return true
      end
    end
  end

  local parent = obj2.Parent

  while parent and parent ~= workspace do
    if parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid") then
      return true
    end

    parent = parent.Parent
  end

  local basePart = part9 or obj2:IsA("BasePart") and obj2 or nil

  if basePart and basePart.Parent and f19(basePart.Position) then
    for _, value14 in ipairs(players2:GetPlayers()) do
      local humanoidRootPart4 = value14.Character
        and value14.Character:FindFirstChild("HumanoidRootPart")
      local humanoid2 = value14.Character
        and value14.Character:FindFirstChildOfClass("Humanoid")

      if humanoidRootPart4 and humanoid2 and humanoid2.Health > 0
        and (humanoidRootPart4.Position - basePart.Position).Magnitude <= 5.5 then
        return true
      end
    end
  end

  return false
end

function f19(p16)
  return typeof(p16) == "Vector3" and p16.X == p16.X and p16.Y == p16.Y and p16.Z == p16.Z
    and math.abs(p16.X) <= 35000 and math.abs(p16.Y) <= 20000 and math.abs(p16.Z) <= 35000
end

local function findFirstChild7(obj3, instance19)
  for _, value15 in ipairs(obj3:GetDescendants()) do
    if value15:IsA("ProximityPrompt") and typeof(fireproximityprompt) == "function" then
      pcall(fireproximityprompt, value15)
    elseif value15:IsA("ClickDetector") and typeof(fireclickdetector) == "function" then
      pcall(fireclickdetector, value15)
    end
  end

  local humanoidRootPart5 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")

  if humanoidRootPart5 and instance19 and instance19.Parent
    and typeof(firetouchinterest) == "function" then
    pcall(function()
      firetouchinterest(humanoidRootPart5, instance19, 0)
      task.wait(0.05)
      firetouchinterest(humanoidRootPart5, instance19, 1)
    end)
  end
end

local function f20(autoKillEngaged)
  local v26 = not not autoKillEngaged
  v5.AutoKillEngaged = v26

  instance15.Text = v26 and "ON" or "OFF"
  instance15.TextColor3 = v26 and color or Color3.fromRGB(248, 113, 113)

  instance17.Text = v26 and "KILL: ON" or "KILL: OFF"
  instance17.BackgroundColor3 = v26 and color or Color3.fromRGB(235, 50, 50)
end

local live2 = {}
local f21

local function f22()
  for key7, value16 in pairs(live2) do
    if key7 and key7.Parent and value16.part and value16.part.Parent
      and not getPlayers(key7, value16.part) then
      f21(key7, value16.gunName, value16.part)
    end
  end
end

local flag2 = false
local f23
local f24

local function connect2()
  if flag2 then
    return
  end

  flag2 = true
  task.spawn(function()
    local getDescendants = workspace:GetDescendants()

    for j = 1, #getDescendants do
      f24(getDescendants[j])

      if j % 1500 == 0 then
        task.wait()
      end
    end
  end)

  workspace.DescendantAdded:Connect(function(descendant3)
    task.defer(function() f24(descendant3) end)
  end)
  workspace.DescendantRemoving:Connect(function(descendant4)
    live2[descendant4] = nil

    if f23 then
      f23(descendant4)
    end
  end)
end

function f24(key8)
  if not key8 or not key8.Parent or live2[key8] then
    return
  end

  if not (key8:IsA("Tool") or key8:IsA("Model")) or getPlayers(key8, nil) then
    return
  end

  local v27 = f18(key8.Name)

  if not v27 and key8:IsA("Model") then
    local findFirstChildWhichIsA2 = key8:FindFirstChildWhichIsA("Tool", true)

    if findFirstChildWhichIsA2 then
      v27 = f18(findFirstChildWhichIsA2.Name)
    end
  end

  if v27 then
    local v28 = findFirstChild3(key8)

    if v28 and f19(v28.Position) and not getPlayers(key8, v28) then
      live2[key8] = { obj = key8, part = v28, gunName = v27 }

      if v5.EspGun and f21 then
        f21(key8, v27, v28)
      end
    end
  end
end

local f25

local function findFirstChild8()
  local humanoidRootPart6 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")
  local humanoid3 = localPlayer.Character
    and localPlayer.Character:FindFirstChildOfClass("Humanoid")

  if not humanoidRootPart6 or not humanoid3 or humanoid3.Health <= 0 then
    return nil
  end

  local v29 = findFirstChild5()
  local position5 = humanoidRootPart6.Position
  local huge = math.huge
  local v30

  for key9, value17 in pairs(live2) do
    if not key9 or not key9.Parent then
      live2[key9] = nil
    else
      local v31, v32 = f25(value17, v29)

      if v31 and v32 then
        local magnitude = (v32.Position - position5).Magnitude

        if magnitude < huge then
          huge = magnitude
          v30 = {
            obj = key9,
            part = v32,
            gunName = value17.gunName,
            dist = math.floor(magnitude),
          }
        end
      end
    end
  end

  return v30
end

function f25(p17, p18)
  if not p17 or not p17.obj or not p17.obj.Parent then
    return false
  end

  if p18 and p18[getGsub(p17.gunName)] then
    return false
  end

  local instance20 = findFirstChild3(p17.obj)

  if not instance20 or not instance20.Parent or not f19(instance20.Position)
    or getPlayers(p17.obj, instance20) then
    return false
  end

  return true, instance20
end

local flag3 = false

local function f26()
  if flag3 then
    return
  end

  local v33 = findFirstChild8()
  instance9.Text = v33 and string.format("%s (%dm)", v33.gunName, v33.dist) or "Gun: None"
end

instance10.MouseButton1Click:Connect(function()
  if flag3 then
    return
  end

  connect2()
  local v34 = findFirstChild8()

  if not v34 then
    instance9.Text = "Gun: None"
    return
  end

  local v35, v36 = f25(v34, findFirstChild5())

  if not v35 or not v36 then
    f26()
    return
  end

  local character3 = localPlayer.Character
  local humanoidRootPart7 = character3 and character3:FindFirstChild("HumanoidRootPart")
  local humanoid4 = character3 and character3:FindFirstChildOfClass("Humanoid")

  if not humanoidRootPart7 or not humanoid4 or humanoid4.Health <= 0 then
    return
  end

  flag3 = true
  instance10.Text = "TP..."
  local cframe4 = humanoidRootPart7.CFrame

  local function f27()
    local zero5 = Vector3.zero
    local zero6 = Vector3.zero

    humanoidRootPart7.AssemblyLinearVelocity = zero5
    humanoidRootPart7.AssemblyAngularVelocity = zero6
    humanoidRootPart7.CFrame = CFrame.new(v36.Position + Vector3.new(0, 2, 0))
  end

  task.wait(0.14)
  findFirstChild7(v34.obj, v36)
  task.wait(0.12)
  pcall(function()
    local backpack = localPlayer:FindFirstChild("Backpack")

    if backpack and v34.obj and v34.obj:IsA("Tool") and v34.obj.Parent == backpack then
      humanoid4:EquipTool(v34.obj)
    end
  end)
  task.wait(0.06)
  pcall(function()
    local humanoidRootPart8 = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart8 and f19(cframe4.Position) then
      local zero7 = Vector3.zero
      local zero8 = Vector3.zero

      humanoidRootPart8.AssemblyLinearVelocity = zero7
      humanoidRootPart8.AssemblyAngularVelocity = zero8
      humanoidRootPart8.CFrame = cframe4
    end
  end)
  instance10.Text = "TP Gun"
  flag3 = false
  f26()
end)
local live3 = {}
local seen2 = {}

local function f28(p19, p20)
  local function f29()
    local character4 = p19.Character

    if not character4 then
      return
    end

    local humanoid5 = character4:FindFirstChildOfClass("Humanoid")

    if humanoid5 then
      if p20 then
        if live3[humanoid5] == nil then
          live3[humanoid5] = humanoid5.DisplayDistanceType
        end

        humanoid5.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
      else
        humanoid5.DisplayDistanceType = live3[humanoid5]
          or Enum.HumanoidDisplayDistanceType.Viewer
        live3[humanoid5] = nil
      end
    end

    local v37 = tostring(p19.UserId) .. "_" .. tostring(character4)

    if p20 and seen2[v37] then
      return
    end

    if p20 then
      seen2[v37] = true
    end

    for _, value18 in ipairs(character4:GetDescendants()) do
      if value18:IsA("BillboardGui") and value18.Name ~= "MeoMC_PlayerESP" then
        local lower3 = value18.Name:lower()

        if lower3:find("name") or lower3:find("nametag") or lower3:find("tag")
          or lower3:find("overhead") then
          if p20 then
            if live3[value18] == nil then
              live3[value18] = value18.Enabled
            end

            value18.Enabled = false
          else
            value18.Enabled = live3[value18] == nil and true or live3[value18]
            live3[value18] = nil
          end
        end
      end
    end
  end
end

local live4 = {}

local function f30()
  for _, value19 in pairs(live4) do
    if value19 and value19.tag and value19.tag.Visible then
      value19.tag.Visible = false
    end
  end
end

function f23(key10)
  local v38 = live4[key10]

  if v38 then
    pcall(function()
      if v38.tag and v38.tag.Parent then
        v38.tag:Destroy()
      end
    end)
    live4[key10] = nil
  end
end

function f21(key11, text2, instance21)
  if not key11 or not instance21 or not instance21.Parent or live4[key11] then
    return
  end

  local meoMCGunEsp2D = Instance.new("TextLabel", meoMC2DEspGui)
  local vector3 = Vector2.new(0.5, 0.5)
  local udim25 = UDim2.new(0, 102, 0, 16)

  meoMCGunEsp2D.Name = "MeoMC_GunEsp2D"
  meoMCGunEsp2D.AnchorPoint = vector3
  meoMCGunEsp2D.Size = udim25
  meoMCGunEsp2D.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
  meoMCGunEsp2D.BackgroundTransparency = 0.3
  meoMCGunEsp2D.Text = text2

  local gothamBold11 = Enum.Font.GothamBold

  meoMCGunEsp2D.TextColor3 = color
  meoMCGunEsp2D.TextSize = 9
  meoMCGunEsp2D.Font = gothamBold11
  meoMCGunEsp2D.Visible = false
  meoMCGunEsp2D.ZIndex = 15

  Instance.new("UICorner", meoMCGunEsp2D).CornerRadius = UDim.new(0, 4)
  live4[key11] = { tag = meoMCGunEsp2D, part = instance21, gunName = text2 }
end

local function getPlayers2()
  local v39 = 0.35
  local value20

  for _, value21 in ipairs(players2:GetPlayers()) do
    if value21 ~= localPlayer and value21.Character then
      local humanoid6 = value21.Character:FindFirstChildOfClass("Humanoid")

      if humanoid6 and value21.Character:FindFirstChild("HumanoidRootPart")
        and humanoid6.Health > 0 and humanoid6.MaxHealth > 0 then
        local v40 = humanoid6.Health / humanoid6.MaxHealth

        if v40 < v39 then
          value20 = value21
          v39 = v40
        end
      end
    end
  end

  return value20, v39
end

local fromRGB = Color3.fromRGB

local function f31(getFocusedTextBox)
  if not getFocusedTextBox then
    return false
  end

  for _, value22 in ipairs(list) do
    local screenGui2 = value22:FindFirstAncestorWhichIsA("ScreenGui")

    if screenGui2
      and (getFocusedTextBox == screenGui2 or getFocusedTextBox:IsDescendantOf(screenGui2)) then
      return true
    end
  end

  return false
end

local backgroundColor3 = fromRGB(239, 68, 68)
local live5 = {}

local function makeTextLabel2(key12)
  if live5[key12] then
    return live5[key12]
  end

  local instance22 = Instance.new("TextLabel", meoMC2DEspGui)
  local name2 = key12.Name
  local vector4 = Vector2.new(0.5, 1)
  local udim26 = UDim2.new(0, 74, 0, 14)

  instance22.Name = "EspName_" .. name2
  instance22.AnchorPoint = vector4
  instance22.Size = udim26

  local color14 = Color3.fromRGB(10, 10, 12)
  local name3 = key12.Name

  instance22.BackgroundColor3 = color14
  instance22.BackgroundTransparency = 0.35
  instance22.Text = name3

  local color15 = Color3.fromRGB(238, 242, 250)
  local gothamBold12 = Enum.Font.GothamBold

  instance22.TextColor3 = color15
  instance22.TextSize = 9
  instance22.Font = gothamBold12
  instance22.Visible = false
  instance22.ZIndex = 7

  Instance.new("UICorner", instance22).CornerRadius = UDim.new(0, 5)
  local instance23 = Instance.new("Frame", meoMC2DEspGui)
  local name4 = key12.Name
  local vector5 = Vector2.new(0.5, 1)
  local udim27 = UDim2.new(0, 64, 0, 6)

  instance23.Name = "EspHpBg_" .. name4
  instance23.AnchorPoint = vector5
  instance23.Size = udim27
  instance23.BackgroundColor3 = Color3.fromRGB(20, 10, 12)
  instance23.BackgroundTransparency = 0.2
  instance23.Visible = false
  instance23.ZIndex = 6

  Instance.new("UICorner", instance23).CornerRadius = UDim.new(1, 0)
  local instance24 = Instance.new("Frame", instance23)
  local name5 = key12.Name
  local udim28 = UDim2.new(1, 0, 1, 0)

  instance24.Name = "EspHpFill_" .. name5
  instance24.Size = udim28
  instance24.BackgroundColor3 = backgroundColor3
  instance24.ZIndex = 8

  Instance.new("UICorner", instance24).CornerRadius = UDim.new(1, 0)
  local instance25 = Instance.new("TextLabel", meoMC2DEspGui)
  local name6 = key12.Name
  local vector6 = Vector2.new(0.5, 1)
  local udim29 = UDim2.new(0, 46, 0, 12)

  instance25.Name = "EspDist_" .. name6
  instance25.AnchorPoint = vector6
  instance25.Size = udim29
  instance25.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
  instance25.BackgroundTransparency = 0.35
  instance25.Text = "0m"

  local color16 = Color3.fromRGB(255, 220, 105)
  local gothamBold13 = Enum.Font.GothamBold

  instance25.TextColor3 = color16
  instance25.TextSize = 8
  instance25.Font = gothamBold13
  instance25.Visible = false
  instance25.ZIndex = 7

  Instance.new("UICorner", instance25).CornerRadius = UDim.new(0, 4)
  local v41 = {
    Name = instance22,
    HpBg = instance23,
    HpFill = instance24,
    Dist = instance25,
    LastHpRatio = -1,
    LastDist = -1,
  }
  live5[key12] = v41
  return v41
end

local function f32(p21)
  if not p21 then
    return
  end

  for _, value23 in ipairs({ "Name", "HpBg", "Dist" }) do
    if p21[value23].Visible then
      p21[value23].Visible = false
    end
  end
end

local function findFirstChild9(p22)
  if not p22 or not p22.Character then
    return
  end

  local humanoidRootPart9 = p22.Character:FindFirstChild("HumanoidRootPart")
  local humanoid7 = p22.Character:FindFirstChildOfClass("Humanoid")
  local humanoidRootPart10 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")
  local humanoid8 = localPlayer.Character
    and localPlayer.Character:FindFirstChildOfClass("Humanoid")

  if not (humanoidRootPart9 and humanoid7 and humanoid7.Health > 0 and humanoidRootPart10
    and humanoid8 and humanoid8.Health > 0) then
    return
  end

  local vector7 = Vector3.new(
    humanoidRootPart9.CFrame.LookVector.X, 0, humanoidRootPart9.CFrame.LookVector.Z
  )
  local vector8 = vector7.Magnitude < 0.001 and Vector3.new(0, 0, -1) or vector7.Unit
  local position6 = humanoidRootPart9.Position
  local vector9 = Vector3.new(0, 0.25, 0)
  local v42 = position6 - vector8 * 3.2 + vector9
  local zero9 = Vector3.zero
  local zero10 = Vector3.zero

  humanoidRootPart10.AssemblyLinearVelocity = zero9
  humanoidRootPart10.AssemblyAngularVelocity = zero10
  humanoidRootPart10.CFrame = CFrame.lookAt(v42, v42 + vector8)
end

local function f33(p23)
  local parent2 = p23

  while parent2 and parent2 ~= playerGui and parent2 ~= coreGui do
    if parent2:IsA("GuiObject") and not parent2.Visible then
      return false
    end

    if parent2:IsA("ScreenGui") and not parent2.Enabled then
      return false
    end

    parent2 = parent2.Parent
  end

  return true
end

instance17.MouseButton1Click:Connect(function() f20(not v5.AutoKillEngaged) end)

local function findFirstChild10(instance26)
  if not instance26 or not instance26.Parent or not instance26.Character then
    return false
  end

  if not (instance26.Character:FindFirstChild("Head")
    or instance26.Character:FindFirstChild("HumanoidRootPart")) then
    return false
  end

-- https://leakd.fr
  local humanoid9 = instance26.Character:FindFirstChildOfClass("Humanoid")
  return not humanoid9 or humanoid9.Health > 0
end

local v43, findFirstChild11

local function f34(p24)
  local aimLockEnabled = not not p24
  v5.AimLockEnabled = aimLockEnabled

  if aimLockEnabled then
    v43 = findFirstChild11()
    instance12.Text = v43 and "Target: " .. v43.Name or "Target: None"

    instance13.Text = "AIM: ON"
    instance13.BackgroundColor3 = color
  else
    v43 = nil
    instance12.Text = "Target: None"
    local color17 = Color3.fromRGB(235, 50, 50)

    instance13.Text = "AIM: OFF"
    instance13.BackgroundColor3 = color17
  end
end

local v44

function findFirstChild11()
  if v44 and findFirstChild10(v44) then
    return v44
  end

  local currentCamera4 = workspace.CurrentCamera
  local humanoidRootPart11 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")
  local position7 = humanoidRootPart11 and humanoidRootPart11.Position
    or currentCamera4 and currentCamera4.CFrame.Position
  local unit

  for _, value24 in ipairs({ humanoidRootPart11, currentCamera4 }) do
    if not unit and value24 then
      local vector10 = Vector3.new(value24.CFrame.LookVector.X, 0, value24.CFrame.LookVector.Z)

      if vector10.Magnitude > 0.001 then
        unit = vector10.Unit
      end
    end
  end

  if not position7 or not unit then
    return nil
  end

  local huge2 = math.huge
  local value25

  for _, value26 in ipairs(players2:GetPlayers()) do
    if value26 ~= localPlayer and findFirstChild10(value26) then
      local humanoidRootPart12 = value26.Character:FindFirstChild("HumanoidRootPart")
        or value26.Character:FindFirstChild("Head")

      if humanoidRootPart12 then
        local vector11 = Vector3.new(
          humanoidRootPart12.Position.X - position7.X, 0,
          humanoidRootPart12.Position.Z - position7.Z
        )
        local magnitude2 = vector11.Magnitude

        if magnitude2 > 0.5 then
          local clamped = math.clamp(unit:Dot(vector11.Unit), -1, 1)

          if clamped > 0.15 then
            local v45 = math.acos(clamped) * 120 + magnitude2 * 0.15

            if v45 < huge2 then
              value25 = value26
              huge2 = v45
            end
          end
        end
      end
    end
  end

  return value25
end

instance13.MouseButton1Click:Connect(function() f34(not v5.AimLockEnabled) end)

local function f35(p25)
  if not p25 or typeof(getconnections) ~= "function" then
    return
  end

  pcall(function()
    for _, value27 in ipairs(getconnections(p25)) do
      if value27.Enabled ~= false then
        if typeof(value27.Fire) == "function" then
          pcall(value27.Fire, value27)
        elseif typeof(value27.Function) == "function" then
          pcall(value27.Function)
        end
      end
    end
  end)
end

local function getChildren()
  if not v1 then
    return nil
  end

  local v46 = -math.huge
  local viewportSize2 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
    or Vector2.new(1280, 720)
  local frame4

  for _, value28 in ipairs({ playerGui, coreGui }) do
    if value28 then
      for _, value29 in ipairs(value28:GetChildren()) do
        if value29:IsA("ScreenGui") and value29.Enabled and not f31(value29) then
          local count = 0

          for _, value30 in ipairs(value29:GetDescendants()) do
            count = count + 1

            if count > 600 then
              break
            end

            if value30:IsA("GuiObject") and value30.Visible and not f31(value30) then
              local gsub4 = (value30:IsA("TextButton") or value30:IsA("TextLabel"))
                  and value30.Text:lower():gsub("^%s*(.-)%s*$", "%1")
                or ""
              local lower4 = value30.Name:lower()
              local v47 = gsub4 == "play"

              if v47 or lower4 == "play" or lower4:find("playbtn", 1, true)
                or lower4:find("playbutton", 1, true) or lower4:find("play_btn", 1, true)
                or lower4:find("play_button", 1, true) or lower4:find("joinbtn", 1, true)
                or lower4:find("join_btn", 1, true) then
                local guiButton = value30:IsA("GuiButton") and value30
                  or value30:FindFirstAncestorWhichIsA("GuiButton")
                local frame5 = guiButton or value30
                local absoluteSize = frame5.AbsoluteSize
                local absolutePosition = frame5.AbsolutePosition

                if absoluteSize.X >= 24 and absoluteSize.Y >= 14 and not f31(frame5)
                  and f33(frame5) then
                  local v48 = 120
                    + (v47 and 40 or 0)
                    + (guiButton and 25 or 0)
                    + (absolutePosition.Y > viewportSize2.Y * 0.42
                        and absolutePosition.Y < viewportSize2.Y * 0.92 and 30
                      or 0)
                    + (math.abs(
                      absolutePosition.X + absoluteSize.X * 0.5 - viewportSize2.X * 0.5
                    ) < viewportSize2.X * 0.35 and 25 or 0)

                  if v48 > v46 then
                    v46 = v48
                    frame4 = frame5
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  return frame4
end

local function f36()
  pcall(function()
    for key13, value31 in pairs(map3) do
      if key13 and key13.Parent then
        key13.Size = value31
        key13.Transparency = 1
        key13.CanCollide = false
      end
    end

    map3 = {}
  end)
end

do
  local function f37(button)
    if not button or not v1 then
      return false
    end

    local v49 = button.AbsolutePosition + button.AbsoluteSize * 0.5
    local cframe5 = workspace.CurrentCamera and workspace.CurrentCamera.CFrame
      or CFrame.identity

    if button:IsA("GuiButton") then
      f35(button.MouseButton1Click)
      f35(button.Activated)

      if typeof(firesignal) == "function" then
        pcall(firesignal, button.MouseButton1Click)
        pcall(firesignal, button.Activated)
      end
    end

    pcall(function()
      virtualUser:Button1Down(v49, cframe5)
      task.wait(0.02)
      virtualUser:Button1Up(v49, cframe5)
    end)
    return true
  end

  local v50 = 0

  local function f38(p26)
    if not v1 then
      return false
    end

    local v51 = not p26
    local now2 = os.clock()

    if v51 and now2 - v50 < 3.5 then
      return false
    end

    local v52 = getChildren()

    if v52 then
      v50 = now2
      f37(v52)
      return true
    end

    return false
  end
end

local list3 = {
  "play again", "playagain", "chơi lại", "choi lai", "thử lại", "thu lai", "replay",
  "retry",
}
local list4 = { "test auto replay", "auto replay", "auto-replay" }

local function gsub5(text3)
  if type(text3) ~= "string" then
    return ""
  end

  return text3:lower():gsub("[^%w%s\128-\244]", " "):gsub("%s+", " "):gsub("^%s*(.-)%s*$", "%1")
end

local function f39(p27)
  if not p27 or not p27.textObj or not p27.textObj.Parent then
    return false
  end

  local textObj = p27.textObj

  if textObj:IsA("GuiButton") then
    f35(textObj.MouseButton1Click)
    f35(textObj.Activated)

    if typeof(firesignal) == "function" then
      pcall(firesignal, textObj.MouseButton1Click)
      pcall(firesignal, textObj.Activated)
    end
  end

  local guiButton2 = textObj:FindFirstAncestorWhichIsA("GuiButton")

  if guiButton2 and guiButton2 ~= textObj then
    f35(guiButton2.MouseButton1Click)
    f35(guiButton2.Activated)
  end

  return true
end

local function f40(text4)
  local text5 = gsub5(text4)

  if text5 == "" then
    return 0
  end

  for _, value32 in ipairs(list4) do
    if text5:find(value32, 1, true) then
      return 0
    end
  end

  for index, value33 in ipairs(list3) do
    if text5 == value33 or text5:find(value33, 1, true) then
      return 100 - index
    end
  end

  return 0
end

local function getChildren2()
  local v53

  for _, value34 in ipairs({ playerGui, coreGui }) do
    if value34 then
      for _, value35 in ipairs(value34:GetChildren()) do
        if value35:IsA("ScreenGui") and value35.Enabled and not f31(value35) then
          for _, value36 in ipairs(value35:GetDescendants()) do
            if not f31(value36) and f33(value36)
              and (value36:IsA("TextLabel") or value36:IsA("TextButton")) then
              local v54 = f40(value36.Text)

              if v54 > 0 and (not v53 or v54 > v53.rank) then
                v53 = { rank = v54, textObj = value36 }
              end
            end
          end
        end
      end
    end
  end

  return v53
end

local count2 = 0

local function f41()
  if not v5.AutoReplay then
    return
  end

  count2 = count2 + 1
  local count3 = count2
  task.spawn(function()
    for k = 1, 6 do
      if not v5.AutoReplay or count2 ~= count3 then
        break
      end

      local v55 = getChildren2()

      if v55 then
        pcall(f39, v55)
        break
      end

      task.wait(1.5)
    end
  end)
end

local function connect3(character5)
  if not character5 then
    return
  end

  local flag4 = false

  local function f42()
    if flag4 then
      return
    end

    flag4 = true
    f41()
  end

  local humanoid10 = character5:FindFirstChildOfClass("Humanoid")

  if humanoid10 then
    humanoid10.Died:Connect(f42)
    humanoid10.HealthChanged:Connect(function(p28)
      if p28 <= 0 then
        f42()
      end
    end)
  end

  character5.AncestryChanged:Connect(function(_, p29)
    if not p29 then
      f42()
    end
  end)
end

if localPlayer.Character then
  connect3(localPlayer.Character)
end

local characterAdded = localPlayer.CharacterAdded

local function f43()
  pcall(function()
    local getFocusedTextBox2 = userInputService:GetFocusedTextBox()

    if getFocusedTextBox2 and not f31(getFocusedTextBox2) then
      getFocusedTextBox2:ReleaseFocus(true)
    end
  end)
end

characterAdded:Connect(connect3)

local function getFind(p30)
  local lower5 = p30.Name:lower()
  local screenGui3 = p30:FindFirstAncestorWhichIsA("ScreenGui")
  local lower6 = screenGui3 and screenGui3.Name:lower() or ""

  return lower5:find("chat", 1, true) or lower6:find("chat", 1, true)
    or lower6:find("experiencechat", 1, true)
end

local function f44(button2)
  if not button2 or typeof(firesignal) ~= "function" then
    return
  end

  pcall(firesignal, button2.MouseButton1Click)
  pcall(firesignal, button2.Activated)
end

local now3 = 0
local value37, object2, value38
local getChildren3

local function f45()
  local now4 = os.clock()

  if (not object2 or not object2.Parent) and (not value37 or not value37.Parent)
      and now4 - now3 >= 0.8
    or now4 - now3 >= 4 then
    getChildren3()
  end

  return value37, object2, value38
end

function getChildren3()
  local huge3 = math.huge
  local v56 = -math.huge
  local v57 = -huge3
  local object3, value39

  for _, value40 in ipairs({ playerGui, coreGui }) do
    if value40 then
      for _, value41 in ipairs(value40:GetChildren()) do
        if value41:IsA("ScreenGui") and value41.Enabled and not f31(value41) then
          local count4 = 0

          for _, value42 in ipairs(value41:GetDescendants()) do
            count4 = count4 + 1

            if count4 > 600 then
              break
            elseif not f31(value42) then
              if (value42:IsA("TextButton") or value42:IsA("ImageButton")) and f33(value42) then
                local textButton = value42:IsA("TextButton")
                  and (value42.Text:lower():find("viết", 1, true) ~= nil
                    or value42.Text:lower():find("write", 1, true) ~= nil)

                if textButton or value42.Name:lower():find("write", 1, true) then
                  local absoluteSize2 = value42.AbsoluteSize
                  local lower7 = value42.Name:lower()
                  local v58 = (textButton and 60 or 0)
                    + (lower7:find("write", 1, true) and 35 or 0)
                    + (absoluteSize2.X >= 40 and absoluteSize2.Y >= 36 and 15 or 0)

                  if v58 > v57 then
                    value39 = value42
                    v57 = v58
                  end
                end
              elseif value42:IsA("TextBox") and not getFind(value42) then
                local lower8 = value42.Name:lower()
                local v59 = (f33(value42) and 50 or 0)
                  + (value42.AbsoluteSize.X > 40 and value42.AbsoluteSize.Y > 15 and 25 or 0)
                  + ((lower8:find("write", 1, true) or lower8:find("word", 1, true)
                        or lower8:find("input", 1, true) or lower8:find("box", 1, true)
                        or lower8:find("answer", 1, true))
                      and 20
                    or 0)

                if v59 > v56 then
                  v56 = v59
                  object3 = value42
                end
              end
            end
          end
        end
      end
    end
  end

  value37 = value39
  object2 = object3
  value38 = nil

  if object3 and object3.Parent then
    for _, value43 in ipairs((object3.Parent.Parent or object3.Parent):GetDescendants()) do
      if (value43:IsA("TextButton") or value43:IsA("ImageButton")) and not f31(value43) then
        local lower9 = value43.Name:lower()
        local lower10 = value43:IsA("TextButton") and value43.Text:lower() or ""

        if lower9:find("send", 1, true) or lower9:find("submit", 1, true)
          or lower9:find("confirm", 1, true) or lower9:find("ok", 1, true)
          or lower10:find("gửi", 1, true) or lower10:find("send", 1, true) then
          value38 = value43
          break
        end
      end
    end
  end

  now3 = os.clock()
end

local flag5 = false

local function f46(text6)
  if flag5 then
    return
  end

  flag5 = true
  task.spawn(function()
    local instance27, instance28, instance29 = f45()

    if (not instance28 or not f33(instance28)) and instance27 and instance27.Parent then
      f44(instance27)

      for m = 1, 4 do
        task.wait(0.08)

        if instance28 and instance28.Parent and f33(instance28) then
          break
        end
      end
    end

    if not instance28 or not instance28.Parent then
      flag5 = false
      return
    end

    pcall(function()
      instance28.Text = tostring(text6)
      instance28:ReleaseFocus(true)

      if typeof(firesignal) == "function" then
        pcall(firesignal, instance28.FocusLost, true)
      end
    end)

    if instance29 and instance29.Parent then
      task.wait(0.06)
      f44(instance29)
    end

    task.delay(0.05, f43)
    task.delay(0.2, f43)

    flag5 = false
  end)
end

local list5 = {
  { name = "Weapon", items = items },
  {
    name = "Natural Disasters",
    items = {
      "War", "Nuke", "Supernova", "Tsunami", "TimeStop", "Blackhole", "Zone", "Blizzard",
      "Breeze", "Clear", "Cloud", "Cloudy", "Cold", "Day", "Drizzle", "Drought", "Fog", "Frost",
      "Hail", "Heatwave", "Hurricane", "Ice", "Lightning", "Mist", "Night", "Rain", "Rainbow",
      "Sandstorm", "Snow", "Storm", "Sunny", "Wind", "Acid", "Apocalypse", "Avalanche",
      "Earthquake", "Explosion", "Fire", "Flashflood", "Hailstorm", "Landslide", "Meteor",
      "Pulsar", "Quicksand", "Radiation", "Satellite", "Sinkhole", "Tornado", "Sharknado",
      "Typhoon", "Volcano", "WhiteHole", "Wildfire",
    },
  },
  {
    name = "Monster",
    items = {
      "Alien", "Aliens", "Angel", "Animatronic", "Banshee", "Bigfoot", "Boss", "Clown",
      "Creeper", "Cyclops", "Demon", "Devil", "Dragon", "Fairy", "Ghost", "Ghoul", "Giant",
      "Goblin", "Golem", "GrimReaper", "Hydra", "Invisible", "Kaiju", "Lich", "Mimic",
      "Monster", "Mummy", "Nextbot", "Ninja", "Ogre", "Orc", "Phantom", "Pirate", "Robot",
      "Skeleton", "Slenderman", "Slime", "Unicorn", "Vampire", "Werewolf", "Witch", "Wizard",
      "Yeti", "Zombie",
    },
  },
  {
    name = "Animal",
    items = {
      "Alligator", "Ant", "Bear", "Bee", "Bees", "Bird", "Bull", "Butterfly", "Capybara", "Cat",
      "Chicken", "Cow", "Crab", "Crocodile", "Deer", "Dinosaur", "Dog", "Dolphin", "Duck",
      "Giraffe", "Gorilla", "Hippo", "Horse", "Jellyfish", "KingKong", "Lion", "Monkey",
      "Octopus", "Owl", "Penguin", "Pig", "Rabbit", "Rat", "Rhino", "Scorpion", "Shark",
      "Sheep", "Snake", "Spider", "Squid", "Tiger", "Turtle", "Whale", "Wolf", "Zebra",
    },
  },
  {
    name = "Projects",
    items = {
      "Airport", "AmusementPark", "Aquarium", "Arcade", "Arena", "Backrooms", "Bank", "Barn",
      "Base", "Bunker", "Cafe", "Camp", "Castle", "Cemetery", "Church", "Cinema", "City",
      "Dungeon", "Factory", "Farm", "Garage", "Graveyard", "Gym", "Heaven", "Hell", "Hospital",
      "Hotel", "House", "Igloo", "Jail", "Lab", "Library", "Mall", "Mansion", "Maze", "Museum",
      "Obby", "Office", "Park", "PirateShip", "Playground", "Prison", "Pyramid", "Restaurant",
      "RobloxHQ", "Safehouse", "School", "Space", "Stadium", "Store", "Subway", "Temple",
      "Tower", "Town", "Village", "Warehouse",
    },
  },
  {
    name = "Items",
    items = {
      "Anchor", "Anvil", "Armor", "Backpack", "Ball", "Balloon", "Barrel", "Basket", "Bathtubs",
      "Battery", "Bed", "Bell", "Bench", "Bicycle", "Binoculars", "Boat", "Book", "Boots",
      "Bottle", "Box", "Brick", "Bridge", "Broom", "Bucket", "Bus", "Button", "Cage", "Camera",
      "Campfire", "Candle", "Cannon", "Car", "Carpet", "Cart", "Chair", "Chandelier", "Chest",
      "Clock", "Coin", "Compass", "Computer", "Couch", "Crown", "Crystal", "Cup", "Desk",
      "Diamond", "Door", "Drone", "Drum", "Elevator", "Fan", "Fence", "Fireworks", "Flag",
      "Flashlight", "Fountain", "Fridge", "Furnace", "Gate", "Hammer", "Hat", "Helicopter",
      "Helmet", "Hook", "Hourglass", "Jet", "Jetpack", "Key", "Kite", "Ladder", "Lamp",
      "Lantern", "Launchpad", "Leaf", "Lego", "Lightbulb", "Lock", "LuckyBlock", "Magnet",
      "Map", "Mask", "Medkit", "Mirror", "Motorcycle", "Net", "Oil", "Painting", "Parachute",
      "Pencil", "Phone", "Piano", "Pillow", "Pipe", "Plane", "Portal", "Potion", "Present",
      "Radio", "Raft", "Ramp", "Ring", "Rocket", "Rope", "Rug", "Safe", "Scarecrow", "Scissors",
      "Shield", "Ship", "Sign", "Skateboard", "Stairs", "Statue", "Submarine", "Table",
      "Telescope", "Tent", "Throne", "Torch", "Train", "Trampoline", "Trap", "Treasure",
      "Trophy", "Truck", "TV", "UFO", "Umbrella", "Wagon", "Wall", "Wheel", "Whistle", "Window",
      "Wrench",
    },
  },
  {
    name = "Food",
    items = {
      "Apple", "Bacon", "Banana", "Bread", "Burger", "Cake", "Candy", "Cheese", "Chocolate",
      "Cookie", "Corn", "Donut", "Egg", "Fish", "Fries", "Grape", "Hotdog", "IceCream", "Lemon",
      "Meat", "Milk", "Orange", "Pancakes", "Pasta", "Pie", "Pizza", "Salad", "Sandwich",
      "Steak", "Strawberry", "Sushi", "Taco", "Toast", "Watermelon",
    },
  },
  {
    name = "Nature",
    items = {
      "Autumn", "Beach", "Biome", "Bush", "Canyon", "Cave", "Cliff", "Desert", "Dirt", "Earth",
      "Forest", "Grass", "Hill", "Iceberg", "Island", "Jungle", "Lake", "Meadow", "Mountain",
      "Mud", "Ocean", "River", "Spring", "Swamp", "Valley",
    },
  },
  {
    name = "Power",
    items = {
      "Bruh", "ChillGuy", "Cry", "Dance", "Doge", "67", "AFK", "Arise", "Domain", "DoubleJump",
      "Energy", "FallingBlocks", "Fart", "Fireball", "Flight", "Fly", "ForceField", "Freeze",
      "God", "Gojo", "Goku", "Gravity", "GravityCoil", "GroundPound", "Heal", "Hero", "Hunger",
      "Infinity", "Invisibility", "Jesus", "JumpBoost", "Kamehameha", "Kill", "Kratos",
      "Kurama", "Speed", "Spiderman", "Spin", "Sukuna", "SuperSpeed", "Superman", "Teleport",
      "Tralalero", "Transform", "Troll", "TungTungSahur", "UltraInstinct", "Up", "UpsideDown",
      "Vegeta", "Walk", "WallClimb", "WaterWalk", "XRay", "Yuta", "Zenitsu", "ZeroGravity",
      "Zoom", "SuperSaiyan", "Rasenshuriken", "Chidori", "Gear5", "HollowPurple",
      "DomainExpansion", "ZaWarudo", "OneForAll", "DetroitSmash", "BankaiRelease",
      "KamehamehaWave", "ShadowClone", "SpiritBomb", "Susanoo", "TitanForm",
    },
  },
}

local function f47(walkSpeedValue, p31)
  local function f48()
    local humanoid11 = localPlayer.Character
      and localPlayer.Character:FindFirstChildOfClass("Humanoid")

    if humanoid11 then
      humanoid11.WalkSpeed = p31 and math.clamp(tonumber(walkSpeedValue) or 20, 16, 40) or 16
    end
  end
end

local function f49(jumpPowerValue, p32)
  pcall(function()
    local humanoid12 = localPlayer.Character
      and localPlayer.Character:FindFirstChildOfClass("Humanoid")

    if humanoid12 then
      humanoid12.UseJumpPower = true
      humanoid12.JumpPower = p32 and math.clamp(tonumber(jumpPowerValue) or 50, 50, 90) or 50
    end
  end)
end

local function f50(fovValue, p33)
  local function f51()
    currentCamera = workspace.CurrentCamera

    if currentCamera then
      currentCamera.FieldOfView = p33 and math.clamp(tonumber(fovValue) or 70, 70, 120) or 70
    end
  end
end

local infoTab = window:Tab({ Title = "Info", Icon = "info" })
local mainTab = window:Tab({ Title = "Main", Icon = "flame" })
local localPlayerTab = window:Tab({ Title = "Local Player", Icon = "user" })
local visualTab = window:Tab({ Title = "Visual", Icon = "eye" })
local commandTab = window:Tab({ Title = "Command", Icon = "terminal" })
local miscTab = window:Tab({ Title = "Misc", Icon = "settings" })
local cframe6

do
  infoTab:Paragraph({
    Title = "MeoMC Hub Noel • V2.0",
    Desc = "Owner: Nguyen Minh Chi (MeoMC) • TikTok: @meomccaucavancan",
  })
  infoTab:Button({
    Title = "Copy TikTok (@meomccaucavancan)",
    Callback = function()
      if setclipboard then
        setclipboard("@meomccaucavancan")
      end
    end,
  })

  local liveStatsParagraph = infoTab:Paragraph({ Title = "Live Stats", Desc = "Loading..." })
  task.spawn(function()
    while task.wait(1) do
      pcall(function()
        local rounded4 = math.floor(tick() - v6)
        local format = string.format
        local rounded5 = rounded
        local rounded6 = rounded2
        local rounded7 = math.floor(rounded4 / 60)
        local date = os.date
        local setDesc = liveStatsParagraph.SetDesc
        local hMS = date("%H:%M:%S")
        setDesc(liveStatsParagraph, format(
          "FPS: %d | Ping: %d ms | Server: %02dm %02ds | Time: %s | Players: %d/%d", rounded5,
          rounded6, rounded7, rounded4 % 60, hMS, #players2:GetPlayers(), players2.MaxPlayers
        ))
      end)
    end
  end)

  getToggle(
    mainTab, { Title = "Auto Farm (Beta)", Desc = "Umbrella vs supernova" }, "AutoFarm",
    function(p34)
      if p34 then
        cframe6 = nil
        pcall(function()
          local humanoidRootPart13 = localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart13 then
            cframe6 = CFrame.new(0, 999999999, 0) * humanoidRootPart13.CFrame.Rotation
            humanoidRootPart13.CFrame = cframe6
          end
        end)
      else
        local function findFirstChild12()
          local character6 = localPlayer.Character

          if not character6 then
            return
          end

          local humanoid13 = character6:FindFirstChildOfClass("Humanoid")
          local humanoidRootPart14 = character6:FindFirstChild("HumanoidRootPart")

          if humanoid13 then
            humanoid13.MaxHealth = 100
            humanoid13.Health = 100
            humanoid13.PlatformStand = false
          end

          if humanoidRootPart14 then
            local raycastParams2 = RaycastParams.new()
            raycastParams2.FilterDescendantsInstances = { character6 }
            raycastParams2.FilterType = Enum.RaycastFilterType.Exclude

            local raycast2 = workspace:Raycast(Vector3.new(
              humanoidRootPart14.Position.X, 300, humanoidRootPart14.Position.Z
            ), Vector3.new(0, -600, 0), raycastParams2)
            local vector12 = raycast2 and raycast2.Position + Vector3.new(0, 4, 0)
              or Vector3.new(humanoidRootPart14.Position.X, 15, humanoidRootPart14.Position.Z)
            local cframe7 = CFrame.new(vector12)
            local rotation = humanoidRootPart14.CFrame.Rotation
            local zero11 = Vector3.zero
            local zero12 = Vector3.zero

            humanoidRootPart14.CFrame = cframe7 * rotation
            humanoidRootPart14.AssemblyLinearVelocity = zero11
            humanoidRootPart14.AssemblyAngularVelocity = zero12
          end

          for _, value44 in ipairs(character6:GetDescendants()) do
            if value44:IsA("BasePart") then
              value44.CanCollide = true
            end
          end
        end

        cframe6 = nil
      end
    end
  )
  getToggle(
    mainTab, { Title = "Auto Farm Player", Desc = "Target HP < 35%" }, "AutoFarmPlayer",
    function(visible)
      v15.Visible = visible

      if not visible then
        f20(false)
      end
    end
  )
  getToggle(
    mainTab, { Title = "Auto Join Game", Desc = "Lobby only" }, "AutoJoinGame",
    function(p35)
      if p35 and v1 then
        task.delay(0.6, function() end)
      end
    end
  )
end

local map5

do
  getToggle(mainTab, { Title = "Auto-replay" }, "AutoReplay", function(p36)
    if p36 and localPlayer.Character then
      local humanoid14 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if not humanoid14 or humanoid14.Health <= 0 then
        f41()
      end
    end
  end)
  getToggle(mainTab, { Title = "MeoAimbot" }, "ShowAimHud", function(visible2)
    v14.Visible = visible2
    f34(false)
  end)
  getToggle(mainTab, { Title = "Target Loot Gun" }, "TargetLootGun", function(visible3)
    frame3.Visible = visible3

    if visible3 then
      connect2()
      pcall(f26)
    else
      flag3 = false
      instance10.Text = "TP Gun"
    end
  end)
  getToggle(
    mainTab, { Title = "VXF Fix Lag", Desc = "Until match/leave" }, "VXFFixLag",
    function(p37)
      if not p37 then
        return
      end

      pcall(function()
        for _, value45 in ipairs(lighting:GetChildren()) do
          if value45:IsA("PostEffect") or value45:IsA("Atmosphere") or value45:IsA("Sky")
            or value45:IsA("Clouds") then
            pcall(value45.Destroy, value45)
          end
        end

        lighting.GlobalShadows = false
        lighting.FogEnd = 999999
        lighting.Brightness = 1

        local list6 = { "tree", "plant", "leaf", "grass", "bush", "flower", "rock", "debris" }

        for _, value46 in ipairs(workspace:GetDescendants()) do
          if not (localPlayer.Character and value46:IsDescendantOf(localPlayer.Character)) then
            pcall(function()
              local lower11 = value46.Name:lower()
              local flag6 = false

              for _, value47 in ipairs(list6) do
                if lower11:find(value47) then
                  flag6 = true
                  break
                end
              end

              if value46:IsA("ParticleEmitter") or value46:IsA("Fire") or value46:IsA("Smoke")
                or value46:IsA("Sparkles") or value46:IsA("Explosion") or value46:IsA("Decal")
                or value46:IsA("Texture")
                or flag6 and (value46:IsA("BasePart") or value46:IsA("Model")) then
                value46:Destroy()
              elseif value46:IsA("BasePart") then
                value46.Material = Enum.Material.SmoothPlastic
                value46.Reflectance = 0

                if value46.Transparency > 0.8 then
                  value46.Transparency = 1
                end
              end
            end)
          end
        end
      end)
    end
  )

  local function f52(p38, title, key14, key15, p39, p40, p41, fn)
    getToggle(p38, { Title = title .. " Enabled" }, key14, function(p42) fn(v5[key15], p42) end)
    local slider = p38:Slider({
      Title = title,
      Value = {
        Min = p39,
        Max = p40,
        Default = math.clamp(tonumber(v5[key15]) or p41, p39, p40),
      },
      Callback = function(value48)
        local clamped2 = math.clamp(tonumber(value48) or p41, p39, p40)
        v5[key15] = clamped2
        f5()

        if v5[key14] then
          fn(clamped2, true)
        end
      end,
    })
    map2[key15] = function(p43)
      local clamped3 = math.clamp(tonumber(p43) or p41, p39, p40)
      v5[key15] = clamped3
      pcall(function()
        if slider.Set then
          slider:Set(clamped3)
        elseif slider.SetValue then
          slider:SetValue(clamped3)
        end
      end)

      if v5[key14] then
        fn(clamped3, true)
      end
    end
  end

  f52(localPlayerTab, "WalkSpeed", "WalkSpeedEnabled", "WalkSpeedValue", 16, 40, 20, f47)
  f52(localPlayerTab, "JumpPower", "JumpPowerEnabled", "JumpPowerValue", 50, 90, 50, f49)
  f52(localPlayerTab, "FOV", "FOVEnabled", "FOVValue", 70, 120, 70, f50)

  getToggle(localPlayerTab, { Title = "Water Walk" }, "WaterWalk", function(p44)
    if p44 then
      if not flag then
        flag = true

        for _, value49 in ipairs(workspace:GetDescendants()) do
          f13(value49)
        end

        workspace.DescendantAdded:Connect(function(descendant5)
          if f12(descendant5) then
            f13(descendant5)
          end
        end)
      end

      for n = #list2, 1, -1 do
        local instance30 = list2[n]

        if instance30 and instance30.Parent then
          pcall(f10, instance30, true)
        else
          table.remove(list2, n)
        end
      end
    else
      for key16 in pairs(map4) do
        if key16 and key16.Parent then
          pcall(f10, key16, false)
        end
      end
    end
  end)
  getToggle(localPlayerTab, { Title = "Ghost Mode" }, "GhostMode")
  getToggle(localPlayerTab, { Title = "NoClip" }, "NoClip", function(p45) pcall(f9, p45) end)
  getToggle(
    localPlayerTab, { Title = "Safe Mode", Desc = "+150 studs safe" }, "SafeMode",
    function(p46) pcall(findFirstChild2, p46) end
  )
  getToggle(localPlayerTab, { Title = "Inf Jump" }, "InfJump")

  f52(visualTab, "Full Bright", "FullBrightEnabled", "FullBrightValue", 1, 100, 50, function(
    p47, p48
  )
    pcall(function()
      if p48 then
        if not map5 then
          map5 = {
            Brightness = lighting.Brightness,
            ClockTime = lighting.ClockTime,
            GlobalShadows = lighting.GlobalShadows,
            OutdoorAmbient = lighting.OutdoorAmbient,
            Ambient = lighting.Ambient,
            ExposureCompensation = lighting.ExposureCompensation,
          }
        end

        local v60 = math.clamp(tonumber(p47) or 50, 1, 100) / 100
        local rounded8 = math.floor(55 + v60 * 200)

        lighting.Brightness = 0.5 + v60 * 5.5
        lighting.ClockTime = 12 + v60 * 2
        lighting.GlobalShadows = v60 < 0.35

        local color18 = Color3.fromRGB(rounded8, rounded8, rounded8)
        local color19 = Color3.fromRGB(rounded8, rounded8, rounded8)

        lighting.OutdoorAmbient = color18
        lighting.Ambient = color19
        lighting.ExposureCompensation = (v60 - 0.5) * 0.6
      elseif map5 then
        for key17, value50 in pairs(map5) do
          lighting[key17] = value50
        end

        map5 = nil
      end
    end)
  end)
end

local v61

do
  getToggle(visualTab, { Title = "Esp Name" }, "Name", function(p49)
    for _, _ in ipairs(players2:GetPlayers()) do
    end
  end)
  getToggle(visualTab, { Title = "Esp Health" }, "Health")
  getToggle(visualTab, { Title = "Esp Distance" }, "Distance")
  getToggle(visualTab, { Title = "Esp Gun" }, "EspGun", function(p50)
    if p50 then
      connect2()
      f22()
    else
      f30()
    end
  end)
  getToggle(visualTab, { Title = "Remove Fog" }, "RemoveFog", function(p51)
    pcall(function()
      if p51 then
        if not v61 then
          local atmosphere = lighting:FindFirstChildOfClass("Atmosphere")
          v61 = {
            FogStart = lighting.FogStart,
            FogEnd = lighting.FogEnd,
            FogColor = lighting.FogColor,
            AtmoDensity = atmosphere and atmosphere.Density or nil,
            AtmoOffset = atmosphere and atmosphere.Offset or nil,
          }
        end

        lighting.FogStart = 1000000
        lighting.FogEnd = 1000000

        for _, value51 in ipairs(lighting:GetDescendants()) do
          if value51:IsA("Atmosphere") then
            value51.Density = 0
            value51.Offset = 0
          end
        end
      elseif v61 then
        local fogStart = v61.FogStart
        local fogEnd = v61.FogEnd
        local fogColor = v61.FogColor

        lighting.FogStart = fogStart
        lighting.FogEnd = fogEnd
        lighting.FogColor = fogColor

        local atmosphere2 = lighting:FindFirstChildOfClass("Atmosphere")

        if atmosphere2 and v61.AtmoDensity ~= nil then
          local atmoDensity = v61.AtmoDensity
          local atmoOffset = v61.AtmoOffset

          atmosphere2.Density = atmoDensity
          atmosphere2.Offset = atmoOffset
        end

        v61 = nil
      end
    end)
  end)

  local values = {}
  local v62 = {}

  for _, value52 in ipairs(list5) do
    table.insert(values, value52.name)
    v62[value52.name] = value52.items
  end

  local name7 = list5[1].name
  local v63 = "AK47"
  local commandDropdown = commandTab:Dropdown({
    Title = "Command",
    Values = v62[name7],
    Value = v63,
    Callback = function(value53) v63 = value53 end,
  })

  commandTab:Dropdown({
    Title = "Sub-Tab",
    Values = values,
    Value = name7,
    Callback = function(value54)
      name7 = value54
      local v64 = v62[value54] or {}

      local function refresh()
        if commandDropdown.Refresh then
          commandDropdown:Refresh(v64, true)
        end
      end

      v63 = v64[1]
    end,
  })
  commandTab:Button({
    Title = "Auto Command",
    Callback = function()
      if v63 then
        f46(v63)
      end
    end,
  })
end

getToggle(miscTab, { Title = "Anti-Disconnect" }, "AntiDisconnect")
getToggle(miscTab, { Title = "Show FPS" }, "ShowFPS", f8)
getToggle(miscTab, { Title = "Show Ping" }, "ShowPing", f8)
getToggle(miscTab, { Title = "Show Server Time" }, "ShowServerTime", f8)
getToggle(miscTab, { Title = "Anti-AFK" }, "AntiAfk")
getToggle(miscTab, { Title = "Infinite Zoom" }, "InfZoom")
getToggle(miscTab, { Title = "Camera Shaker Remover" }, "CameraShakerRemover")
getToggle(miscTab, { Title = "Auto Reconnect" }, "AutoReconnect")

miscTab:Button({
  Title = "Server Hop",
  Callback = function()
    task.spawn(function()
      local list7 = {}

      local function httpGet()
        local jsonDecode2 = httpService:JSONDecode(game:HttpGet(
          "https://games.roblox.com/v1/games/"
          .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        ))

        for _, value55 in ipairs(jsonDecode2 and jsonDecode2.data or {}) do
          if value55.maxPlayers and value55.playing and value55.playing < value55.maxPlayers
            and value55.id ~= game.JobId then
            table.insert(list7, value55.id)
          end
        end
      end

      if #list7 > 0 then
        teleportService:TeleportToPlaceInstance(
          game.PlaceId, list7[math.random(1, #list7)], localPlayer
        )
      end
    end)
  end,
})
miscTab:Button({
  Title = "Rejoin Server",
  Callback = function()
    task.spawn(function()
      if #players2:GetPlayers() <= 1 then
        teleportService:Teleport(game.PlaceId, localPlayer)
      else
        teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
      end
    end)
  end,
})
miscTab:Button({
  Title = "Copy JobID",
  Callback = function()
    if setclipboard then
      setclipboard(game.JobId)
    end
  end,
})

v4 = true

v5.NoClip = true
v5.SafeMode = false
v5.AimLockEnabled = false

for key18, value56 in pairs(map2) do
  if v5[key18] ~= nil then
    pcall(value56, v5[key18])
  end
end

do
  for key19, value57 in pairs(map) do
    if v5[key19] ~= nil then
      pcall(value57, v5[key19])
    end
  end

  f34(false)
  v15.Visible = not not v5.AutoFarmPlayer
  f20(v5.AutoFarmPlayer and v5.AutoKillEngaged)
  frame3.Visible = not not v5.TargetLootGun
  v4 = false
  f9(true)
  f8()

  local function connect4(p52)
    if p52 == localPlayer then
      return
    end

    p52.CharacterAdded:Connect(function()
      if v5.Name then
        f28(p52, true)
      end
    end)
  end

  for _, value58 in ipairs(players2:GetPlayers()) do
    connect4(value58)
  end

  players2.PlayerAdded:Connect(connect4)
  players2.PlayerRemoving:Connect(function(player)
    local v65 = live5[player]

    if v65 then
      pcall(function()
        for _, value59 in ipairs({ "Name", "HpBg", "Dist" }) do
          v65[value59]:Destroy()
        end
      end)
      live5[player] = nil
    end
  end)
end

do
  localPlayer.CharacterAdded:Connect(function()
    task.wait(0.2)

    if v5.WalkSpeedEnabled then
      f47(v5.WalkSpeedValue, true)
    end

    if v5.JumpPowerEnabled then
      f49(v5.JumpPowerValue, true)
    end

    if v5.FOVEnabled then
      f50(v5.FOVValue, true)
    end

    if v5.NoClip then
      f9(true)
    end

    if v5.SafeMode then
      findFirstChild2(true)
    else
      destroy()
      cframe3 = nil
    end
  end)
  local v66 = tick()
  local count5 = 0
  local v67 = v66
  local v68 = 0
  local v69 = 0

  runService2.Stepped:Connect(function()
    if v5.NoClip then
      f9(true)
    end

    if v5.WaterWalk then
      for i6 = 1, #list2 do
        local instance31 = list2[i6]

        if instance31 and instance31.Parent and not instance31.CanCollide then
          pcall(function() instance31.CanCollide = true end)
        end
      end
    end
  end)
  runService2.RenderStepped:Connect(function()
    currentCamera = workspace.CurrentCamera
    count5 = count5 + 1
    local v70 = tick()

    if v70 - v67 >= 1 then
      rounded = math.floor(count5 / (v70 - v67))
      count5 = 0
      v67 = v70
    end

    if v5.AutoFarmPlayer and v5.AutoKillEngaged then
      pcall(function()
        local v71, v72 = getPlayers2()

        if v71 then
          instance16.Text = "<35%: " .. v71.Name .. " (" .. math.floor(v72 * 100) .. "%)"
          findFirstChild9(v71)
        else
          instance16.Text = "<35%: None"
        end
      end)
    end

    if v5.AimLockEnabled and currentCamera and highest == 0 then
      pcall(function()
        local v73 = v43

        if not findFirstChild10(v73) then
          v73 = findFirstChild11()
          v43 = v73
          instance12.Text = v73 and "Target: " .. v73.Name or "Target: None"
        end

        local head = v73
          and v73.Character
          and (v73.Character:FindFirstChild("Head")
            or v73.Character:FindFirstChild("HumanoidRootPart"))

        if head then
          currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, head.Position)
        end
      end)
    end

    if v5.CameraShakerRemover and currentCamera and v70 - v68 >= 0.35 then
      v68 = v70

      for _, value60 in ipairs(currentCamera:GetChildren()) do
        if value60:IsA("Model")
          and (value60.Name:lower():find("shake") or value60.Name:lower():find("recoil")) then
          pcall(value60.Destroy, value60)
        end
      end
    end

    local name8 = v5.Name
    local health = v5.Health
    local distance = v5.Distance
    local v74 = name8 or health or distance
    local humanoidRootPart15 = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")
    local position8 = humanoidRootPart15 and humanoidRootPart15.Position

    for _, value61 in ipairs(players2:GetPlayers()) do
      if value61 ~= localPlayer then
        local textLabel = makeTextLabel2(value61)
        local character7 = value61.Character
        local humanoidRootPart16 = character7 and character7:FindFirstChild("HumanoidRootPart")
        local humanoid15 = character7 and character7:FindFirstChildOfClass("Humanoid")

        if v74 and currentCamera and humanoidRootPart16 and humanoid15 and humanoid15.Health > 0 then
          local head2 = character7:FindFirstChild("Head")
          local position9 = humanoidRootPart16.Position
          local worldToViewportPoint = currentCamera:WorldToViewportPoint(head2
              and head2.Position + Vector3.new(0, 0.95, 0)
            or position9 + Vector3.new(0, 3, 0))
          local worldToViewportPoint2 = currentCamera:WorldToViewportPoint(position9
            - Vector3.new(0, 3.2, 0))
          local screenPoint, onScreen = currentCamera:WorldToViewportPoint(position9)

          if onScreen and screenPoint.Z > 0 then
            local x3 = screenPoint.X
            local v75 = math.min(worldToViewportPoint.Y, worldToViewportPoint2.Y) - 2

            textLabel.Dist.Visible = distance

            if distance then
              local rounded9 = position8
              rounded9 = position8 and math.floor((position8 - position9).Magnitude)

              local rounded10 = rounded9
              rounded10 = rounded9 or math.floor(screenPoint.Z)

              if textLabel.LastDist ~= rounded10 then
                local dist = textLabel.Dist
                local v76 = tostring(rounded10)

                textLabel.LastDist = rounded10
                dist.Text = v76 .. "m"
              end

              textLabel.Dist.Position = UDim2.new(0, x3, 0, v75)
              v75 = v75 - 14
            end

            local hpBg = textLabel.HpBg
            local hpFill = textLabel.HpFill
            hpBg.Visible = health
            hpFill.Visible = health

            if health then
              local clamped4 = math.clamp(
                humanoid15.Health / math.max(1, humanoid15.MaxHealth), 0, 1
              )

              if math.abs(clamped4 - textLabel.LastHpRatio) >= 0.005 then
                local hpFill2 = textLabel.HpFill
                local udim30 = UDim2.new(clamped4, 0, 1, 0)

                textLabel.LastHpRatio = clamped4
                hpFill2.Size = udim30
              end

              textLabel.HpBg.Position = UDim2.new(0, x3, 0, v75)
              v75 = v75 - 9
            end

            textLabel.Name.Visible = name8

            if name8 then
              textLabel.Name.Position = UDim2.new(0, x3, 0, v75)
            end
          else
            f32(textLabel)
          end
        else
          f32(textLabel)
        end
      end
    end

    if v5.EspGun and currentCamera then
      local viewportSize3 = currentCamera.ViewportSize
      local list8 = {}

      for key20, value62 in pairs(live4) do
        if not key20 or not key20.Parent or not value62.part or not value62.part.Parent
          or not f19(value62.part.Position) then
          f23(key20)
        elseif getPlayers(key20, value62.part) then
          if value62.tag then
            value62.tag.Visible = false
          end
        else
          local screenPoint2, onScreen2 = currentCamera:WorldToViewportPoint(value62
            .part.Position + Vector3.new(
            0, 1.2, 0
          ))

          if onScreen2 and screenPoint2.Z > 0 and screenPoint2.Z <= 2000 then
            local rounded11 = position8
            rounded11 = position8 and math.floor((value62.part.Position - position8).Magnitude)

            local rounded12 = rounded11
            rounded12 = rounded11 or math.floor(screenPoint2.Z)

            table.insert(list8, {
              entry = value62,
              x = screenPoint2.X,
              y = screenPoint2.Y,
              dist = rounded12,
            })
          elseif value62.tag then
            value62.tag.Visible = false
          end
        end
      end

      table.sort(list8, function(p53, p54) return p53.dist < p54.dist end)
      local list9 = {}
      local highest2 = math.max(55, viewportSize3.X - 51 - 4)
      local highest3 = math.max(12, viewportSize3.Y - 8 - 4)

      for i7 = 1, #list8 do
        local v77 = list8[i7]
        local clamped5 = math.clamp(v77.x, 55, highest2)
        local clamped6 = math.clamp(v77.y, 12, highest3)

        for i8 = 1, 15 do
          local flag7 = false

          for i9 = 1, #list9 do
            local v78 = list9[i9]

            if math.abs(clamped5 - v78.x) < 104 and math.abs(clamped6 - v78.y) < 18 then
              flag7 = true
              clamped6 = v78.y - 18 >= 12 and v78.y - 18 or math.clamp(v78.y + 18, 12, highest3)
              break
            end
          end

          if not flag7 then
            break
          end
        end

        table.insert(list9, { x = clamped5, y = clamped6 })

        if v77.entry.tag then
          v77.entry.tag.Text = string.format("%s [%dm]", v77.entry.gunName, v77.dist)
          v77.entry.tag.Position = UDim2.new(
            0, math.floor(clamped5 + 0.5), 0, math.floor(clamped6 + 0.5)
          )
          v77.entry.tag.Visible = true
        end
      end
    elseif next(live4) ~= nil then
      f30()
    end
  end)
  runService2.Heartbeat:Connect(function()
    local now5 = os.clock()

    if now5 - v69 >= 0.03 then
      v69 = now5

      if v5.WalkSpeedEnabled then
        f47(v5.WalkSpeedValue, true)
      end

      if v5.JumpPowerEnabled then
        f49(v5.JumpPowerValue, true)
      end

      if v5.FOVEnabled then
        f50(v5.FOVValue, true)
      end
    end

    if v5.SafeMode then
      local humanoidRootPart17 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart17 and v19 and v20 then
        makePart(humanoidRootPart17.Position.X, v19, humanoidRootPart17.Position.Z)

        if humanoidRootPart17.Position.Y < v19 - 2 or humanoidRootPart17.Position.Y > v20 + 18 then
          humanoidRootPart17.AssemblyLinearVelocity = Vector3.zero
          humanoidRootPart17.CFrame = CFrame.new(
            humanoidRootPart17.Position.X, v20, humanoidRootPart17.Position.Z
          ) * humanoidRootPart17.CFrame.Rotation
        end
      end
    end

    if v5.AntiDisconnect then
      pcall(function()
        local v79 = settings()
        v79:GetService("NetworkSettings").IncomingReplicationLag = 0
      end)
    end

    if v5.HitboxEnabled then
      for _, value63 in ipairs(players2:GetPlayers()) do
        local humanoidRootPart18 = value63 ~= localPlayer and value63.Character
          and value63.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart18 then
          if not map3[humanoidRootPart18] then
            map3[humanoidRootPart18] = humanoidRootPart18.Size
          end

          if humanoidRootPart18.Size ~= vector then
            pcall(function()
              humanoidRootPart18.Size = vector
              humanoidRootPart18.Transparency = 0.7
              humanoidRootPart18.CanCollide = false
            end)
          end
        end
      end
    elseif next(map3) ~= nil then
      f36()
    end

    if v5.AutoFarmPlayer and not v5.AutoKillEngaged then
      pcall(function()
        local v80, v81 = getPlayers2()
        instance16.Text = "<35%: "
          .. (v80 and v80.Name .. " (" .. math.floor(v81 * 100) .. "%)" or "None")
      end)
    end

    if v5.AutoFarm then
      pcall(function()
        local character8 = localPlayer.Character
        local humanoidRootPart19 = character8 and character8:FindFirstChild("HumanoidRootPart")
        local humanoid16 = character8 and character8:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart19 and humanoid16 then
          local zero13 = Vector3.zero
          local zero14 = Vector3.zero

          humanoidRootPart19.AssemblyLinearVelocity = zero13
          humanoidRootPart19.AssemblyAngularVelocity = zero14

          if humanoid16.PlatformStand then
            humanoid16.PlatformStand = false
          end

          if humanoid16.MaxHealth < 999999 then
            humanoid16.MaxHealth = 999999
          end

          humanoid16.Health = humanoid16.MaxHealth
          cframe6 = cframe6 or CFrame.new(0, 999999999, 0) * humanoidRootPart19.CFrame.Rotation
          humanoidRootPart19.CFrame = cframe6

          for _, value64 in ipairs(character8:GetDescendants()) do
            if value64:IsA("BasePart") then
              value64.CanCollide = false
            elseif value64:IsA("TouchTransmitter") then
              pcall(value64.Destroy, value64)
            end
          end
        end
      end)
    end

    if v5.GhostMode then
      pcall(function()
        local humanoidRootPart20 = localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart20 then
          f16(humanoidRootPart20)
        else
          f14()
        end
      end)
    elseif next(live) ~= nil then
      pcall(f14)
    end

    pcall(function()
      if v5.InfZoom then
        localPlayer.CameraMaxZoomDistance = 999999
        localPlayer.CameraMinZoomDistance = 0.5
      elseif localPlayer.CameraMaxZoomDistance == 999999 then
        localPlayer.CameraMaxZoomDistance = 128
      end
    end)

    if v5.TpFollow and v44 and v44.Character then
      pcall(function()
        local humanoidRootPart21 = v44.Character:FindFirstChild("HumanoidRootPart")
        local humanoidRootPart22 = localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart21 and humanoidRootPart22 then
          humanoidRootPart22.CFrame = humanoidRootPart21.CFrame + Vector3.new(0, 3, 0)
        end
      end)
    end

    if v5.Spectate and v44 and v44.Character and currentCamera then
      pcall(function()
        local humanoid17 = v44.Character:FindFirstChildOfClass("Humanoid")

        if humanoid17 then
          currentCamera.CameraSubject = humanoid17
        end
      end)
    end
  end)

  userInputService.JumpRequest:Connect(function()
    if v5.InfJump then
      pcall(function()
        local humanoid18 = localPlayer.Character
          and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid18 then
          humanoid18:ChangeState(Enum.HumanoidStateType.Jumping)
        end
      end)
    end
  end)
end

task.spawn(function()
  while true do
    if v5.TargetLootGun and frame3.Visible then
      connect2()
      pcall(f26)
    end

    task.wait(0.6)
  end
end)
task.spawn(function()
  while true do
    if v1 and v5.AutoJoinGame then
      task.wait(3.5)
    else
      task.wait(2)
    end
  end
end)
task.spawn(function()
  while task.wait(1) do
    pcall(function()
      local dataPing = v2.Network and v2.Network.ServerStatsItem
        and v2.Network.ServerStatsItem["Data Ping"]

      if dataPing and typeof(dataPing.GetValue) == "function" then
        rounded2 = math.floor(dataPing:GetValue())
      end

      f8()
    end)
  end
end)
task.spawn(function()
  localPlayer.Idled:Connect(function()
    if v5.AntiAfk then
      pcall(function()
        virtualUser:Button2Down(Vector2.zero, workspace.CurrentCamera.CFrame)
        task.wait(1)
        virtualUser:Button2Up(Vector2.zero, workspace.CurrentCamera.CFrame)
      end)
    end
  end)
  pcall(function()
    coreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(child)
      if v5.AutoReconnect and child.Name == "ErrorPrompt" then
        task.wait(1)
        local findFirstChild13 = child:FindFirstChild("OkButton", true)

        if findFirstChild13 then
          virtualUser:Button1Click(Vector2.new(findFirstChild13.AbsolutePosition.X
            + findFirstChild13.AbsoluteSize.X / 2, findFirstChild13.AbsolutePosition.Y
            + findFirstChild13.AbsoluteSize.Y / 2))
          task.wait(2)
        end

        teleportService:Teleport(game.PlaceId, localPlayer)
      end
    end)
  end)
end)

-- https://leakd.fr
