-- Deobfuscated by gg/obliviondbf (Prometheus)
local players = game:GetService("Players")
local localPlayer = players.LocalPlayer

if not ({ [77900175935766] = true, [109001332046330] = true, [103482638954920] = true })[game.PlaceId] then
  pcall(function()
    localPlayer:Kick([[
[MEOMC HUB - ERROR 268]
This game is not supported!]])

    return
  end)

  return
else
  val = game.PlaceId == 77900175935766

  tweenService = game:GetService("TweenService")

  runService = game:GetService("RunService")

  stats = game:GetService("Stats")

  httpService = game:GetService("HttpService")

  teleportService = game:GetService("TeleportService")

  do

    userInputService = game:GetService("UserInputService")

    guiService = game:GetService("GuiService")

    lighting = game:GetService("Lighting")

    coreGui = game:GetService("CoreGui")

    workspace:FindFirstChildOfClass("Terrain")
    currentCamera = workspace.CurrentCamera
  end

  do
    do
      do
        do
          do
            do
              do
                do
                  do
                    do
                      do
                        do
                          do
                            do
                              do
                                playerGui = localPlayer:WaitForChild("PlayerGui")

                                function safeCall6(val84)
                                  local success = not (pcall(function()
                                    val84.Parent = coreGui
                                    return
                                  end))

                                  if success or not val84.Parent then
                                    val84.Parent = playerGui
                                  end

                                  return
                                end

                                for index, value in ipairs({
                                  "MeoMCHubNoel_CleanHeaderTest", "MeoMCHubV1", "MeoMCStatsFloating", "MeoMCShowDieGUI", "MeoMCAimFloating", "MeoMCAutoKillPlayerHud", "MeoMCTargetLootGunHud", "MeoMCHitboxFloating", "MeoMCSusLoading", "WelcomeToMeoMCHub", "MeoMCWelcomeDark5s", "MeoMCTracerFallbackGui", "MeoMC2DEspGui", "SingleTestAutoLootGun", "TestAutoLootGunGui", "MeoMC_Test_GunESP_Gui", "MeoMC_Test_PlayAgain_1Func", "MeoMC_Test_AutoPlayAgain", "MeoMC_Test_Replay_Toggle", "MeoMC_ReplayScan_Menu", "MeoMC_ReplayScan_Boxes", }) do
                                  local val85 = value

                                  for index2, value2 in ipairs({ coreGui, playerGui }) do
                                    local object = value2

                                    pcall(function()
                                      local findFirstChild = object:FindFirstChild(val85)

                                      if findFirstChild then
                                        findFirstChild:Destroy()
                                      end

                                      return
                                    end)
                                  end
                                end

                                pcall(function()

                                  local meoMCMainSafeFloor = workspace:FindFirstChild("MeoMC_Main_SafeFloor")

                                  if meoMCMainSafeFloor then
                                    meoMCMainSafeFloor:Destroy()
                                  end

                                  return
                                end)

                                color2 = Color3.fromRGB(16, 19, 35)
                                color3 = Color3.fromRGB(7, 10, 19)
                                color4 = Color3.fromRGB(22, 27, 47)
                                local color5 = Color3.fromRGB(13, 17, 30)
                                local color6 = Color3.fromRGB(24, 31, 53)
                                local color7 = Color3.fromRGB(31, 40, 67)
                                local color8 = Color3.fromRGB(9, 12, 22)
                                local color9 = Color3.fromRGB(56, 189, 248)
                                local color10 = Color3.fromRGB(244, 114, 182)
                                local color11 = Color3.fromRGB(250, 204, 21)
                                local color12 = Color3.fromRGB(251, 113, 133)
                                local color13 = Color3.fromRGB(248, 250, 252)
                                local color14 = Color3.fromRGB(148, 163, 184)
                                local color15 = Color3.fromRGB(115, 135, 180)
                                local

                                val2 = {
                                  CanvasTop = color2, CanvasBottom = color3, HeaderBg = color4, TabBarBg = color5, TileBg = color6, TileAlt = color7, WellBg = color8, PrismCyan = color9, PrismPink = color10, PrismGold = color11, Danger = color12, Ink = color13, Muted = color14, Border = color15, }
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  do
    function helper(val86, val87, val88, val89)
      local border = val87
      border = val87 or val2.Border

      return val3("UIStroke", {
        Color = border, Thickness = val88 or 1.2, Transparency = val89 or 0.18, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, }, val86)
    end

    val3 = function(p6, p7, p8)
      local instance = Instance.new(p6)
      local val90 = pairs

      for v134, v135 in val90(p7 or {}) do
        instance[v134] = v135
      end

      if p8 then
        instance.Parent = p8
      end

      return instance
    end

    function helper2(val91, val92, val93, val94, val95)
      local quint = val94
      quint = val94 or Enum.EasingStyle.Quint

      local out = val95 or Enum.EasingDirection.Out

      local create = tweenService:Create(val91, TweenInfo.new(val92, quint, out), val93)
      create:Play()

      return create
    end

    function helper27(val96, val97)
      return val3("UICorner", { CornerRadius = (UDim.new(0, val97 or 12)) }, val96)
    end

    function helper3(val98, val99, val100)
      local element = val99 or val98
      element.Active = true

      element.InputBegan:Connect(function(input)
        local val105 = not val101
        local val106 = val105

        if val105 then

          val106 = input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        end

        if val106 then
          val101 = true
          val102 = input
          val103 = input.Position
          val104 = val98.Position
          val98:SetAttribute("IsDraggingHud", true)
          val4 = val4 + 1
          local currentCamera2 = workspace.CurrentCamera

          if currentCamera2 then
            cframe2 = currentCamera2.CFrame
          end
        end

        return
      end)

      userInputService.InputChanged:Connect(function(input2)
        local val107 = val101
        local val108 = val107

        if val107 then
          local val109 = input2 == val102
          local val110 = val109

          if val109 then

            val110 = input2.UserInputType == Enum.UserInputType.MouseMovement
              or input2.UserInputType == Enum.UserInputType.Touch
          end

          val108 = val110
        end

        if val108 then
          local val111 = input2.Position - val103

          local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize

          local vector2 = viewportSize or Vector2.new(1280, 720)

          local x = val98.AbsoluteSize.X > 0 and val98.AbsoluteSize.X or val98.Size.X.Offset

          local y = val98.AbsoluteSize.Y > 0 and val98.AbsoluteSize.Y or val98.Size.Y.Offset

          val98.Position = UDim2.new(val104.X.Scale, math.clamp(
            val104.X.Offset + val111.X, 0, math.max(0, vector2.X - x)
          ), val104.Y.Scale, math.clamp(
            val104.Y.Offset + val111.Y, 0, math.max(0, vector2.Y - y)
          ))

          local val112 = cframe2
          local val113 = val112
          local currentCamera3 = workspace.CurrentCamera

          if val112 then

            val113 = currentCamera3 and currentCamera3.CameraType == Enum.CameraType.Custom
          end

          if val113 then
            local lookVector = cframe2.LookVector

            if lookVector.Magnitude > 0.001 then
              currentCamera3.CFrame = CFrame.lookAt(currentCamera3.CFrame.Position, currentCamera3.CFrame.Position
                + lookVector.Unit)
            end
          end
        end

        return
      end)

      local function helper42(val114)
        local val115 = val101
        local val116 = val115

        if val115 then

          val116 = not val114 or val114 == val102
        end

        if val116 then
          val101 = false
          val102 = nil
          val103 = nil
          val104 = nil
          cframe2 = nil
          val98:SetAttribute("IsDraggingHud", false)
          val4 = math.max(0, val4 - 1)

          if val100 then
            pcall(val100, val98)
          end
        end

        return
      end

      userInputService.InputEnded:Connect(function(input3)
        if input3 == val102 then
          helper42(input3)
        end

        return
      end)

      userInputService.TouchEnded:Connect(function(part)
        if part == val102 then
          helper42(part)
        end

        return
      end)

      return
    end

    function helper28(val117, val118, val119)
      local val120 = not val117

      local element2

      if val120 or not (val117:IsA("GuiButton")) then
        return
      else
        element2 = val119 or val117
        element2.ClipsDescendants = true

        val117.InputBegan:Connect(function(input4)
          local val121 = input4.UserInputType == Enum.UserInputType.MouseButton1

          if val121 or input4.UserInputType == Enum.UserInputType.Touch then
            task.spawn(function()
              local absolutePosition = element2.AbsolutePosition
              local absoluteSize = element2.AbsoluteSize
              local val122 = math.max(1, absoluteSize.X)
              local val123 = math.max(1, absoluteSize.Y)
              local val124 = math.min((math.max(val122, val123)) * 1.5, 125)
              local vector3 = Vector2.new(0.5, 0.5)

              local udim = UDim2.new(
                0, math.clamp(input4.Position.X - absolutePosition.X, 0, val122), 0, math.clamp(input4.Position.Y - absolutePosition.Y, 0, val123)
              )

              local udim2 = UDim2.new(0, 6, 0, 6)
              local prismCyan = val118
              prismCyan = val118 or val2.PrismCyan

              local parent = val3("Frame", {
                AnchorPoint = vector3, Position = udim, Size = udim2, BackgroundColor3 = prismCyan, BackgroundTransparency = 0.42, BorderSizePixel = 0, Active = false, ZIndex = (element2.ZIndex or 5) + 3, }, element2)

              helper27(parent, 999)

              helper2(
                parent, 0.35, { Size = (UDim2.new(0, val124, 0, val124)), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad
              ).Completed:Wait()

              if parent.Parent then
                parent:Destroy()
              end

              return
            end)
          end

          return
        end)

        return
      end
    end

    val4 = 0
    val5 = {}
  end

  do
    iterate10 = nil

    val6 = val3("ScreenGui", {
      Name = "MeoMCHubNoel_CleanHeaderTest", ResetOnSpawn = false, DisplayOrder = 999, })

    safeCall6(val6)

    val7 = val3("ScreenGui", {
      Name = "MeoMC2DEspGui", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 950, })

    safeCall6(val7)

    val8 = val3("Frame", {
      Size = (UDim2.new(0, 228, 0, 152)), Position = (UDim2.new(1, -242, 1, -164)), BackgroundTransparency = 1, Active = false, ZIndex = 80, }, val6)

    val3("UIListLayout", {
      VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = (UDim.new(0, 6)), SortOrder = Enum.SortOrder.LayoutOrder, }, val8)

    function waitLoop(val125, val126)
      task.spawn(function()

        local prismCyan2 = val126 and val2.PrismCyan or val2.Danger

        local val127 = val3("Frame", {
          Size = (UDim2.new(1, 0, 0, 34)), Position = (UDim2.new(1, 60, 0, 0)), BackgroundColor3 = val2.TileAlt, BackgroundTransparency = 0.06, BorderSizePixel = 0, ZIndex = 81, }, val8)

        helper27(val127, 11)
        helper(val127, prismCyan2, 1.2, 0.15)
        local udim3 = UDim2.new(1, -18, 1, 0)

        local val128 = val3("TextLabel", {
          Size = udim3, Position = (UDim2.new(0, 12, 0, 0)), BackgroundTransparency = 1, Text = val125, TextColor3 = val2.Ink, TextSize = 10.5, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 82, }, val127)

        helper2(val127, 0.28, { Position = (UDim2.new(0, 0, 0, 0)) }, Enum.EasingStyle.Back)
        task.wait(1.75)
        local element3 = helper2(val127, 0.24, { BackgroundTransparency = 1 })
        helper2(val128, 0.24, { TextTransparency = 1 })

        element3.Completed:Wait()

        if val127.Parent then
          val127:Destroy()
        end

        return
      end)

      return
    end

    function helper4(val129, val130)
      local currentCamera4 = workspace.CurrentCamera
      local viewportSize2 = currentCamera4
      viewportSize2 = currentCamera4 and workspace.CurrentCamera.ViewportSize

      local vector4 = viewportSize2 or Vector2.new(1280, 720)

      local val131 = val129.AbsoluteSize.X > 0 and val129.AbsoluteSize.X or val129.Size.X.Offset

      local val132 = val129.AbsoluteSize.Y > 0 and val129.AbsoluteSize.Y
      local offset = val132

      if not val132 then

        offset = val129.Size.Y.Offset > 0 and val129.Size.Y.Offset or val9
      end

      local position3 = val130 or val129.Position
      return position3.X.Scale * vector4.X + position3.X.Offset, position3.Y.Scale * vector4.Y + position3.Y.Offset, val131, offset, vector4.X, vector4.Y
    end

    val9 = 58
  end

  function helper5(val133, val134, val135, val136, val137, val138, val139, val140, val141)
    local val142 = val141 or 0
    local val143 = val133 < val137 + val139 + val142
    local val144 = val143

    if val143 then
      local val145 = val133 + val135 + val142 > val137
      local val146 = val145

      if val145 then

        val146 = val134 < val138 + val140 + val142 and val134 + val136 + val142 > val138
      end

      val144 = val146
    end

    return val144
  end

  local

  local function helper43(name, displayOrder, val147, val148, val149, val150)
    local val151 = val3("ScreenGui", {
      Name = name, ResetOnSpawn = false, DisplayOrder = displayOrder, })

    safeCall6(val151)

    local udim4 = val150
    udim4 = val150 and UDim2.new(0, 114, 0, 0)

    local udim5 = udim4
    udim5 = udim4 or UDim2.new(0, 114, 0, val9)

    local val152 = val150 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None

    local val153 = val3("Frame", {
      Size = udim5, AutomaticSize = val152, Position = (UDim2.new(0, val147, 0, val148)), BackgroundColor3 = val2.WellBg, BackgroundTransparency = 0.14, BorderSizePixel = 0, Active = true, Visible = val149 ~= false, }, val151)

    helper27(val153, 8)
    helper(val153, val2.PrismCyan, 1.2, 0.15)

    helper3(val153, val153, function(p40)
      if iterate10 then
        iterate10(p40)
      end

      return
    end)

    val153:GetPropertyChangedSignal("Visible"):Connect(function()

      if val153.Visible and iterate10 then
        iterate10(val153)
      end

      return
    end)

    table.insert(val5, val153)
    return val153
  end

  do
    function iterate10(val154)
      task.defer(function()
        local val155 = {}

        for index3, value3 in ipairs(val5) do
          local visible = value3

          if value3 then

            visible = value3.Parent and value3.Visible
          end

          if visible then
            table.insert(val155, value3)
          end
        end

        if #val155 <= 1 then
          return
        else
          table.sort(val155, function(p42, p43)
            if p42 == val154 then
              return true
            else
              if p43 == val154 then
                return false
              else
                if (p42:GetAttribute("IsDraggingHud")) then
                  return true
                else
                  if (p43:GetAttribute("IsDraggingHud")) then
                    return false
                  else
                    return p42.Position.Y.Offset < p43.Position.Y.Offset
                  end
                end
              end
            end
          end)

          local val156 = #val155
          local val157 = 1

          while true do
            val157 = 1 + val157

            if not (val156 >= val157) then
              break
            end

            local val158 = val157
            local object2 = val155[val158]

            if not (object2:GetAttribute("IsDraggingHud")) then
              local val164
              val163, val161, val164, val162, val159, val160 = helper4(object2)
              local val165 = val162
              local val166 = math.clamp(val163, 6, math.max(6, val159 - val164 - 6))
              local val167 = math.clamp(val161, 6, math.max(6, val160 - val165 - 6))
              local

              local function helper44(val168, val169)
                local val170 = val158 - 1

                for i = 1, val170 do
                  val174, val171, val172, val173 = helper4(val155[i])

                  if (helper5(val168, val169, val164, val165, val174, val171, val172, val173, 8)) then
                    return true, val174, val171, val172, val173
                  end
                end

                return false
              end

              local val175 = 0

              while true do
                val175 = 1 + val175

                if not (24 >= val175) then
                  break
                end

                local val176 = { helper44(val166, val167) }
                local val177 = val176[3]
                local val178 = val176[4]
                local val179 = val176[5]
                local val180 = val176[2]

                if not val176[1] then
                  break
                else
                  local vector5 = Vector2.new(val180 + val178 + 8, val167)
                  local vector6 = Vector2.new(val166, val177 + val179 + 8)

                  local val181 = {
                    vector5, vector6, (Vector2.new(val180 - val164 - 8, val167)), Vector2.new(val166, val177 - val165 - 8), }

                  local huge = math.huge

                  for index4, value4 in ipairs(val181) do
                    local val182 = math.clamp(value4.X, 6, math.max(6, val159 - val164 - 6))
                    local val183 = math.clamp(value4.Y, 6, math.max(6, val160 - val165 - 6))

                    if not (helper44(val182, val183)) then
                      local magnitude = ((Vector2.new(val182, val183)) - (Vector2.new(val166, val167))).Magnitude

                      if magnitude < huge then
                        huge = magnitude
                        vector7 = Vector2.new(val182, val183)
                      end
                    end
                  end

                  if vector7 then
                    val166 = vector7.X
                    val167 = vector7.Y
                    break
                  else
                    local val184 = math.clamp(val180 + val178 + 8, 6, math.max(6, val159 - val164 - 6))

                    if not (helper44(val184, val167)) then
                      val166 = val184
                    else
                      val167 = math.clamp(val177 + val179 + 8, 6, math.max(6, val160 - val165 - 6))
                    end
                  end
                end
              end

              local udim6 = UDim2.new(0, math.floor(val166 + 0.5), 0, math.floor(val167 + 0.5))

              if object2.Position ~= udim6 then
                helper2(object2, 0.18, { Position = udim6 }, Enum.EasingStyle.Quint)
              end
            end
          end

          return
        end
      end)

      return
    end

    val10 = helper43("MeoMCStatsFloating", 998, 16, 146, true, true)

    val3("UIListLayout", {
      HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = (UDim.new(0, 1)), }, val10)

    val3("UIPadding", { PaddingTop = (UDim.new(0, 2)), PaddingBottom = (UDim.new(0, 4)) }, val10)

    val3("TextLabel", {
      Size = (UDim2.new(1, 0, 0, 14)), BackgroundTransparency = 1, Text = "STATS", TextColor3 = val2.PrismCyan, TextSize = 8.5, Font = Enum.Font.GothamBold, }, val10)

    local

    local function helper45(text)
      local val185 = val3(
        "Frame", { Size = (UDim2.new(1, -8, 0, 13)), BackgroundTransparency = 1 }, val10
      )

      val3("TextLabel", {
        Size = (UDim2.new(0.46, 0, 1, 0)), BackgroundTransparency = 1, Text = text, TextColor3 = val2.Muted, TextSize = 8.5, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, }, val185)

      return val3("TextLabel", {
        Size = (UDim2.new(0.54, 0, 1, 0)), Position = (UDim2.new(0.46, 0, 0, 0)), BackgroundTransparency = 1, Text = "--", TextColor3 = val2.Ink, TextSize = 8.5, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Right, }, val185)
    end

    fps = helper45("FPS:")
    ping = helper45("Ping:")
    time = helper45("Time:")
  end

  do
    val11 = helper43("MeoMCTargetLootGunHud", 1002, 138, 146, false, false)

    val3("TextLabel", {
      Size = (UDim2.new(1, -6, 0, 13)), Position = (UDim2.new(0, 3, 0, 2)), BackgroundTransparency = 1, Text = "LOOT GUN", TextColor3 = val2.PrismCyan, TextSize = 8, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, }, val11)

    val12 = val3("TextLabel", {
      Size = (UDim2.new(1, -8, 0, 14)), Position = (UDim2.new(0, 4, 0, 16)), BackgroundTransparency = 1, Text = "Gun: None", TextColor3 = val2.Ink, TextSize = 8, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, val11)

    val13 = val3("TextButton", {
      Size = (UDim2.new(1, -8, 0, 21)), Position = (UDim2.new(0, 4, 0, 32)), BackgroundColor3 = val2.PrismCyan, Text = "TP Gun", TextColor3 = (Color3.fromRGB(10, 15, 25)), TextSize = 8.5, Font = Enum.Font.GothamBold, BorderSizePixel = 0, }, val11)

    helper27(val13, 5)
    helper28(val13, Color3.fromRGB(255, 255, 255))
  end

  val14 = helper43("MeoMCAimFloating", 996, 16, 214, false, false)

  val3("TextLabel", {
    Size = (UDim2.new(1, -6, 0, 13)), Position = (UDim2.new(0, 3, 0, 2)), BackgroundTransparency = 1, Text = "MEOAIMBOT", TextColor3 = val2.PrismCyan, TextSize = 8, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, }, val14)

  val15 = val3("TextLabel", {
    Size = (UDim2.new(1, -8, 0, 13)), Position = (UDim2.new(0, 4, 0, 16)), BackgroundTransparency = 1, Text = "Target: None", TextColor3 = val2.Ink, TextSize = 8, Font = Enum.Font.GothamMedium, TextTruncate = Enum.TextTruncate.AtEnd, }, val14)

  val16 = val3("TextButton", {
    Size = (UDim2.new(1, -8, 0, 20)), Position = (UDim2.new(0, 4, 0, 33)), BackgroundColor3 = (Color3.fromRGB(235, 50, 50)), Text = "AIM: OFF", TextColor3 = (Color3.fromRGB(255, 255, 255)), TextSize = 8, Font = Enum.Font.GothamBold, BorderSizePixel = 0, }, val14)

  helper27(val16, 5)
  helper28(val16, Color3.fromRGB(255, 255, 255))
  val17 = helper43("MeoMCAutoKillPlayerHud", 1001, 138, 214, false, false)

  val3("TextLabel", {
    Size = (UDim2.new(1, -6, 0, 12)), Position = (UDim2.new(0, 3, 0, 1)), BackgroundTransparency = 1, Text = "AUTO KILL", TextColor3 = val2.PrismCyan, TextSize = 7.8, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, }, val17)

  val18 = val3("TextLabel", {
    Size = (UDim2.new(0.45, 0, 0, 11)), Position = (UDim2.new(0, 4, 0, 13)), BackgroundTransparency = 1, Text = "OFF", TextColor3 = (Color3.fromRGB(248, 113, 113)), TextSize = 7.5, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, val17)

  val19 = val3("TextLabel", {
    Size = (UDim2.new(1, -8, 0, 11)), Position = (UDim2.new(0, 4, 0, 24)), BackgroundTransparency = 1, Text = "<35%: None", TextColor3 = val2.Ink, TextSize = 7.2, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, val17)

  val20 = val3("TextButton", {
    Size = (UDim2.new(1, -8, 0, 18)), Position = (UDim2.new(0, 4, 0, 36)), BackgroundColor3 = (Color3.fromRGB(235, 50, 50)), Text = "KILL: OFF", TextColor3 = (Color3.fromRGB(255, 255, 255)), TextSize = 7.8, Font = Enum.Font.GothamBold, BorderSizePixel = 0, }, val17)

  helper27(val20, 5)

  do
    helper28(val20, Color3.fromRGB(255, 255, 255))

    val21 = val3("ImageButton", {
      Name = "PrismLaunchBtn", Size = (UDim2.new(0, 56, 0, 56)), Position = (UDim2.new(0, 22, 0, 82)), BackgroundColor3 = val2.WellBg, BorderSizePixel = 0, Image = "rbxassetid://123056268075192", ZIndex = 30, }, val6)

    helper27(val21, 17)

    local val186 = helper(val21, Color3.fromRGB(255, 255, 255), 2.2, 0.05)

    val22 = val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.PrismCyan)), (ColorSequenceKeypoint.new(0.5, val2.PrismPink)), ColorSequenceKeypoint.new(1, val2.PrismGold), })), }, val186)

    helper3(val21, val21)
    helper28(val21, val2.PrismPink)

    function helper29()
      task.spawn(function()
        local val187 = val3("Frame", {
          AnchorPoint = (Vector2.new(0.5, 0.5)), Size = (UDim2.new(0, 56, 0, 56)), Position = (UDim2.new(
            0, val21.AbsolutePosition.X + val21.AbsoluteSize.X * 0.5, 0, val21.AbsolutePosition.Y + val21.AbsoluteSize.Y * 0.5
          )), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 28, }, val6)

        helper27(val187, 17)
        local val188 = helper(val187, val2.PrismPink, 2, 0.08)

        local udim2 = helper2(val187, 0.45, { Size = (UDim2.new(0, 96, 0, 96)) }, Enum.EasingStyle.Quad)
        local element4 = helper2(val188, 0.45, { Transparency = 1 }, Enum.EasingStyle.Quad)

        udim2.Completed:Wait()

        element4.Completed:Wait()

        if val187.Parent then
          val187:Destroy()
        end

        return
      end)

      return
    end

    val23 = val3("Frame", {
      Name = "PrismNoelWindow", AnchorPoint = (Vector2.new(0.5, 0.5)), Size = (UDim2.new(0, 508, 0, 326)), Position = (UDim2.new(0.5, 0, 0.5, 0)), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BackgroundTransparency = 0.04, BorderSizePixel = 0, Visible = true, ClipsDescendants = false, ZIndex = 2, }, val6)

    helper27(val23, 23)
  end

  do

    local val189 = helper(val23, Color3.fromRGB(255, 255, 255), 2.2, 0.04)

    val24 = val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.PrismCyan)), (ColorSequenceKeypoint.new(0.35, val2.PrismPink)), (ColorSequenceKeypoint.new(0.7, val2.PrismGold)), ColorSequenceKeypoint.new(1, val2.PrismCyan), })), }, val189)

    val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.CanvasTop)), ColorSequenceKeypoint.new(1, val2.CanvasBottom), })), Rotation = 135, }, val23)

    helper27(val3("Frame", {
      Size = (UDim2.new(0.85, 0, 0.55, 0)), Position = (UDim2.new(-0.15, 0, -0.22, 0)), Rotation = -14, BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BackgroundTransparency = 0.94, BorderSizePixel = 0, Active = false, ZIndex = 3, }, val23), 999)

    local val190 = val3("Frame", {
      Size = (UDim2.new(1, 0, 1, 0)), BackgroundTransparency = 1, ClipsDescendants = true, Active = false, ZIndex = 3, }, val23)

    helper27(val190, 23)
    val25 = {}

    for j = 1, 20 do
      local randomVal = math.random(2, 4)

      local prismGold = j % 3 == 0 and val2.PrismGold
      local prismPink = prismGold

      if not prismGold then

        prismPink = j % 2 == 0 and val2.PrismPink or val2.PrismCyan
      end

      local val191 = val3("Frame", {
        AnchorPoint = (Vector2.new(0.5, 0.5)), Size = (UDim2.new(0, randomVal, 0, randomVal)), Position = (UDim2.new(0.5, 0, 0.5, 0)), BackgroundColor3 = prismPink, BackgroundTransparency = 0.35, BorderSizePixel = 0, Active = false, ZIndex = 3, }, val190)

      helper27(val191, 999)

      table.insert(val25, {
        Obj = val191, Cx = (math.random(14, 86)) / 100, Cy = (math.random(18, 84)) / 100, Rx = (math.random(18, 56)), Ry = (math.random(10, 32)), Speed = (math.random(7, 19)) / 10, Phase = (math.random()) * math.pi * 2, PulseSpeed = (math.random(2, 5)), })
    end

    local val192 = val3("Frame", {
      Size = (UDim2.new(1, -22, 0, 42)), Position = (UDim2.new(0, 11, 0, 11)), BackgroundColor3 = val2.HeaderBg, BackgroundTransparency = 0.18, BorderSizePixel = 0, ZIndex = 6, }, val23)

    helper27(val192, 14)
    helper(val192, val2.Border, 1.2, 0.25)
    helper3(val23, val192)

    val3("TextLabel", {
      Size = (UDim2.new(0, 146, 1, 0)), Position = (UDim2.new(0, 14, 0, 0)), BackgroundTransparency = 1, Text = "MeoMC Hub Noel", TextColor3 = val2.Ink, TextSize = 14, Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7, }, val192)

    val26 = val3("Frame", {
      Size = (UDim2.new(0, 42, 0, 19)), Position = (UDim2.new(0, 162, 0.5, -9.5)), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 7, }, val192)
  end

  do
    helper27(val26, 999)

    val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.PrismPink)), ColorSequenceKeypoint.new(1, val2.PrismCyan), })), }, val26)

    val3("TextLabel", {
      Size = (UDim2.new(1, 0, 1, 0)), BackgroundTransparency = 1, Text = "V2.0", TextColor3 = (Color3.fromRGB(255, 255, 255)), TextSize = 9, Font = Enum.Font.GothamBlack, ZIndex = 8, }, val26)

    val27 = val3("Frame", {
      Size = (UDim2.new(1, -22, 0, 34)), Position = (UDim2.new(0, 11, 0, 59)), BackgroundColor3 = val2.TabBarBg, BackgroundTransparency = 0.22, BorderSizePixel = 0, ZIndex = 6, }, val23)

    helper27(val27, 12)
    helper(val27, val2.Border, 1.2, 0.28)
    val79 = { "Info", "Main", "Local Player", "Visual", "Command", "Misc" }
    val28 = {}
    val29 = {}
    local udim7 = UDim2.new(1, -8, 1, -4)
    local udim8 = UDim2.new(0, 4, 0, 2)
    local udim9 = UDim2.new(0, 0, 0, 0)

    local val193 = val3("ScrollingFrame", {
      Size = udim7, Position = udim8, BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = udim9, ZIndex = 7, }, val27)

    val80 = val3("Frame", {
      Size = (UDim2.new(0, 0, 1, -4)), Position = (UDim2.new(0, 0, 0, 2)), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, ZIndex = 7, }, val193)
  end

  do
    val3("UIListLayout", {
      FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Left, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = (UDim.new(0, 4)), }, val80)

    val30 = val3("Frame", {
      Size = (UDim2.new(0, 44, 0, 2.5)), Position = (UDim2.new(0, 10, 1, -3)), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 9, }, val27)

    helper27(val30, 999)

    val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.PrismCyan)), ColorSequenceKeypoint.new(1, val2.PrismPink), })), }, val30)

    val31 = false

    val32 = {
      Name = false, Distance = false, Health = false, EspGun = false, FullBrightEnabled = false, FullBrightValue = 50, RemoveFog = false, ShowAimHud = false, AimLockEnabled = false, HitboxEnabled = false, ShowFPS = true, ShowPing = true, ShowServerTime = true, AntiAfk = true, AntiDisconnect = true, InfZoom = false, CameraShakerRemover = false, AutoReconnect = true, AutoFarmPlayer = false, AutoKillEngaged = false, AutoFarm = false, AutoJoinGame = false, AutoReplay = true, NoClip = true, SafeMode = false, TargetLootGun = false, InfJump = false, GhostMode = false, WaterWalk = false, TpFollow = false, Spectate = false, VXFFixLag = false, WalkSpeedEnabled = false, WalkSpeedValue = 20, JumpPowerEnabled = false, JumpPowerValue = 50, FOVEnabled = false, FOVValue = 70, }

    val33 = tick()
    floorVal = 60

    function helper6()
      local floorVal3 = math.floor((tick()) - val33)
      fps.Parent.Visible = not not val32.ShowFPS
      ping.Parent.Visible = not not val32.ShowPing
      time.Parent.Visible = not not val32.ShowServerTime
      fps.Text = tostring(floorVal)
      ping.Text = (tostring(floorVal2)) .. " ms"
      time.Text = string.format("%02dm %02ds", math.floor(floorVal3 / 60), floorVal3 % 60)
      local showFPS = val32.ShowFPS
      local showPing = showFPS

      if not showFPS then

        showPing = val32.ShowPing or val32.ShowServerTime
      end

      val10.Visible = not not showPing
      return
    end

    floorVal2 = 0
  end

  do
    val34 = {}
    val35 = {}
    val36 = nil
    val37 = nil
    vector = Vector3.new(4.5, 4.5, 4.5)

    function safeCall()
      local element5

      if val31 then
        return
      else
        element5 = table.clone(val32)
        element5.AimLockEnabled = false

        pcall(function()
          if shared then
            shared.MeoMCHubAutoSave = element5
          end

          return
        end)

        pcall(function()
          if writefile then
            writefile("MeoMC_Hub_AutoSave.json", httpService:JSONEncode(element5))
          end

          return
        end)

        return
      end
    end

    val38 = {}
    local val194 = (type(meoMCHubAutoSave)) ~= "table"
    local val195 = val194

    if val194 then

      val195 = shared and (type(shared.MeoMCHubAutoSave)) == "table"
    end

    if val195 then
      meoMCHubAutoSave = shared.MeoMCHubAutoSave
    end

    if (type(meoMCHubAutoSave)) == "table" then
      for key, value5 in pairs(meoMCHubAutoSave) do
        if val32[key] ~= nil then
          val32[key] = value5
        end
      end

      if meoMCHubAutoSave.BrightnessSliderEnabled ~= nil then
        val32.FullBrightEnabled = not not meoMCHubAutoSave.BrightnessSliderEnabled
      end

      if meoMCHubAutoSave.BrightnessSliderValue ~= nil then
        val32.FullBrightValue = (tonumber(meoMCHubAutoSave.BrightnessSliderValue)) or 50
      end

      if meoMCHubAutoSave.AutoLootGun ~= nil then
        val32.TargetLootGun = not not meoMCHubAutoSave.AutoLootGun
      end
    end
  end

  do
    val32.NoClip = true
    val32.SafeMode = false
    val32.AimLockEnabled = false

    val32.AutoReplay = val32.AutoReplay == nil and true or not not val32.AutoReplay
    val32.WalkSpeedValue = math.clamp((tonumber(val32.WalkSpeedValue)) or 20, 16, 40)
    val32.JumpPowerValue = math.clamp((tonumber(val32.JumpPowerValue)) or 50, 50, 90)
    val32.FOVValue = math.clamp((tonumber(val32.FOVValue)) or 70, 70, 120)

    local udim10 = UDim2.new(1, -22, 1, -110)

    function helper7(val196)
      local val197 = not val196

      if val197 or not (val196:IsA("BasePart")) then
        return false
      else
        if val196.Material == Enum.Material.Water then
          return true
        else

          local lower = val196.Name:lower()
          local water = lower:find("water")
          local val198 = water

          if not water then
            local river = lower:find("river")
            local val199 = river

            if not river then
              local sea = lower:find("sea")
              local lake = sea

              if not sea then
                local ocean = lower:find("ocean")

                lake = ocean or lower:find("lake")
              end

              val199 = lake
            end

            val198 = val199
          end

          return val198
        end
      end
    end

    val81 = val3("Frame", {
      Size = udim10, Position = (UDim2.new(0, 11, 0, 99)), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 5, }, val23)
  end

  do
    val39 = {}

    function helper8(val200, val201, val202)
      local prismPink2 = val202
      prismPink2 = val202 and val2.PrismPink

      helper2(val200, 0.18, { BackgroundColor3 = prismPink2 or Color3.fromRGB(51, 65, 85) })

      local udim11 = val202
      udim11 = val202 and UDim2.new(1, -16, 0.5, -6.5)

      local udim12 = udim11
      udim12 = udim11 or UDim2.new(0, 3, 0.5, -6.5)

      helper2(val201, 0.22, { Position = udim12 }, Enum.EasingStyle.Back)
      return
    end

    function helper30(val203)
      if val39[val203] then
        return val39[val203]
      else
        local val204 = val3("Frame", {
          Name = "TwoColGrid", Size = (UDim2.new(1, -2, 0, 0)), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 10, ZIndex = 6, }, val203)

        val3("UIPadding", {
          PaddingLeft = (UDim.new(0, 2)), PaddingRight = (UDim.new(0, 4)), PaddingTop = (UDim.new(0, 2)), PaddingBottom = (UDim.new(0, 2)), }, val204)

        val3("UIGridLayout", {
          CellSize = (UDim2.new(0.482, 0, 0, 44)), CellPadding = (UDim2.new(0.024, 0, 0, 7)), HorizontalAlignment = Enum.HorizontalAlignment.Left, SortOrder = Enum.SortOrder.LayoutOrder, }, val204)

        val39[val203] = val204
        return val204
      end
    end

    function helper9(val205, val206, val207)
      local val208 = not val40

      if val208 or not val40.Parent then
        val40 = val3("Part", {
          Name = "MeoMC_Main_SafeFloor", Anchored = true, CanCollide = true, Transparency = 1, Size = (Vector3.new(140, 2, 140)), Material = Enum.Material.SmoothPlastic, }, workspace)
      end

      val40.Position = Vector3.new(val205, val206, val207)
      return
    end

    local
  end

  local function helper46(val216, val209, val210, val211, val212, val213, val214, val215, val217)
    local val218 = val217

    val218 = val218 or ""

    local val219 = not not (val210 and val32[val210])

    local numVal = (tonumber(val211 and val32[val211])) or val214
    local val220 = math.clamp(numVal, val212, val213)

    local val221 = val3("Frame", {
      Size = (UDim2.new(1, -2, 0, 56)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 6, }, val216)

    helper27(val221, 12)

    local prismPink3 = val219 and val2.PrismPink or val2.Border
    local val222 = helper(val221, prismPink3, 1.2, val219 and 0.12 or 0.22)

    val3("TextLabel", {
      Size = (UDim2.new(1, -110, 0, 18)), Position = (UDim2.new(0, 12, 0, 6)), BackgroundTransparency = 1, Text = val209, TextColor3 = val2.Ink, TextSize = 11, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7, }, val221)

    local val223 = val3("TextLabel", {
      Size = (UDim2.new(0, 44, 0, 18)), Position = (UDim2.new(1, -98, 0, 6)), BackgroundColor3 = val2.WellBg, Text = (tostring(val220)) .. val218, TextColor3 = val2.PrismCyan, TextSize = 9.5, Font = Enum.Font.GothamBlack, ZIndex = 7, }, val221)

    helper27(val223, 6)
    local udim13 = UDim2.new(0, 40, 0, 20)
    local udim14 = UDim2.new(1, -48, 0, 5)

    local prismPink4 = val219 and val2.PrismPink

    local val224 = val3("TextButton", {
      Size = udim13, Position = udim14, BackgroundColor3 = prismPink4 or Color3.fromRGB(51, 65, 85), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 7, }, val221)

    helper27(val224, 999)
    helper28(val224, Color3.fromRGB(255, 255, 255))
    local udim15 = UDim2.new(0, 14, 0, 14)
    local val225 = val219

    local udim16 = val225
    udim16 = val225 and UDim2.new(1, -17, 0.5, -7)

    local val226 = val3("Frame", {
      Size = udim15, Position = udim16 or UDim2.new(0, 3, 0.5, -7), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 8, }, val224)

    helper27(val226, 999)

    local val227 = val3("TextButton", {
      Size = (UDim2.new(1, -24, 0, 8)), Position = (UDim2.new(0, 12, 0, 36)), BackgroundColor3 = val2.WellBg, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 7, }, val221)

    helper27(val227, 999)
    local val228 = (val220 - val212) / (math.max(0.000001, val213 - val212))

    local val229 = val3("Frame", {
      Size = (UDim2.new(val228, 0, 1, 0)), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 8, }, val227)

    helper27(val229, 999)

    val3("UIGradient", {
      Color = (ColorSequence.new({
        (ColorSequenceKeypoint.new(0, val2.PrismCyan)), (ColorSequenceKeypoint.new(0.5, val2.PrismPink)), ColorSequenceKeypoint.new(1, val2.PrismGold), })), }, val229)

    local val230 = val3("Frame", {
      AnchorPoint = (Vector2.new(0.5, 0.5)), Size = (UDim2.new(0, 14, 0, 14)), Position = (UDim2.new(val228, 0, 0.5, 0)), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 9, }, val227)

    helper27(val230, 999)
    helper(val230, val2.PrismPink, 1.6, 0)

    local function helper47(val231, val232)

      local numVal2 = (tonumber(val231)) or val214
      local val233 = math.clamp(numVal2, val212, val213)
      val220 = val233

      if val211 then
        val32[val211] = val233
      end

      local val234 = (val233 - val212) / (math.max(0.000001, val213 - val212))
      val223.Text = (tostring(val233)) .. val218
      val229.Size = UDim2.new(val234, 0, 1, 0)
      val230.Position = UDim2.new(val234, 0, 0.5, 0)
      safeCall()
      local val235 = val232

      if val232 then

        val235 = val219 and val215
      end

      if val235 then
        pcall(val215, val233, true)
      end

      return
    end

    local function helper48(val236, val237)
      val219 = not not val236

      if val210 then
        val32[val210] = val219
      end

      helper8(val224, val226, val219)

      helper2(val222, 0.18, {
        Color = val219 and val2.PrismPink or val2.Border, Transparency = val219 and 0.12 or 0.22, })

      safeCall()

      if val237 then

        waitLoop(val209 .. (val219 and " ON" or " OFF"), val219)
      end

      if val215 then

        pcall(val215, val219 and val220 or val214, val219)
      end

      return
    end

    local val238 = false

    local function helper49(val239)
      local val240 = math.max(1, val227.AbsoluteSize.X)
      local val241 = math.clamp((val239.Position.X - val227.AbsolutePosition.X) / val240, 0, 1)
      helper47(math.floor(val212 + (val213 - val212) * val241 + 0.5), true)
      return
    end

    val227.InputBegan:Connect(function(input5)
      local val242 = input5.UserInputType == Enum.UserInputType.MouseButton1

      if val242 or input5.UserInputType == Enum.UserInputType.Touch then
        val238 = true
        helper49(input5)
      end

      return
    end)

    userInputService.InputChanged:Connect(function(input6)
      local val243 = val238
      local val244 = val243

      if val243 then

        val244 = input6.UserInputType == Enum.UserInputType.MouseMovement
          or input6.UserInputType == Enum.UserInputType.Touch
      end

      if val244 then
        helper49(input6)
      end

      return
    end)

    userInputService.InputEnded:Connect(function(input7)
      local val245 = input7.UserInputType == Enum.UserInputType.MouseButton1

      if val245 or input7.UserInputType == Enum.UserInputType.Touch then
        val238 = false
      end

      return
    end)

    val224.MouseButton1Click:Connect(function()
      helper48(not val219, true)
      return
    end)

    if val210 then
      val34[val210] = function(p68, p69)
        helper48(p68, not p69)
        return
      end
    end

    if val211 then
      val35[val211] = function(p70)
        helper47(p70, false)

        if val219 and val215 then
          pcall(val215, val220, true)
        end

        return
      end
    end

    return
  end

  local

  local function helper50(val249, val246, val247, val248, val250)
    local val251 = helper30(val249)
    local val252 = not not val32[val248]

    local val253 = val3("Frame", {
      Size = (UDim2.new(1, 0, 1, 0)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, ZIndex = 6, }, val251)

    helper27(val253, 11)

    local prismPink5 = val252 and val2.PrismPink or val2.Border
    local val254 = helper(val253, prismPink5, 1.2, val252 and 0.12 or 0.22)

    val3("TextLabel", {
      Size = (UDim2.new(1, -52, 0, 15)), Position = (UDim2.new(0, 9, 0, val247 and 5 or 14.5)), BackgroundTransparency = 1, Text = val246, TextColor3 = val2.Ink, TextSize = 10, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7, }, val253)

    if val247 then
      val3("TextLabel", {
        Size = (UDim2.new(1, -52, 0, 12)), Position = (UDim2.new(0, 9, 0, 22)), BackgroundTransparency = 1, Text = val247, TextColor3 = val2.Muted, TextSize = 7.5, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7, }, val253)
    end

    local udim17 = UDim2.new(0, 38, 0, 19)
    local udim18 = UDim2.new(1, -45, 0.5, -9.5)
    local prismPink6 = val252 and val2.PrismPink

    local val255 = val3("TextButton", {
      Size = udim17, Position = udim18, BackgroundColor3 = prismPink6 or Color3.fromRGB(51, 65, 85), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 7, }, val253)

    helper27(val255, 999)
    helper28(val255, Color3.fromRGB(255, 255, 255))
    local udim19 = UDim2.new(0, 13, 0, 13)

    local udim20 = val252
    udim20 = val252 and UDim2.new(1, -16, 0.5, -6.5)

    local val256 = val3("Frame", {
      Size = udim19, Position = udim20 or UDim2.new(0, 3, 0.5, -6.5), BackgroundColor3 = (Color3.fromRGB(255, 255, 255)), BorderSizePixel = 0, ZIndex = 8, }, val255)

    helper27(val256, 999)

    local function helper51(val257, val258)
      local val259 = not not val257
      val32[val248] = val259
      helper8(val255, val256, val259)

      helper2(val254, 0.18, {
        Color = val259 and val2.PrismPink or val2.Border, Transparency = val259 and 0.12 or 0.22, })

      safeCall()

      if not val258 then

        waitLoop(val246 .. ": " .. (val259 and "ON" or "OFF"), val259)
      end

      if val250 then
        pcall(val250, val259)
      end

      return
    end

    val255.MouseButton1Click:Connect(function()
      helper51(not val32[val248], false)
      return
    end)

    val34[val248] = helper51
    return
  end

  do
    val40 = nil
    val41 = nil

    function helper10(val260)

      if not val260 then
        return 0
      else
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude

        local val261 = {}

        if localPlayer.Character then
          table.insert(val261, localPlayer.Character)
        end

        if val40 then
          table.insert(val261, val40)
        end

        raycastParams.FilterDescendantsInstances = val261

        local raycast = workspace:Raycast(Vector3.new(
          val260.Position.X, val260.Position.Y + 10, val260.Position.Z
        ), Vector3.new(0, -1500, 0), raycastParams)

        return raycast and raycast.Position.Y or 0
      end
    end

    function helper11()

      if val40 and val40.Parent then

        val40:Destroy()
      end

      val40 = nil
      val41 = nil
      val42 = nil
      return
    end

    function iterate(val262)
      local character = localPlayer.Character

      if not character then
        return
      else
        for index5, value6 in ipairs(character:GetDescendants()) do
          if (value6:IsA("BasePart")) then
            if val262 then
              if value6.CanCollide then
                value6.CanCollide = false
              end
            else
              local val263 = value6.Name ~= "HumanoidRootPart"
              local val264 = val263

              if val263 then
                local val265 = value6.Name == "Head"
                local val266 = val265

                if not val265 then
                  local val267 = value6.Name == "Torso"
                  local val268 = val267

                  if not val267 then

                    val268 = value6.Name == "UpperTorso" or value6.Name == "LowerTorso"
                  end

                  val266 = val268
                end

                val264 = val266
              end

              if val264 then
                if not value6.CanCollide then
                  value6.CanCollide = true
                end
              end
            end
          end
        end

        return
      end
    end

    val42 = nil

    function helper12(val269, val270)
      local val271 = not val269

      if val271 or not val269.Parent then
        return
      else
        local element6 = val43[val269]

        if val270 then
          if val269.CanCollide ~= true then
            val269.CanCollide = true
          end

          if val269.Transparency ~= 0.6 then
            val269.Transparency = 0.6
          end
        else
          if element6 then
            if val269.CanCollide ~= element6.CanCollide then
              val269.CanCollide = element6.CanCollide
            end

            if val269.Transparency ~= element6.Transparency then
              val269.Transparency = element6.Transparency
            end
          end
        end

        return
      end
    end

    cframe = nil
  end

  do
    function helper31(val272)
      local character2 = localPlayer.Character

      local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")

      local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

      if val272 then
        if humanoidRootPart then

          cframe = cframe or humanoidRootPart.CFrame
          val42 = (helper10(humanoidRootPart)) + 150
          val41 = val42 - 3.1
          helper9(humanoidRootPart.Position.X, val41, humanoidRootPart.Position.Z)

          humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
          humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

          humanoidRootPart.CFrame = (CFrame.new(
            humanoidRootPart.Position.X, val42, humanoidRootPart.Position.Z
          )) * humanoidRootPart.CFrame.Rotation
        end

        if humanoid then
          humanoid.PlatformStand = false
        end
      else
        helper11()

        if humanoidRootPart and cframe then
          pcall(function()

            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
            humanoidRootPart.CFrame = cframe

            return
          end)
        end

        cframe = nil
      end

      return
    end

    val43 = {}
    val44 = {}
    val45 = false

    function safeCall7(val273)

      if (helper7(val273)) and not val43[val273] then
        val43[val273] = { CanCollide = val273.CanCollide, Transparency = val273.Transparency }
        table.insert(val44, val273)

        if val32.WaterWalk then
          pcall(helper12, val273, true)
        end
      end

      return
    end

    local
  end

  do

    val46 = {}
    val47 = 0

    overlapParams = OverlapParams.new()
    overlapParams.FilterType = Enum.RaycastFilterType.Exclude
    overlapParams.MaxParts = 100

    function helper13(val274)
      local waterWalk = val32.WaterWalk
      local val275 = waterWalk

      if waterWalk then

        val275 = val43[val274] or helper7(val274)
      end

      return val275
    end

    function iterate2()

      for key2, value7 in pairs(val46) do
        local parent2 = key2
        local element7 = value7

        if parent2 and parent2.Parent then
          pcall(function()

            local waterWalk2 = val32.WaterWalk and val43[parent2]

            if waterWalk2 then
              helper12(parent2, true)
            else
              parent2.Transparency = element7.Transparency
              parent2.CanCollide = element7.CanCollide
            end

            return
          end)
        end

        val46[parent2] = nil
      end

      return
    end
  end

  do
    function helper32(val276)
      local val277 = os.clock()

      if val277 - val47 < 0.15 then
        return
      else
        val47 = val277

        overlapParams.FilterDescendantsInstances = localPlayer.Character
            and { localPlayer.Character }
          or {}

        local getPartBoundsInRadius = workspace:GetPartBoundsInRadius(
          val276.Position, 12, overlapParams
        )

        local val278 = {}

        for k = 1, #getPartBoundsInRadius do
          local element8 = getPartBoundsInRadius[k]
          local basePart = element8:IsA("BasePart")
          local val279 = basePart

          if basePart then

            val279 = element8.Anchored and not (helper13(element8))
          end

          if val279 then
            val278[element8] = true

            if not val46[element8] then
              val46[element8] = { Transparency = element8.Transparency, CanCollide = element8.CanCollide }
            end

            if element8.Transparency ~= 0.85 or element8.CanCollide ~= false then
              pcall(function()
                element8.Transparency = 0.85
                element8.CanCollide = false
                return
              end)
            end
          end
        end

        for key3 in pairs(val46) do
          local parent3 = key3
          local val280 = not val278[parent3]

          if val280 or helper13(parent3) then

            if parent3 and parent3.Parent then
              local element9 = val46[parent3]

              pcall(function()

                local waterWalk3 = val32.WaterWalk and val43[parent3]

                if waterWalk3 then
                  helper12(parent3, true)
                else
                  parent3.Transparency = element9.Transparency
                  parent3.CanCollide = element9.CanCollide
                end

                return
              end)
            end

            val46[parent3] = nil
          end
        end

        return
      end
    end

    val82 = {
      "AK47", "AML80", "Amerigun", "Aug", "AWP", "Barret", "Blaster", "DMR", "G3", "G36", "Garand", "Henry", "M4", "M14", "M16", "M110", "Musket", "Sniper", "MP5", "P90", "Sterling", "Tommy", "Uzi", "CZ75", "Flintlock", "Gumblade", "Hyperlaser", "Luger", "M1911", "Magnum", "Mouser", "Quadshooter", "Raygun", "Revolver", "Socom", "Benelli", "Blunderbuss", "Doublebarrel", "Striker", "Trenchgun", "BBgun", "Desertstorm", "Flamethrower", "Minigun", "Railgun", "Rainbowgun", "RPG", "Steamgun", "AT40", }

    function helper33(val281)

      return tostring(val281 or ""):lower():gsub("[%s%-_]+", "")
    end

    val48 = {}

    for index6, value8 in ipairs(val82) do
      local val282 = helper33(value8)

      if val282 ~= "" then
        val48[val282] = value8
      end
    end

    function helper34(val283)
      local val284 = not val283

      if val284 or (tostring(val283)) == "" then
        return nil
      else
        local val285 = helper33(val283)

        if val48[val285] then
          return val48[val285]
        else

          for match in tostring(val283):lower():gmatch("[a-z0-9%-]+") do
            local val286 = helper33(match)

            if val48[val286] then
              return val48[val286]
            end
          end

          return nil
        end
      end
    end

    function helper14(val287, val288)
      local val289 = not not val287
      val32.AutoKillEngaged = val289

      val18.Text = val289 and "ON" or "OFF"
      local prismCyan3 = val289 and val2.PrismCyan

      val18.TextColor3 = prismCyan3 or Color3.fromRGB(248, 113, 113)

      val20.Text = val289 and "KILL: ON" or "KILL: OFF"
      local prismCyan4 = val289 and val2.PrismCyan

      val20.BackgroundColor3 = prismCyan4 or Color3.fromRGB(235, 50, 50)

      if not val288 then

        waitLoop("Auto Kill Player: " .. (val289 and "ON" or "OFF"), val289)
      end

      return
    end

    function iterate11()
      local val290 = {}

      for index7, value9 in ipairs({
        (localPlayer:FindFirstChild("Backpack")), localPlayer.Character, localPlayer:FindFirstChild("StarterGear"), }) do
        if value9 then
          for index8, value10 in ipairs(value9:GetChildren()) do
            if (value10:IsA("Tool")) then
              local val291 = helper34(value10.Name)

              if val291 then
                val290[helper33(val291)] = true
              end
            end
          end
        end
      end

      return val290
    end

    function helper15(val292)
      local val293 = not val292

      if val293 or not val292.Parent then
        return nil
      else
        if (val292:IsA("BasePart")) then
          return val292
        else
          if (val292:IsA("Tool")) then
            local handle = val292:FindFirstChild("Handle")

            local findFirstChildWhichIsA = handle
              or val292:FindFirstChildWhichIsA("BasePart", true)

            return findFirstChildWhichIsA and findFirstChildWhichIsA:IsA("BasePart")
                and findFirstChildWhichIsA
              or nil
          else
            if (val292:IsA("Model")) then
              local findFirstChildWhichIsA2 = val292:FindFirstChildWhichIsA("Tool", true)

              if findFirstChildWhichIsA2 then
                local handle2 = findFirstChildWhichIsA2:FindFirstChild("Handle")

                local findFirstChildWhichIsA3 = handle2 or findFirstChildWhichIsA2:FindFirstChildWhichIsA(
                  "BasePart", true
                )

                if findFirstChildWhichIsA3 and findFirstChildWhichIsA3:IsA("BasePart") then
                  return findFirstChildWhichIsA3
                else
                  ::L14926666::
                  primaryPart = val292.PrimaryPart
                  basePart2 = primaryPart

                  if primaryPart then

                    basePart2 = val292.PrimaryPart:IsA("BasePart")
                  end

                  if basePart2 then
                    return val292.PrimaryPart
                  else
                    local findFirstChild2 = val292:FindFirstChild("Handle", true)

                    local basePart3 = findFirstChild2 and findFirstChild2:IsA("BasePart")
                      and findFirstChild2

                    return basePart3 or val292:FindFirstChildWhichIsA("BasePart", true)
                  end
                end
              else
                goto L14926666
              end
            else
              return nil
            end
          end
        end
      end
    end
  end

  do
    function helper23(val294)
      local val295 = (typeof(val294)) == "Vector3"
      local val296 = val295

      if val295 then
        local val297 = val294.X == val294.X
        local val298 = val297

        if val297 then
          local val299 = val294.Y == val294.Y
          local val300 = val299

          if val299 then
            local val301 = val294.Z == val294.Z
            local val302 = val301

            if val301 then
              local val303 = (math.abs(val294.X)) <= 35000
              local val304 = val303

              if val303 then
                local val305 = (math.abs(val294.Y)) <= 20000

                val304 = val305 and (math.abs(val294.Z)) <= 35000
              end

              val302 = val304
            end

            val300 = val302
          end

          val298 = val300
        end

        val296 = val298
      end

      return val296
    end

    function iterate3(val306, val307)

      for index9, value11 in ipairs(val306:GetDescendants()) do

        if (value11:IsA("ProximityPrompt")) and (typeof(fireproximityprompt)) == "function" then
          pcall(fireproximityprompt, value11)
        else

          if (value11:IsA("ClickDetector")) and (typeof(fireclickdetector)) == "function" then
            pcall(fireclickdetector, value11)
          end
        end
      end

      local character3 = localPlayer.Character
      local humanoidRootPart2 = character3

      if character3 then

        humanoidRootPart2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
      end

      local val308 = humanoidRootPart2
      local val309 = val308

      if val308 then
        local parent = val307

        if val307 then

          parent = val307.Parent and (typeof(firetouchinterest)) == "function"
        end

        val309 = parent
      end

      if val309 then
        pcall(function()
          firetouchinterest(val308, val307, 0)
          task.wait(0.05)
          firetouchinterest(val308, val307, 1)
          return
        end)
      end

      return
    end

    function iterate4()
      local val310 = 0.35
local val311

      for index10, value12 in ipairs(players:GetPlayers()) do

        if value12 ~= localPlayer and value12.Character then

          local humanoid2 = value12.Character:FindFirstChildOfClass("Humanoid")

          local humanoidRootPart3 = value12.Character:FindFirstChild("HumanoidRootPart")
          local val312 = humanoid2

          if humanoid2 then
            local val313 = humanoidRootPart3

            if humanoidRootPart3 then

              val313 = humanoid2.Health > 0 and humanoid2.MaxHealth > 0
            end

            val312 = val313
          end

          if val312 then
            local val314 = humanoid2.Health / humanoid2.MaxHealth

            if val314 < val310 then
              val310 = val314
              val311 = value12
            end
          end
        end
      end

      return val311, val310
    end

    function iterate12(val315, val316)
      local val317 = not val315

      local val318

      if val317 or not val315.Parent then
        return true
      else
        for index11, value13 in ipairs(players:GetPlayers()) do
          local character4 = value13.Character
          local isDescendantOf = character4

          if character4 then
            local val319 = val315 == value13.Character

            isDescendantOf = val319 or val315:IsDescendantOf(value13.Character)
          end

          if isDescendantOf then
            return true
          else
            for index12, value14 in ipairs({ "Backpack", "StarterGear" }) do
              local findFirstChild3 = value13:FindFirstChild(value14)
              local isDescendantOf2 = findFirstChild3

              if findFirstChild3 then
                local val320 = val315 == findFirstChild3

                isDescendantOf2 = val320 or val315:IsDescendantOf(findFirstChild3)
              end

              if isDescendantOf2 then
                return true
              end
            end
          end
        end

        local parent2 = val315.Parent

        while true do

          if parent2 and parent2 ~= workspace then
            local model = parent2:IsA("Model")

            if model and parent2:FindFirstChildOfClass("Humanoid") then
              return true
            else
              parent2 = parent2.Parent
            end
          else
            break
          end
        end

        local basePart4 = val316

        if not val316 then

          basePart4 = (val315:IsA("BasePart")) and val315 or nil
        end

        local val321 = basePart4

        if basePart4 then

          val321 = basePart4.Parent and helper23(basePart4.Position)
        end

        if val321 then
          val318 = players

          for index13, value15 in ipairs(players:GetPlayers()) do
            local character5 = value15.Character
            local humanoidRootPart4 = character5

            if character5 then

              humanoidRootPart4 = value15.Character:FindFirstChild("HumanoidRootPart")
            end

            local character6 = value15.Character
            local humanoid3 = character6

            if character6 then

              humanoid3 = value15.Character:FindFirstChildOfClass("Humanoid")
            end

            local val322 = humanoidRootPart4

            if humanoidRootPart4 then
              local val323 = humanoid3

              if humanoid3 then

                val323 = humanoid3.Health > 0
                  and (humanoidRootPart4.Position - basePart4.Position).Magnitude <= 5.5
              end

              val322 = val323
            end

            if val322 then
              return true
            end
          end

          ::L3048647::
          return false
        else
          goto L3048647
        end
      end
    end

    val49 = {}
    val50 = false
    local

  end

  do
    helper35 = nil
    safeCall8 = nil

    function helper36(val324)
      local val325 = not val324
      local val326 = val325

      if not val325 then

        val326 = not val324.Parent or val49[val324]
      end

      if val326 then
        return
      else
        local tool = val324:IsA("Tool")

        if not (tool or val324:IsA("Model")) or iterate12(val324, nil) then
          return
        else
          local val327 = helper34(val324.Name)
          local val328 = not val327

          if val328 and val324:IsA("Model") then
            local findFirstChildWhichIsA4 = val324:FindFirstChildWhichIsA("Tool", true)

            if findFirstChildWhichIsA4 then
              val327 = helper34(findFirstChildWhichIsA4.Name)
            end
          end

          if val327 then
            local element10 = helper15(val324)
            local val329 = element10

            if element10 then

              val329 = (helper23(element10.Position)) and not (iterate12(val324, element10))
            end

            if val329 then
              val49[val324] = { obj = val324, part = element10, gunName = val327 }

              if val32.EspGun and helper35 then
                helper35(val324, val327, element10)
              end
            end
          end

          return
        end
      end
    end

    function waitLoop2()

      if val50 then
        return
      else
        val50 = true

        task.spawn(function()

          local getDescendants = workspace:GetDescendants()

          for m = 1, #getDescendants do
            helper36(getDescendants[m])

            if m % 1500 == 0 then
              task.wait()
            end
          end

          return
        end)

        workspace.DescendantAdded:Connect(function(descendant)
          task.defer(function()
            helper36(descendant)
            return
          end)

          return
        end)

        workspace.DescendantRemoving:Connect(function(descendant2)
          val49[descendant2] = nil

          if safeCall8 then
            safeCall8(descendant2)
          end

          return
        end)

        return
      end
    end

    function helper16()
      local character7 = localPlayer.Character
      local humanoidRootPart5 = character7

      if character7 then

        humanoidRootPart5 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
      end

      local val330 = humanoidRootPart5
      local character8 = localPlayer.Character
      local humanoid4 = character8

      if character8 then

        humanoid4 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
      end

      local val331 = not val330
      local element11 = humanoid4
      local val332 = val331

      if not val331 then

        val332 = not element11 or element11.Health <= 0
      end

      if val332 then
        return nil
      else
        local val333 = iterate11()
        local position4 = val330.Position
        local huge2 = math.huge

        for key4, value16 in pairs(val49) do

          if not key4 or not key4.Parent then
            val49[key4] = nil
          else
            val335, element12 = val51(value16, val333)

            if val335 and element12 then
              local magnitude2 = (element12.Position - position4).Magnitude

              if magnitude2 < huge2 then
                huge2 = magnitude2

                val334 = {
                  obj = key4, part = element12, gunName = value16.gunName, dist = (math.floor(magnitude2)), }
              end
            end
          end
        end

        return val334
      end
    end

    function helper17(val336)
      local val337 = not val336

      if val337 or not val336.Character then
        return
      else

        local humanoidRootPart6 = val336.Character:FindFirstChild("HumanoidRootPart")

        local humanoid5 = val336.Character:FindFirstChildOfClass("Humanoid")
        local character9 = localPlayer.Character
        local humanoidRootPart7 = character9

        if character9 then

          humanoidRootPart7 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        end

        local character10 = localPlayer.Character
        local humanoid6 = character10

        if character10 then

          humanoid6 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        end

        local val338 = humanoidRootPart7
        local val339 = humanoidRootPart6

        if humanoidRootPart6 then
          local val340 = humanoid5

          if humanoid5 then
            local val341 = humanoid5.Health > 0
            local val342 = val341

            if val341 then
              local val343 = val338

              if val338 then

                val343 = humanoid6 and humanoid6.Health > 0
              end

              val342 = val343
            end

            val340 = val342
          end

          val339 = val340
        end

        if not val339 then
          return
        else

          local vector8 = Vector3.new(
            humanoidRootPart6.CFrame.LookVector.X, 0, humanoidRootPart6.CFrame.LookVector.Z
          )

          local val344 = vector8.Magnitude < 0.001

          local vector9 = val344 and Vector3.new(0, 0, -1) or vector8.Unit
          local val345 = humanoidRootPart6.Position - vector9 * 3.2 + (Vector3.new(0, 0.25, 0))

          val338.AssemblyLinearVelocity = Vector3.zero
          val338.AssemblyAngularVelocity = Vector3.zero
          val338.CFrame = CFrame.lookAt(val345, val345 + vector9)

          return
        end
      end
    end

    val51 = function(p98, p99)
      local val346 = not p98
      local val347 = val346

      if not val346 then

        val347 = not p98.obj or not p98.obj.Parent
      end

      if val347 then
        return false
      else

        if p99 and p99[helper33(p98.gunName)] then
          return false
        else
          local parent4 = helper15(p98.obj)
          local val348 = not parent4
          local val349 = val348

          if not val348 then
            local val350 = not parent4.Parent
            local val351 = val350

            if not val350 then

              val351 = not (helper23(parent4.Position)) or iterate12(p98.obj, parent4)
            end

            val349 = val351
          end

          if val349 then
            return false
          else
            return true, parent4
          end
        end
      end
    end

    function helper18()

      if val52 then
        return
      else
        local element13 = helper16()

        val12.Text = element13 and string.format("%s (%dm)", element13.gunName, element13.dist) or "Gun: None"
        return
      end
    end

    function iterate5()

      for key5, value17 in pairs(val49) do
        local val352 = key5

        if key5 then
          local parent4 = key5.Parent
          local val353 = parent4

          if parent4 then
            local part2 = value17.part
            local parent5 = part2

            if part2 then

              parent5 = value17.part.Parent and not (iterate12(key5, value17.part))
            end

            val353 = parent5
          end

          val352 = val353
        end

        if val352 then
          helper35(key5, value17.gunName, value17.part)
        end
      end

      return
    end
  end

  do
    val52 = false

    val13.MouseButton1Click:Connect(function()

      if val52 then
        return
      else
        waitLoop2()
        val354 = helper16()

        if not val354 then
          val12.Text = "Gun: None"
          waitLoop("No dropped gun found", false)
          return
        else
          val356, val357 = val51(val354, iterate11())

          if not val356 or not val357 then
            helper18()
            waitLoop("No dropped gun found", false)
            return
          else
            local character11 = localPlayer.Character

            local humanoidRootPart8 = character11
            humanoidRootPart8 = character11 and character11:FindFirstChild("HumanoidRootPart")

            local humanoid7 = character11
            humanoid7 = character11 and character11:FindFirstChildOfClass("Humanoid")

            local val358 = humanoidRootPart8
            val355 = humanoid7
            local val359 = not val358
            local val360 = val359

            if not val359 then

              val360 = not val355 or val355.Health <= 0
            end

            if val360 then
              return
            else
              val52 = true
              val13.Text = "TP..."
              cframe3 = val358.CFrame
              task.wait(0.14)
              iterate3(val354.obj, val357)
              task.wait(0.12)

              pcall(function()
                local backpack = localPlayer:FindFirstChild("Backpack")
                local val361 = backpack

                if backpack then
                  local obj = val354.obj
                  local tool2 = obj

                  if obj then

                    tool2 = (val354.obj:IsA("Tool")) and val354.obj.Parent == backpack
                  end

                  val361 = tool2
                end

                if val361 then
                  val355:EquipTool(val354.obj)
                end

                return
              end)

              task.wait(0.06)

              pcall(function()
                local character12 = localPlayer.Character
                local humanoidRootPart9 = character12

                if character12 then

                  humanoidRootPart9 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
                end

                local element14 = humanoidRootPart9

                if element14 and helper23(cframe3.Position) then

                  element14.AssemblyLinearVelocity = Vector3.zero
                  element14.AssemblyAngularVelocity = Vector3.zero
                  element14.CFrame = cframe3
                end

                return
              end)

              val13.Text = "TP Gun"
              val52 = false
              helper18()
              waitLoop("Looted: " .. (tostring(val354.gunName)), true)
              return
            end
          end
        end
      end
    end)

    function helper37(p100, p101)
      return
    end

    local

    val53 = {}

    function iterate6()

      for key6, value18 in pairs(val53) do
        local visible2 = value18

        if value18 then

          visible2 = value18.tag and value18.tag.Visible
        end

        if visible2 then
          value18.tag.Visible = false
        end
      end

      return
    end

    function safeCall8(val362)
      local element15 = val53[val362]

      if element15 then
        pcall(function()

          if element15.tag and element15.tag.Parent then

            element15.tag:Destroy()
          end

          return
        end)

        val53[val362] = nil
      end

      return
    end
  end

  do
    function helper35(val363, val364, val365)
      local val366 = not val363
      local val367 = val366

      if not val366 then
        local val368 = not val365
        local val369 = val368

        if not val368 then

          val369 = not val365.Parent or val53[val363]
        end

        val367 = val369
      end

      if val367 then
        return
      else
        local val370 = val3("TextLabel", {
          Name = "MeoMC_GunEsp2D", AnchorPoint = (Vector2.new(0.5, 0.5)), Size = (UDim2.new(0, 102, 0, 16)), BackgroundColor3 = (Color3.fromRGB(10, 15, 25)), BackgroundTransparency = 0.3, Text = val364, TextColor3 = (Color3.fromRGB(56, 189, 248)), TextStrokeColor3 = (Color3.fromRGB(0, 0, 0)), TextStrokeTransparency = 0.25, TextSize = 9, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, Active = false, Visible = false, ZIndex = 15, }, val7)

        helper27(val370, 4)
        helper(val370, Color3.fromRGB(56, 189, 248), 0.7, 0.45)
        val53[val363] = { tag = val370, part = val365, gunName = val364 }
        return
      end
    end

    color = Color3.fromRGB(239, 68, 68)
    val54 = {}

    function helper24(val371)
      if val54[val371] then
        return val54[val371]
      else
        local val372 = val3("TextLabel", {
          Name = "EspName_" .. val371.Name, AnchorPoint = (Vector2.new(0.5, 1)), Size = (UDim2.new(0, 74, 0, 14)), BackgroundColor3 = (Color3.fromRGB(10, 10, 12)), BackgroundTransparency = 0.35, Text = val371.Name, TextColor3 = (Color3.fromRGB(238, 242, 250)), TextStrokeColor3 = (Color3.fromRGB(0, 0, 0)), TextStrokeTransparency = 0.35, TextSize = 9, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, Active = false, Visible = false, ZIndex = 7, }, val7)

        helper27(val372, 5)

        local val373 = val3("Frame", {
          Name = "EspHpBg_" .. val371.Name, AnchorPoint = (Vector2.new(0.5, 1)), Size = (UDim2.new(0, 64, 0, 6)), BackgroundColor3 = (Color3.fromRGB(20, 10, 12)), BackgroundTransparency = 0.2, BorderSizePixel = 0, Active = false, Visible = false, ZIndex = 6, }, val7)

        val3("UICorner", { CornerRadius = (UDim.new(1, 0)) }, val373)
        helper(val373, Color3.fromRGB(255, 90, 90), 0.7, 0.45)

        local val374 = val3("Frame", {
          Name = "EspHpFill_" .. val371.Name, Size = (UDim2.new(1, 0, 1, 0)), BackgroundColor3 = color, BorderSizePixel = 0, Active = false, ZIndex = 8, }, val373)

        val3("UICorner", { CornerRadius = (UDim.new(1, 0)) }, val374)

        local val375 = val3("TextLabel", {
          Name = "EspDist_" .. val371.Name, AnchorPoint = (Vector2.new(0.5, 1)), Size = (UDim2.new(0, 46, 0, 12)), BackgroundColor3 = (Color3.fromRGB(10, 10, 12)), BackgroundTransparency = 0.35, Text = "0m", TextColor3 = (Color3.fromRGB(255, 220, 105)), TextStrokeColor3 = (Color3.fromRGB(0, 0, 0)), TextStrokeTransparency = 0.35, TextSize = 8, Font = Enum.Font.GothamBold, Active = false, Visible = false, ZIndex = 7, }, val7)

        helper27(val375, 4)

        local val376 = {
          Name = val372, HpBg = val373, HpFill = val374, Dist = val375, LastHpRatio = -1, LastDist = -1, }

        val54[val371] = val376
        return val376
      end
    end

    function helper19(val377)
      local parent6 = val377

      while true do
        local val378 = parent6

        if parent6 then

          val378 = parent6 ~= playerGui and parent6 ~= coreGui
        end

        if val378 then

          if (parent6:IsA("GuiObject")) and not parent6.Visible then
            return false
          else

            if (parent6:IsA("ScreenGui")) and not parent6.Enabled then
              return false
            else
              parent6 = parent6.Parent
            end
          end
        else
          break
        end
      end

      return true
    end

    function iterate7(val379)
      if not val379 then
        return
      else
        for index14, value19 in ipairs({ "Name", "HpBg", "Dist" }) do
          if val379[value19].Visible then
            val379[value19].Visible = false
          end
        end

        return
      end
    end

    function helper20(val380)

      if not val380 then
        return false
      else
        local val381 = val380 == val23
        local isDescendantOf3 = val381

        if not val381 then

          isDescendantOf3 = (val380:IsDescendantOf(val23)) or val380 == val21
        end

        if isDescendantOf3 then
          return true
        else
          for index15, value20 in ipairs(val5) do
            local screenGui = value20:FindFirstAncestorWhichIsA("ScreenGui")
            local isDescendantOf4 = screenGui

            if screenGui then
              local val382 = val380 == screenGui

              isDescendantOf4 = val382 or val380:IsDescendantOf(screenGui)
            end

            if isDescendantOf4 then
              return true
            end
          end

          return false
        end
      end
    end
  end

  do
    local

  end

  do

    val20.MouseButton1Click:Connect(function()
      helper14(not val32.AutoKillEngaged, false)
      return
    end)

    local

    function helper21()

      if val36 and val55(val36) then
        return val36
      else
        local currentCamera5 = workspace.CurrentCamera
        local character13 = localPlayer.Character
        local humanoidRootPart10 = character13

        if character13 then

          humanoidRootPart10 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        end

        local element16 = humanoidRootPart10
        local position5 = element16 and element16.Position
        local position6 = position5

        if not position5 then

          position6 = currentCamera5 and currentCamera5.CFrame.Position
        end

        local val383 = position6

        for index16, value21 in ipairs({ element16, currentCamera5 }) do

          if not unit and value21 then
            local vector10 = Vector3.new(
              value21.CFrame.LookVector.X, 0, value21.CFrame.LookVector.Z
            )

            if vector10.Magnitude > 0.001 then
              unit = vector10.Unit
            end
          end
        end

        if not val383 or not unit then
          return nil
        else
          local huge3 = math.huge

          for index17, value22 in ipairs(players:GetPlayers()) do
            local val385 = value22 ~= localPlayer

            if val385 and val55(value22) then

              local humanoidRootPart11 = value22.Character:FindFirstChild("HumanoidRootPart")
              local head = humanoidRootPart11

              if not humanoidRootPart11 then

                head = value22.Character:FindFirstChild("Head")
              end

              if head then
                local vector11 = Vector3.new(
                  head.Position.X - val383.X, 0, head.Position.Z - val383.Z
                )

                local magnitude3 = vector11.Magnitude

                if magnitude3 > 0.5 then
                  local val386 = math.clamp(unit:Dot(vector11.Unit), -1, 1)

                  if val386 > 0.15 then
                    local val387 = (math.acos(val386)) * 120 + magnitude3 * 0.15

                    if val387 < huge3 then
                      val384 = value22
                      huge3 = val387
                    end
                  end
                end
              end
            end
          end

          return val384
        end
      end
    end

    val55 = function(p110)
      local val388 = not p110
      local val389 = val388

      if not val388 then

        val389 = not p110.Parent or not p110.Character
      end

      if val389 then
        return false
      else

        local head2 = p110.Character:FindFirstChild("Head")
        local humanoidRootPart12 = head2

        if not head2 then

          humanoidRootPart12 = p110.Character:FindFirstChild("HumanoidRootPart")
        end

        if not humanoidRootPart12 then
          return false
        else

          local humanoid8 = p110.Character:FindFirstChildOfClass("Humanoid")

          return not humanoid8 or humanoid8.Health > 0
        end
      end
    end

    function helper38(val390, val391)
      local val392 = not not val390
      val32.AimLockEnabled = val392

      if val392 then
        val37 = helper21()

        val15.Text = val37 and "Target: " .. val37.Name or "Target: None"

        val16.Text = "AIM: ON"
        val16.BackgroundColor3 = val2.PrismCyan

        if not val391 then

          waitLoop(val37 and "Aiming: " .. val37.Name or "No target in facing direction", val37 ~= nil)
        end
      else
        val37 = nil
        val15.Text = "Target: None"

        local color16 = Color3.fromRGB(235, 50, 50)

        val16.Text = "AIM: OFF"
        val16.BackgroundColor3 = color16

        if not val391 then
          waitLoop("MeoAimbot OFF", false)
        end
      end

      return
    end

    val16.MouseButton1Click:Connect(function()
      helper38(not val32.AimLockEnabled, false)
      return
    end)

    function iterate8(val393)
      local val394 = not val393

      if val394 or (typeof(getconnections)) ~= "function" then
        return
      else
        pcall(function()
          for index18, value23 in ipairs(getconnections(val393)) do
            if value23.Enabled ~= false then
              if (typeof(value23.Fire)) == "function" then
                pcall(value23.Fire, value23)
              else
                if (typeof(value23.Function)) == "function" then
                  pcall(value23.Function)
                end
              end
            end
          end

          return
        end)

        return
      end
    end
  end

  do
    val56 = {
      "play again", "playagain", "chÆ¡i láº¡i", "choi lai", "thá»­ láº¡i", "thu lai", "replay", "retry", }

    val57 = { "test auto replay", "auto replay", "auto-replay" }
    local

    function safeCall2(val395)
      local val396 = not val395

      local val397

      if val396 or not val395.Parent then
        return
      else
        if (val395:IsA("GuiButton")) then
          iterate8(val395.MouseButton1Click)
          iterate8(val395.MouseButton1Down)
          iterate8(val395.Activated)

          if (typeof(firesignal)) == "function" then
            pcall(firesignal, val395.MouseButton1Click)
            pcall(firesignal, val395.Activated)
          end
        end

        iterate8(val395.InputBegan)
        iterate8(val395.InputEnded)

        val397 = val395.AbsolutePosition + val395.AbsoluteSize * 0.5

        pcall(function()

          local cframe4 = workspace.CurrentCamera and workspace.CurrentCamera.CFrame
            or CFrame.identity

          local virtualUser = game:GetService("VirtualUser")
          virtualUser:Button1Down(val397, cframe4)
          virtualUser:Button1Up(val397, cframe4)

          return
        end)

        pcall(function()
          guiService.SelectedObject = val395
          guiService.SelectedObject = nil
          return
        end)

        return
      end
    end

    function iterate9(val398)
      local object3 = val58(val398)

      if object3 == "" then
        return 0
      else
        for index19, value24 in ipairs(val57) do
          if (object3:find(value24, 1, true)) then
            return 0
          end
        end

        for index20, value25 in ipairs(val56) do
          local val399 = object3 == value25

          if val399 or object3:find(value25, 1, true) then
            return 100 - index20
          end
        end

        return 0
      end
    end

    val58 = function(p116)

      if (type(p116)) ~= "string" then
        return ""
      else

        return p116:lower():gsub("[^%w%s\128-\244]", " "):gsub("%s+", " "):gsub(
          "^%s*(.-)%s*$", "%1"
        )
      end
    end

    function iterate13()
local val400

      for index21, value26 in ipairs({ playerGui, coreGui }) do
        if value26 then
          for index22, value27 in ipairs(value26:GetChildren()) do
            local screenGui2 = value27:IsA("ScreenGui")
            local val401 = screenGui2

            if screenGui2 then

              val401 = value27.Enabled and not (helper20(value27))
            end

            if val401 then
              for index23, value28 in ipairs(value27:GetDescendants()) do
                local val402 = not (helper20(value28))
                local val403 = val402

                if val402 then
                  local val404 = helper19(value28)
                  local textButton = val404

                  if val404 then
                    local textLabel = value28:IsA("TextLabel")

                    textButton = textLabel or value28:IsA("TextButton")
                  end

                  val403 = textButton
                end

                if val403 then
                  local val405 = iterate9(value28.Text)

                  if val405 > 0 then

                    if not val400 or val405 > val400.rank then

                      val400 = {
                        rank = val405, textObj = value28, labelText = (tostring(value28.Text):gsub("%s+", " ")), }
                    end
                  end
                end
              end
            end
          end
        end
      end

      return val400
    end
  end

  do
    local

    function helper22()
      local val406

      if not val32.AutoReplay then
        return
      else
        val60 = val60 + 1
        val406 = val60

        task.spawn(function()

          for n = 1, 6 do
            local val407 = not val6.Parent
            local val408 = val407

            if not val407 then

              val408 = not val32.AutoReplay or val60 ~= val406
            end

            if val408 then
              break
            else
              local val409 = iterate13()

              if val409 then
                pcall(val59, val409)
                break
              else
                task.wait(1.5)
              end
            end
          end

          return
        end)

        return
      end
    end

    val59 = function(p117)

      if not p117 then
        return false
      else
        local textObj = p117.textObj
        local val410 = textObj

        if textObj then
          local parent7 = textObj.Parent
          local guiButton = parent7

          if parent7 then

            guiButton = textObj.Parent:IsA("GuiButton")
          end

          val410 = guiButton
        end

        local parent8 = val410 and textObj.Parent
        local val411 = parent8 or nil

        local guiButton2 = textObj and textObj:FindFirstAncestorWhichIsA("GuiButton") or nil
        local val412 = textObj

        if textObj then

          val412 = textObj.Parent and helper19(textObj)
        end

        if val412 then
          safeCall2(textObj)
        end

        local val413 = val411

        if val411 then
          local parent10 = val411.Parent
          local val414 = parent10

          if parent10 then

            val414 = (helper19(val411)) and val411 ~= textObj
          end

          val413 = val414
        end

        if val413 then
          safeCall2(val411)
        else
          local val415 = guiButton2

          if guiButton2 then
            local parent11 = guiButton2.Parent
            local val416 = parent11

            if parent11 then

              val416 = (helper19(guiButton2)) and guiButton2 ~= textObj
            end

            val415 = val416
          end

          if val415 then
            safeCall2(guiButton2)
          end
        end

        return true
      end
    end

    val60 = 0
    local

    local function helper52(val417)

      if not val417 then
        return
      else
        val418 = false

        function helper53()
          if val418 then
            return
          else
            val418 = true
            helper22()
            return
          end
        end

        local humanoid9 = val417:FindFirstChildOfClass("Humanoid")

        if humanoid9 then

          humanoid9.Died:Connect(helper53)

          humanoid9.HealthChanged:Connect(function(p119)
            if p119 <= 0 then
              helper53()
            end

            return
          end)
        end

        val417.ChildAdded:Connect(function(child)

          if (child:IsA("Humanoid")) then

            child.Died:Connect(helper53)

            child.HealthChanged:Connect(function(p120)
              if p120 <= 0 then
                helper53()
              end

              return
            end)
          end

          return
        end)

        val417.AncestryChanged:Connect(function(p121, p122)
          if not p122 then
            helper53()
          end

          return
        end)

        return
      end
    end

    if localPlayer.Character then
      helper52(localPlayer.Character)
    end

    localPlayer.CharacterAdded:Connect(helper52)
  end

  do
    function helper39(val419)

      local lower2 = val419.Name:lower()
      local screenGui3 = val419:FindFirstAncestorWhichIsA("ScreenGui")
      local lower3 = screenGui3

      if screenGui3 then

        lower3 = screenGui3.Name:lower()
      end

      local object4 = lower3 or ""
      local find = lower2:find("chat", 1, true)
      local find2 = find

      if not find then
        local find3 = object4:find("chat", 1, true)

        find2 = find3 or object4:find("experiencechat", 1, true)
      end

      return find2
    end

    function safeCall3(val420)
      local val421 = not val420

      if val421 or (typeof(firesignal)) ~= "function" then
        return
      else
        pcall(firesignal, val420.MouseButton1Click)
        pcall(firesignal, val420.Activated)
        return
      end
    end

    function safeCall9()
      pcall(function()
        local getFocusedTextBox = userInputService:GetFocusedTextBox()

        if getFocusedTextBox and not (helper20(getFocusedTextBox)) then
          getFocusedTextBox:ReleaseFocus(true)
        end

        return
      end)

      return
    end

    val61 = nil
    val62 = nil
    val63 = nil
    val64 = 0

    function iterate14()
      local val422 = -math.huge
      local val423 = -math.huge
      local currentCamera7 = workspace.CurrentCamera
      local viewportSize3 = currentCamera7

      viewportSize3 = currentCamera7 and workspace.CurrentCamera.ViewportSize

      local vector12 = viewportSize3 or Vector2.new(1280, 720)

      for index24, value29 in ipairs({ playerGui, coreGui }) do
        if value29 then
          for index25, value30 in ipairs(value29:GetChildren()) do
            local screenGui4 = value30:IsA("ScreenGui")
            local val426 = screenGui4

            if screenGui4 then

              val426 = value30.Enabled and not (helper20(value30))
            end

            if val426 then
              local val427 = 0

              for index26, value31 in ipairs(value30:GetDescendants()) do
                val427 = val427 + 1

                if val427 > 600 then
                  break
                else
                  if not (helper20(value31)) then
                    local textButton2 = value31:IsA("TextButton")

                    local imageButton = textButton2
                    imageButton = textButton2 or value31:IsA("ImageButton")

                    if imageButton and helper19(value31) then
                      local textButton3 = value31:IsA("TextButton")
                      local val428 = textButton3

                      if textButton3 then

                        local val429 = (value31.Text:lower():find("viáº¿t", 1, true)) ~= nil
                        local val430 = val429

                        if not val429 then

                          val430 = (value31.Text:lower():find("write", 1, true)) ~= nil
                        end

                        val428 = val430
                      end

                      if not val428 then
                        for index27, value32 in ipairs(value31:GetChildren()) do
                          local textLabel2 = value32:IsA("TextLabel")
                          local val431 = textLabel2

                          if textLabel2 then

                            local find4 = value32.Text:lower():find("viáº¿t", 1, true)
                            local find5 = find4

                            if not find4 then

                              find5 = value32.Text:lower():find("write", 1, true)
                            end

                            val431 = find5
                          end

                          if val431 then
                            val428 = true
                            break
                          end
                        end
                      end

                      local find6 = val428

                      if not val428 then

                        find6 = value31.Name:lower():find("write", 1, true)
                      end

                      if find6 then
                        local absolutePosition2 = value31.AbsolutePosition
                        local absoluteSize2 = value31.AbsoluteSize

                        local lower4 = value31.Name:lower()

                        local val432 = (val428 and 60 or 0)
                          + ((lower4:find("write", 1, true)) and 35 or 0)

                        local val433 = absoluteSize2.X >= 40 and absoluteSize2.Y >= 36
                        local val434 = val433

                        if val433 then
                          local val435 = absolutePosition2.X > vector12.X * 0.35
                          local val436 = val435

                          if val435 then

                            val436 = absolutePosition2.X < vector12.X * 0.65
                              and absolutePosition2.Y > vector12.Y * 0.35
                          end

                          val434 = 15 + (val436 and 25 or 0)
                        end

                        local val437 = val432 + (val434 or 0)

                        if val437 > val422 then
                          val422 = val437
                          val424 = value31
                        end
                      end
                    else

                      if (value31:IsA("TextBox")) and not (helper39(value31)) then

                        local lower5 = value31.Name:lower()
                        local val438 = (helper19(value31)) and 50 or 0

                        local val439 = val438
                          + (value31.AbsoluteSize.X > 40 and value31.AbsoluteSize.Y > 15 and 25
                            or 0)

                        local find7 = lower5:find("write", 1, true)
                        local val440 = find7

                        if not find7 then
                          local find8 = lower5:find("word", 1, true)
                          local val441 = find8

                          if not find8 then
                            local find9 = lower5:find("input", 1, true)
                            local find10 = find9

                            if not find9 then
                              local find11 = lower5:find("box", 1, true)

                              find10 = find11 or lower5:find("answer", 1, true)
                            end

                            val441 = find10
                          end

                          val440 = val441
                        end

                        local val442 = val439 + (val440 and 20 or 0)

                        if val442 > val423 then
                          val425 = value31
                          val423 = val442
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end

      val61 = val424
      val62 = val425
      val63 = nil

      if val425 and val425.Parent then

        for index28, value33 in ipairs((val425.Parent.Parent or val425.Parent):GetDescendants()) do
          local textButton4 = value33:IsA("TextButton")

          local imageButton2 = textButton4
          imageButton2 = textButton4 or value33:IsA("ImageButton")

          if imageButton2 and not (helper20(value33)) then

            local lower6 = value33.Name:lower()
            local textButton5 = value33:IsA("TextButton")
            local lower7 = textButton5

            if textButton5 then

              lower7 = value33.Text:lower()
            end

            local val443 = lower7 or ""
            local find12 = lower6:find("send", 1, true)
            local val444 = find12

            if not find12 then
              local find13 = lower6:find("submit", 1, true)
              local val445 = find13

              if not find13 then
                local find14 = lower6:find("confirm", 1, true)
                local val446 = find14

                if not find14 then
                  local find15 = lower6:find("ok", 1, true)
                  local val447 = find15

                  if not find15 then
                    local find16 = val443:find("gá»­i", 1, true)
                    local val448 = find16

                    if not find16 then
                      local find17 = val443:find("send", 1, true)
                      local find18 = find17

                      if not find17 then
                        local find19 = val443:find("ok", 1, true)

                        find18 = find19 or val443:find("submit", 1, true)
                      end

                      val448 = find18
                    end

                    val447 = val448
                  end

                  val446 = val447
                end

                val445 = val446
              end

              val444 = val445
            end

            if val444 then
              val63 = value33
              break
            else
              ::L6070125::
            end
          else
            goto L6070125
          end
        end
      end

      val64 = os.clock()
      return
    end

    function helper40()
      local val449 = not val62
      local val450 = os.clock()
      local val451 = val449
      val451 = val449 or not val62.Parent
      local val452 = val451

      if val451 then

        val452 = (not val61 or not val61.Parent) and val450 - val64 >= 0.8
      end

      if val452 or val450 - val64 >= 4 then
        iterate14()
      end

      return val61, val62, val63
    end

    function helper25(val453, val454)
      if val65 then
        return
      else
        val65 = true

        task.spawn(function()
          local parent5, val455, val456 = helper40()
          local val457 = not val455

          local val458 = val457
          val458 = val457 or not (helper19(val455))

          local parent12 = val458

          if val458 then

            parent12 = parent5 and parent5.Parent
          end

          if parent12 then
            safeCall3(parent5)

            for i6 = 1, 4 do
              task.wait(0.08)
              local val459 = val455
              local val460 = val459

              if val459 then

                val460 = val455.Parent and helper19(val455)
              end

              if val460 then
                break
              else

                if not val455 or not val455.Parent then
                  iterate14()
                  val456 = val63
                  val455 = val62
                end
              end
            end
          end

          local text2

          if not val455 or not val455.Parent then
            val65 = false
            waitLoop("Write panel is not open!", false)
            return
          else
            pcall(function()
              val455.Text = tostring(val453)

              val455:ReleaseFocus(true)

              if (typeof(firesignal)) == "function" then
                pcall(firesignal, val455.FocusLost, true)
              end

              return
            end)

            if val456 and val456.Parent then
              task.wait(0.06)
              safeCall3(val456)
            end

            task.delay(0.05, safeCall9)
            task.delay(0.2, safeCall9)

            val65 = false
            waitLoop("Sent: " .. (tostring(val453)), true)

            if val454 then
              text2 = val454.Text
              val454.Text = "Done!"

              task.delay(1.1, function()

                if val454 and val454.Parent then
                  val454.Text = text2
                end

                return
              end)
            end

            return
          end
        end)

        return
      end
    end
  end

  do
    val65 = false

    val83 = {
      { name = "Weapon", items = val82 }, {
        name = "Natural Disasters", items = {
          "War", "Nuke", "Supernova", "Tsunami", "TimeStop", "Blackhole", "Zone", "Blizzard", "Breeze", "Clear", "Cloud", "Cloudy", "Cold", "Day", "Drizzle", "Drought", "Fog", "Frost", "Hail", "Heatwave", "Hurricane", "Ice", "Lightning", "Mist", "Night", "Rain", "Rainbow", "Sandstorm", "Snow", "Storm", "Sunny", "Wind", "Acid", "Apocalypse", "Avalanche", "Earthquake", "Explosion", "Fire", "Flashflood", "Hailstorm", "Landslide", "Meteor", "Pulsar", "Quicksand", "Radiation", "Satellite", "Sinkhole", "Tornado", "Sharknado", "Typhoon", "Volcano", "WhiteHole", "Wildfire", }, }, {
        name = "Monster", items = {
          "Alien", "Aliens", "Angel", "Animatronic", "Banshee", "Bigfoot", "Boss", "Clown", "Creeper", "Cyclops", "Demon", "Devil", "Dragon", "Fairy", "Ghost", "Ghoul", "Giant", "Goblin", "Golem", "GrimReaper", "Hydra", "Invisible", "Kaiju", "Lich", "Mimic", "Monster", "Mummy", "Nextbot", "Ninja", "Ogre", "Orc", "Phantom", "Pirate", "Robot", "Skeleton", "Slenderman", "Slime", "Unicorn", "Vampire", "Werewolf", "Witch", "Wizard", "Yeti", "Zombie", }, }, {
        name = "Animal", items = {
          "Alligator", "Ant", "Bear", "Bee", "Bees", "Bird", "Bull", "Butterfly", "Capybara", "Cat", "Chicken", "Cow", "Crab", "Crocodile", "Deer", "Dinosaur", "Dog", "Dolphin", "Duck", "Giraffe", "Gorilla", "Hippo", "Horse", "Jellyfish", "KingKong", "Lion", "Monkey", "Octopus", "Owl", "Penguin", "Pig", "Rabbit", "Rat", "Rhino", "Scorpion", "Shark", "Sheep", "Snake", "Spider", "Squid", "Tiger", "Turtle", "Whale", "Wolf", "Zebra", }, }, {
        name = "Projects", items = {
          "Airport", "AmusementPark", "Aquarium", "Arcade", "Arena", "Backrooms", "Bank", "Barn", "Base", "Bunker", "Cafe", "Camp", "Castle", "Cemetery", "Church", "Cinema", "City", "Dungeon", "Factory", "Farm", "Garage", "Graveyard", "Gym", "Heaven", "Hell", "Hospital", "Hotel", "House", "Igloo", "Jail", "Lab", "Library", "Mall", "Mansion", "Maze", "Museum", "Obby", "Office", "Park", "PirateShip", "Playground", "Prison", "Pyramid", "Restaurant", "RobloxHQ", "Safehouse", "School", "Space", "Stadium", "Store", "Subway", "Temple", "Tower", "Town", "Village", "Warehouse", }, }, {
        name = "Items", items = {
          "Anchor", "Anvil", "Armor", "Backpack", "Ball", "Balloon", "Barrel", "Basket", "Bathtubs", "Battery", "Bed", "Bell", "Bench", "Bicycle", "Binoculars", "Boat", "Book", "Boots", "Bottle", "Box", "Brick", "Bridge", "Broom", "Bucket", "Bus", "Button", "Cage", "Camera", "Campfire", "Candle", "Cannon", "Car", "Carpet", "Cart", "Chair", "Chandelier", "Chest", "Clock", "Coin", "Compass", "Computer", "Couch", "Crown", "Crystal", "Cup", "Desk", "Diamond", "Door", "Drone", "Drum", "Elevator", "Fan", "Fence", "Fireworks", "Flag", "Flashlight", "Fountain", "Fridge", "Furnace", "Gate", "Filther", "Help", "Hammer", "Hat", "Helicopter", "Helmet", "Hook", "Hourglass", "Jet", "Jetpack", "Key", "Kite", "Ladder", "Lamp", "Lantern", "Launchpad", "Leaf", "Lego", "Lightbulb", "Lock", "LuckyBlock", "Magnet", "Map", "Mask", "Medkit", "Mirror", "Motorcycle", "Net", "Oil", "Painting", "Parachute", "Pencil", "Phone", "Piano", "Pillow", "Pipe", "Plane", "Portal", "Potion", "Present", "Radio", "Raft", "Ramp", "Ring", "Rocket", "Rope", "Rug", "Safe", "Scarecrow", "Scissors", "Shield", "Ship", "Sign", "Skateboard", "Stairs", "Statue", "Submarine", "Table", "Telescope", "Tent", "Throne", "Torch", "Train", "Trampoline", "Trap", "Treasure", "Trophy", "Truck", "TV", "UFO", "Umbrella", "Wagon", "Wall", "Wheel", "Whistle", "Window", "Wrench", }, }, {
        name = "Food", items = {
          "Apple", "Bacon", "Banana", "Bread", "Burger", "Cake", "Candy", "Cheese", "Chocolate", "Cookie", "Corn", "Donut", "Egg", "Fish", "Fries", "Grape", "Hotdog", "IceCream", "Lemon", "Meat", "Milk", "Orange", "Pancakes", "Pasta", "Pie", "Pizza", "Salad", "Sandwich", "Steak", "Strawberry", "Sushi", "Taco", "Toast", "Watermelon", }, }, {
        name = "Nature", items = {
          "Autumn", "Beach", "Biome", "Bush", "Canyon", "Cave", "Cliff", "Desert", "Dirt", "Earth", "Forest", "Grass", "Hill", "Iceberg", "Island", "Jungle", "Lake", "Meadow", "Mountain", "Mud", "Ocean", "River", "Spring", "Swamp", "Valley", }, }, {
        name = "Power", items = {
          "Bruh", "ChillGuy", "Cry", "Dance", "Doge", "67", "AFK", "Arise", "Domain", "DoubleJump", "Energy", "FallingBlocks", "Fart", "Fireball", "Flight", "Fly", "ForceField", "Freeze", "God", "Gojo", "Goku", "Gravity", "GravityCoil", "GroundPound", "Heal", "Hero", "Hunger", "Infinity", "Invisibility", "Jesus", "JumpBoost", "Kamehameha", "Kill", "Kratos", "Kurama", "Speed", "Spiderman", "Spin", "Sukuna", "SuperSpeed", "Superman", "Teleport", "Tralalero", "Transform", "Troll", "TungTungSahur", "UltraInstinct", "Up", "UpsideDown", "Vegeta", "Walk", "WallClimb", "WaterWalk", "XRay", "Yuta", "Zenitsu", "ZeroGravity", "Zoom", "SuperSaiyan", "Rasenshuriken", "Chidori", "Gear5", "HollowPurple", "DomainExpansion", "ZaWarudo", "OneForAll", "DetroitSmash", "BankaiRelease", "KamehamehaWave", "ShadowClone", "SpiritBomb", "Susanoo", "TitanForm", }, }, }

    local
  end

  local function iterate16(val461, val462)
    val461.ScrollingEnabled = false

    local val463 = val3("Frame", {
      Size = (UDim2.new(1, -4, 0, 34)), BackgroundColor3 = val2.TabBarBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 6, }, val461)

    helper27(val463, 10)
    helper(val463, val2.PrismCyan, 1.2, 0.18)
    local udim21 = UDim2.new(1, -6, 1, -4)
    local udim22 = UDim2.new(0, 3, 0, 2)
    local udim23 = UDim2.new(0, 0, 0, 0)

    local val464 = val3("ScrollingFrame", {
      Size = udim21, Position = udim22, BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = val2.PrismPink, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = udim23, ZIndex = 7, }, val463)

    local val465 = val3("Frame", {
      Size = (UDim2.new(0, 0, 1, 0)), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, ZIndex = 7, }, val464)

    val3("UIPadding", { PaddingLeft = (UDim.new(0, 2)), PaddingRight = (UDim.new(0, 4)) }, val465)

    val3("UIListLayout", {
      FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = (UDim.new(0, 5)), }, val465)

    local val466 = val3("TextBox", {
      Size = (UDim2.new(1, -4, 0, 28)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, TextColor3 = val2.Ink, PlaceholderText = "Search in selected subtab...", PlaceholderColor3 = val2.Muted, Text = "", TextSize = 10.5, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, BorderSizePixel = 0, LayoutOrder = 2, ZIndex = 6, }, val461)

    helper27(val466, 10)
    helper(val466, val2.Border, 1.2, 0.22)

    val3(
      "UIPadding", { PaddingLeft = (UDim.new(0, 10)), PaddingRight = (UDim.new(0, 10)) }, val466
    )

    local val467 = val3("Frame", {
      Size = (UDim2.new(1, -4, 1, -74)), BackgroundTransparency = 1, LayoutOrder = 3, ZIndex = 6, }, val461)

    local val468 = {}
    local val469 = {}
    local val470 = {}

    for index29, value34 in ipairs(val462) do
      local val471 = val3("TextButton", {
        Size = (UDim2.new(0, 114, 0, 25)), BackgroundColor3 = val2.TileAlt, BackgroundTransparency = 0.25, Text = (tostring(index29)) .. ". " .. value34.name, TextColor3 = val2.Muted, TextSize = 9, Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, BorderSizePixel = 0, LayoutOrder = index29, ZIndex = 8, }, val465)

      helper27(val471, 7)
      local stroke = helper(val471, val2.Border, 1.1, 0.25)
      helper28(val471, val2.PrismCyan)

      local val472 = val3("ScrollingFrame", {
        Name = "CmdSubPage_" .. value34.name, Size = (UDim2.new(1, 0, 1, 0)), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2.5, ScrollBarImageColor3 = val2.PrismPink, ScrollingEnabled = true, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = (UDim2.new(0, 0, 0, 0)), Visible = false, ZIndex = 7, }, val467)

      val3("UIPadding", {
        PaddingTop = (UDim.new(0, 3)), PaddingBottom = (UDim.new(0, 10)), PaddingLeft = (UDim.new(0, 2)), PaddingRight = (UDim.new(0, 5)), }, val472)

      local val473 = val3("Frame", {
        Size = (UDim2.new(1, 0, 0, 0)), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 7, }, val472)

      val3("UIGridLayout", {
        CellSize = (UDim2.new(0.482, 0, 0, 36)), CellPadding = (UDim2.new(0.024, 0, 0, 6)), HorizontalAlignment = Enum.HorizontalAlignment.Left, SortOrder = Enum.SortOrder.LayoutOrder, }, val473)

      for index30, value35 in ipairs(value34.items) do
        local val474 = value35

        local val475 = val3("Frame", {
          BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, LayoutOrder = index30, ZIndex = 7, }, val473)

        helper27(val475, 10)
        helper(val475, val2.Border, 1.2, 0.2)

        val3("TextLabel", {
          Size = (UDim2.new(1, -76, 1, 0)), Position = (UDim2.new(0, 7, 0, 0)), BackgroundTransparency = 1, Text = val474, TextColor3 = val2.Ink, TextSize = 10, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Active = false, ZIndex = 8, }, val475)

        local element17 = val3("TextButton", {
          Size = (UDim2.new(0, 68, 0, 22)), Position = (UDim2.new(1, -72, 0.5, -11)), BackgroundColor3 = val2.TileAlt, Text = "Auto Command", TextColor3 = val2.PrismCyan, TextSize = 8, Font = Enum.Font.GothamBold, BorderSizePixel = 0, ZIndex = 8, }, val475)

        helper27(element17, 7)
        helper(element17, val2.PrismCyan, 1.1, 0.18)
        helper28(element17, val2.PrismCyan)

        element17.MouseButton1Click:Connect(function()
          helper25(val474, element17)
          return
        end)

        table.insert(val470, { Card = val475, SubName = value34.name, Key = (val474:lower()) })
      end

      val468[value34.name] = { Btn = val471, Stroke = stroke }
      val469[value34.name] = val472
    end

    local val476

    local function iterate17()

      local gsub = val466.Text:lower():gsub("^%s*(.-)%s*$", "%1")

      for index31, value36 in ipairs(val470) do
        if value36.SubName == val476 then
          local val477 = gsub == ""
          local visible3 = val477

          if not val477 then

            visible3 = (value36.Key:find(gsub, 1, true)) ~= nil
          end

          value36.Card.Visible = visible3
        end
      end

      return
    end

    local function iterate18(val478)

      if not val469[val478] then
        return
      else
        val476 = val478

        for key7, value37 in pairs(val469) do
          value37.Visible = key7 == val478

          if key7 == val478 then
            value37.CanvasPosition = Vector2.zero
          end
        end

        for key8, value38 in pairs(val468) do
          local val479 = key8 == val478

          value38.Btn.BackgroundColor3 = val479 and val2.PrismPink or val2.TileAlt
          value38.Btn.BackgroundTransparency = val479 and 0.1 or 0.25

          value38.Btn.TextColor3 = val479 and Color3.fromRGB(255, 255, 255) or val2.Muted

          value38.Stroke.Color = val479 and val2.PrismPink or val2.Border
          value38.Stroke.Transparency = val479 and 0.1 or 0.25
        end

        iterate17()
        return
      end
    end

    for index32, value39 in ipairs(val462) do
      local element18 = value39

      val468[element18.name].Btn.MouseButton1Click:Connect(function()
        iterate18(element18.name)
        return
      end)
    end

    val466:GetPropertyChangedSignal("Text"):Connect(iterate17)
    iterate18(val462[1].name)
    return
  end

  do
    for index33, value40 in ipairs(val79) do
      local val480 = val3("ScrollingFrame", {
        Name = "TabContent_" .. (tostring(index33)), Size = (UDim2.new(1, 0, 1, 0)), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2.5, ScrollBarImageColor3 = val2.PrismPink, ScrollingEnabled = true, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = (UDim2.new(0, 0, 0, 0)), Visible = false, ZIndex = 6, }, val81)

      val3("UIPadding", {
        PaddingTop = (UDim.new(0, 3)), PaddingBottom = (UDim.new(0, 12)), PaddingLeft = (UDim.new(0, 2)), PaddingRight = (UDim.new(0, 4)), }, val480)

      val3("UIListLayout", {
        Padding = (UDim.new(0, 7)), HorizontalAlignment = Enum.HorizontalAlignment.Left, SortOrder = Enum.SortOrder.LayoutOrder, }, val480)

      val29[value40] = val480

      local val481 = val3("TextButton", {
        Size = (UDim2.new(0, 76, 1, 0)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 1, Text = value40, TextColor3 = val2.Muted, TextSize = 10.5, Font = Enum.Font.GothamBold, BorderSizePixel = 0, LayoutOrder = index33, ZIndex = 8, }, val80)

      helper27(val481, 9)
      helper28(val481, val2.PrismPink)
      val28[value40] = val481
    end

    function safeCall4(val482, val483)
      pcall(function()
        local character14 = localPlayer.Character
        local humanoid10 = character14

        if character14 then

          humanoid10 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        end

        local element19 = humanoid10

        if element19 then
          element19.UseJumpPower = true

          element19.JumpPower = val483 and math.clamp((tonumber(val482)) or 50, 50, 90) or val66
        end

        return
      end)

      return
    end

    val66 = 50

    function helper26(p132, p133)
      return
    end

    function safeCall5(val484, val485)
      pcall(function()
        local character15 = localPlayer.Character
        local humanoid11 = character15

        if character15 then

          humanoid11 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        end

        local element20 = humanoid11

        if element20 then

          element20.WalkSpeed = val485 and math.clamp((tonumber(val484)) or 20, 16, 40) or 16
        end

        return
      end)

      return
    end

    val67 = nil
  end

  do
    local

    local

    local val486 = val3("Frame", {
      Size = (UDim2.new(1, -2, 0, 118)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, ZIndex = 6, }, val29.Info)

    helper27(val486, 12)
    helper(val486, val2.PrismPink, 1.2, 0.15)

    val3("TextLabel", {
      Size = (UDim2.new(1, -24, 0, 20)), Position = (UDim2.new(0, 12, 0, 8)), BackgroundTransparency = 1, Text = "MeoMC Hub Noel  â¢  V2.0", TextColor3 = val2.PrismCyan, TextSize = 13, Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Left, Active = false, ZIndex = 7, }, val486)

    val3("TextLabel", {
      Size = (UDim2.new(1, -24, 0, 16)), Position = (UDim2.new(0, 12, 0, 26)), BackgroundTransparency = 1, Text = "Survive your ideas â¢ Prism Bento UI", TextColor3 = val2.Ink, TextSize = 10, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, Active = false, ZIndex = 7, }, val486)

    val3("TextLabel", {
      Size = (UDim2.new(1, -24, 0, 16)), Position = (UDim2.new(0, 12, 0, 42)), BackgroundTransparency = 1, Text = "Owner : Nguyen Minh Chi ( MeoMC )", TextColor3 = val2.PrismPink, TextSize = 9.5, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Active = false, ZIndex = 7, }, val486)

    val3("Frame", {
      Size = (UDim2.new(1, -24, 0, 1.5)), Position = (UDim2.new(0, 12, 0, 63)), BackgroundColor3 = val2.Border, BackgroundTransparency = 0.25, BorderSizePixel = 0, Active = false, ZIndex = 7, }, val486)

    val3("TextLabel", {
      Size = (UDim2.new(1, -86, 0, 20)), Position = (UDim2.new(0, 12, 0, 70)), BackgroundTransparency = 1, Text = "TikTok: @meomccaucavancan", TextColor3 = val2.Muted, TextSize = 10, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Active = false, ZIndex = 7, }, val486)

    val68 = val3("TextButton", {
      Size = (UDim2.new(0, 60, 0, 22)), Position = (UDim2.new(1, -72, 0, 69)), BackgroundColor3 = val2.TileAlt, Text = "Copy", TextColor3 = val2.PrismCyan, TextSize = 10, Font = Enum.Font.GothamBold, BorderSizePixel = 0, ZIndex = 7, }, val486)

    helper27(val68, 8)
    helper(val68, val2.PrismCyan, 1.1, 0.22)
    helper28(val68, val2.PrismCyan)

    val68.MouseButton1Click:Connect(function()
      if setclipboard then
        setclipboard("@meomccaucavancan")
        val68.Text = "Copied!"
        waitLoop("TikTok Copied!", true)
        task.wait(1.5)
        val68.Text = "Copy"
      end

      return
    end)

    val3("TextLabel", {
      Size = (UDim2.new(1, -24, 0, 16)), Position = (UDim2.new(0, 12, 0, 95)), BackgroundTransparency = 1, Text = "Copyright Â© MeoMC Team. All rights reserved.", TextColor3 = val2.Muted, TextSize = 9, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Active = false, ZIndex = 7, }, val486)
  end

  do
    val69 = val3("Frame", {
      Size = (UDim2.new(1, -2, 0, 114)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, ZIndex = 6, }, val29.Info)

    helper27(val69, 12)
    helper(val69, val2.Border, 1.2, 0.22)

    val3("UIListLayout", {
      FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = (UDim.new(0, 6)), HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, }, val69)

    local

    local function helper54(text3)
      local val487 = val3("Frame", {
        Size = (UDim2.new(0.47, 0, 0, 26)), BackgroundColor3 = val2.WellBg, BackgroundTransparency = 0.2, BorderSizePixel = 0, Active = false, ZIndex = 7, }, val69)

      helper27(val487, 8)
      helper(val487, val2.Border, 1, 0.25)

      val3("TextLabel", {
        Size = (UDim2.new(0.5, 0, 1, 0)), Position = (UDim2.new(0, 8, 0, 0)), BackgroundTransparency = 1, Text = text3, TextColor3 = val2.Muted, TextSize = 9, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, Active = false, ZIndex = 8, }, val487)

      return val3("TextLabel", {
        Size = (UDim2.new(0.5, -8, 1, 0)), Position = (UDim2.new(0.5, 0, 0, 0)), BackgroundTransparency = 1, Text = "--", TextColor3 = val2.PrismCyan, TextSize = 10, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Right, Active = false, ZIndex = 8, }, val487)
    end

    fps2 = helper54("FPS:")
    ping2 = helper54("Ping:")
    serverTime = helper54("Server Time:")
    realTime = helper54("Real Time:")
    players2 = helper54("Players:")
  end

  do
    task.spawn(function()
      while (task.wait(1)) do
        pcall(function()
          local floorVal4 = math.floor((tick()) - val33)
          local text4 = tostring(floorVal)

          local text5 = string.format("%02dm %02ds", math.floor(floorVal4 / 60), floorVal4 % 60)
          fps2.Text = text4
          serverTime.Text = text5
          ping2.Text = floorVal2 .. " ms"
          local hMS = os.date("%H:%M:%S")

          local val488 = players.GetPlayers(players)
          realTime.Text = hMS
          players2.Text = #val488 .. "/" .. players.MaxPlayers
          return
        end)
      end

      return
    end)

    val70 = nil

    helper50(val29.Main, "Auto Farm (Beta)", "Umbrella vs supernova", "AutoFarm", function(p136)
      if p136 then
        val70 = nil

        pcall(function()
          local character16 = localPlayer.Character
          local humanoidRootPart13 = character16

          if character16 then

            humanoidRootPart13 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
          end

          local element21 = humanoidRootPart13

          if element21 then
            val70 = (CFrame.new(0, 999999999, 0)) * element21.CFrame.Rotation
            element21.CFrame = val70
          end

          return
        end)
      else
        val70 = nil

        pcall(function()
          local character17 = localPlayer.Character

          if not character17 then
            return
          else
            local humanoid12 = character17:FindFirstChildOfClass("Humanoid")
            local humanoidRootPart14 = character17:FindFirstChild("HumanoidRootPart")

            if humanoid12 then
              humanoid12.MaxHealth = 100
              humanoid12.Health = 100
              humanoid12.PlatformStand = false
            end

            if humanoidRootPart14 then
              local raycastParams2 = RaycastParams.new()
              raycastParams2.FilterDescendantsInstances = { character17 }
              raycastParams2.FilterType = Enum.RaycastFilterType.Exclude

              local raycast2 = workspace:Raycast(Vector3.new(
                humanoidRootPart14.Position.X, 300, humanoidRootPart14.Position.Z
              ), Vector3.new(0, -600, 0), raycastParams2)

              local val489 = raycast2
              val489 = raycast2 and raycast2.Position + (Vector3.new(0, 4, 0))

              local vector13 = val489 or Vector3.new(
                humanoidRootPart14.Position.X, 15, humanoidRootPart14.Position.Z
              )

              humanoidRootPart14.CFrame = (CFrame.new(vector13))
                * humanoidRootPart14.CFrame.Rotation

              humanoidRootPart14.AssemblyLinearVelocity = Vector3.zero
              humanoidRootPart14.AssemblyAngularVelocity = Vector3.zero
            end

            for index34, value41 in ipairs(character17:GetDescendants()) do
              if (value41:IsA("BasePart")) then
                value41.CanCollide = true
              end
            end

            return
          end
        end)
      end

      return
    end)

    helper50(val29.Main, "Auto Farm Player", "Target HP < 35%", "AutoFarmPlayer", function(p137)
      val17.Visible = p137

      if not p137 then
        helper14(false, true)
      end

      return
    end)
  end

  helper50(val29.Main, "Auto Join Game", "Lobby only", "AutoJoinGame", function(p138)

    if p138 and val then
      task.delay(0.6, function() return end)
    end

    return
  end)

  helper50(val29.Main, "Auto-replay", nil, "AutoReplay", function(p139)

    if p139 and localPlayer.Character then

      local humanoid13 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if not humanoid13 or humanoid13.Health <= 0 then
        helper22()
      end
    end

    return
  end)

  helper50(val29.Main, "MeoAimbot", nil, "ShowAimHud", function(visible4)
    val14.Visible = visible4
    helper38(false, true)
    return
  end)

  helper50(val29.Main, "Hitbox", nil, "HitboxEnabled", function(p140) return end)

  helper50(val29.Main, "Target Loot Gun", nil, "TargetLootGun", function(p141)
    val11.Visible = p141

    if p141 then
      waitLoop2()
      pcall(helper18)
    else
      val52 = false
      val13.Text = "TP Gun"
    end

    return
  end)

  helper50(val29.Main, "VXF Fix Lag", "Until match/leave", "VXFFixLag", function(p142)
    if not p142 then
      return
    else
      pcall(function()

        for index35, value42 in ipairs(lighting:GetChildren()) do
          local postEffect = value42:IsA("PostEffect")
          local val490 = postEffect

          if not postEffect then
            local atmosphere = value42:IsA("Atmosphere")
            local clouds = atmosphere

            if not atmosphere then
              local sky = value42:IsA("Sky")

              clouds = sky or value42:IsA("Clouds")
            end

            val490 = clouds
          end

          if val490 then
            pcall(value42.Destroy, value42)
          end
        end

        lighting.GlobalShadows = false
        lighting.FogEnd = 999999
        lighting.Brightness = 1

        local val491 = { "tree", "plant", "leaf", "grass", "bush", "flower", "rock", "debris" }

        for index36, value43 in ipairs(workspace:GetDescendants()) do
          local element22 = value43
          local character18 = localPlayer.Character
          local isDescendantOf5 = character18

          if character18 then
            isDescendantOf5 = element22:IsDescendantOf(localPlayer.Character)
          end

          if not isDescendantOf5 then
            pcall(function()
              local val492 = false
              local lower8 = element22.Name:lower()

              for index37, value44 in ipairs(val491) do
                if (lower8:find(value44)) then
                  val492 = true
                  break
                end
              end

              local particleEmitter = element22:IsA("ParticleEmitter")
              local val493 = particleEmitter

              if not particleEmitter then
                local fire = element22:IsA("Fire")
                local val494 = fire

                if not fire then
                  local smoke = element22:IsA("Smoke")
                  local val495 = smoke

                  if not smoke then
                    local sparkles = element22:IsA("Sparkles")
                    local val496 = sparkles

                    if not sparkles then
                      local explosion = element22:IsA("Explosion")
                      local val497 = explosion

                      if not explosion then
                        local decal = element22:IsA("Decal")
                        local val498 = decal

                        if not decal then
                          local texture = element22:IsA("Texture")
                          local val499 = texture

                          if not texture then
                            local val500 = val492

                            if val492 then
                              local basePart5 = element22:IsA("BasePart")
                              local model2 = basePart5

                              if not basePart5 then
                                model2 = element22:IsA("Model")
                              end

                              val500 = model2
                            end

                            val499 = val500
                          end

                          val498 = val499
                        end

                        val497 = val498
                      end

                      val496 = val497
                    end

                    val495 = val496
                  end

                  val494 = val495
                end

                val493 = val494
              end

              if val493 then
                element22:Destroy()
              else
                if (element22:IsA("BasePart")) then
                  element22.Material = Enum.Material.SmoothPlastic
                  element22.Reflectance = 0

                  if element22.Transparency > 0.8 then
                    element22.Transparency = 1
                  end
                end
              end

              return
            end)
          end
        end

        return
      end)

      return
    end
  end)

  helper46(val29["Local Player"], "WalkSpeed", "WalkSpeedEnabled", "WalkSpeedValue", 16, 40, 20, safeCall5)
  helper46(val29["Local Player"], "JumpPower", "JumpPowerEnabled", "JumpPowerValue", 50, 90, 50, safeCall4)
  helper46(val29["Local Player"], "FOV", "FOVEnabled", "FOVValue", 70, 120, 70, helper26)

  helper50(val29["Local Player"], "Water Walk", nil, "WaterWalk", function(p143)

    if p143 then
      if not val45 then
        val45 = true

        for index38, value45 in ipairs(workspace:GetDescendants()) do
          safeCall7(value45)
        end

        workspace.DescendantAdded:Connect(function(descendant3)
          if (helper7(descendant3)) then
            safeCall7(descendant3)
          end

          return
        end)
      end

      for i7 = #val44, 1, -1 do
        local parent6 = val44[i7]

        if parent6 and parent6.Parent then
          pcall(helper12, parent6, true)
        else
          table.remove(val44, i7)
        end
      end
    else
      for key9 in pairs(val43) do

        if key9 and key9.Parent then
          pcall(helper12, key9, false)
        end
      end
    end

    return
  end)

  helper50(val29["Local Player"], "Ghost Mode", nil, "GhostMode")

  helper50(val29["Local Player"], "NoClip", nil, "NoClip", function(p144)
    pcall(iterate, p144)
    return
  end)

  helper50(val29["Local Player"], "Safe Mode", "+150 studs safe", "SafeMode", function(p145)
    pcall(helper31, p145)
    return
  end)

  helper50(val29["Local Player"], "Inf Jump", nil, "InfJump")

  helper46(val29.Visual, "Full Bright", "FullBrightEnabled", "FullBrightValue", 1, 100, 50, function(p146, p147)
    pcall(function()
      if p147 then
        if not val67 then
          val67 = {
            Brightness = lighting.Brightness, ClockTime = lighting.ClockTime, GlobalShadows = lighting.GlobalShadows, OutdoorAmbient = lighting.OutdoorAmbient, Ambient = lighting.Ambient, ExposureCompensation = lighting.ExposureCompensation, }
        end

        local numVal3 = (math.clamp((tonumber(p146)) or 50, 1, 100)) / 100
        local floorVal5 = math.floor(55 + numVal3 * 200)

        lighting.Brightness = 0.5 + numVal3 * 5.5
        lighting.ClockTime = 12 + numVal3 * 2
        lighting.GlobalShadows = numVal3 < 0.35
        lighting.OutdoorAmbient = Color3.fromRGB(floorVal5, floorVal5, floorVal5)
        lighting.Ambient = Color3.fromRGB(floorVal5, floorVal5, floorVal5)
        lighting.ExposureCompensation = (numVal3 - 0.5) * 0.6
      else
        if val67 then
          for key10, value46 in pairs(val67) do
            lighting[key10] = value46
          end

          val67 = nil
        end
      end

      return
    end)

    return
  end, "%")

  helper50(val29.Visual, "Esp Name", nil, "Name", function(p148)
    for index39, value47 in ipairs(players:GetPlayers()) do
    end

    return
  end)

  helper50(val29.Visual, "Esp Health", nil, "Health")
  helper50(val29.Visual, "Esp Distance", nil, "Distance")

  helper50(val29.Visual, "Esp Gun", nil, "EspGun", function(p149)
    if p149 then
      waitLoop2()
      iterate5()
    else
      iterate6()
    end

    return
  end)

  helper50(val29.Visual, "Remove Fog", nil, "RemoveFog", function(p150) return end)

  iterate16(val29.Command, val83)

  for index40, value48 in ipairs({
    { "Anti-Disconnect", "AntiDisconnect" }, { "Show FPS", "ShowFPS", helper6 }, { "Show Ping", "ShowPing", helper6 }, { "Show Server Time", "ShowServerTime", helper6 }, { "Anti-AFK", "AntiAfk" }, { "Infinite Zoom", "InfZoom" }, { "Camera Shaker Remover", "CameraShakerRemover" }, { "Auto Reconnect", "AutoReconnect" }, }) do
    helper50(val29.Misc, value48[1], nil, value48[2], value48[3])
  end

  val71 = val3("Frame", {
    Name = "MiscActionRows", Size = (UDim2.new(1, -2, 0, 0)), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 20, ZIndex = 6, }, val29.Misc)

  val3("UIListLayout", {
    Padding = (UDim.new(0, 6)), HorizontalAlignment = Enum.HorizontalAlignment.Left, SortOrder = Enum.SortOrder.LayoutOrder, }, val71)

  do
    local

    local function helper55(val501, p152)
      local element23 = val3("TextButton", {
        Size = (UDim2.new(1, 0, 0, 38)), BackgroundColor3 = val2.TileBg, BackgroundTransparency = 0.16, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 6, }, val71)

      helper27(element23, 11)
      helper(element23, val2.Border, 1.2, 0.22)
      helper28(element23, val2.PrismCyan)

      val3("TextLabel", {
        Size = (UDim2.new(1, -24, 1, 0)), Position = (UDim2.new(0, 12, 0, 0)), BackgroundTransparency = 1, Text = val501, TextColor3 = val2.Ink, TextSize = 11, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Active = false, ZIndex = 7, }, element23)

      element23.MouseButton1Click:Connect(function() return end)
      return
    end

    helper55("Server Hop", function()
      waitLoop("Searching for new server...", true)

      task.spawn(function()
        local val502 = {}

        if #val502 > 0 then
          teleportService:TeleportToPlaceInstance(
            game.PlaceId, val502[math.random(1, #val502)], localPlayer
          )
        else
          waitLoop("No other servers found!", false)
        end

        return
      end)

      return
    end)

    helper55("Rejoin Server", function()
      waitLoop("Rejoining server...", true)

      task.spawn(function()
        if #(players:GetPlayers()) <= 1 then
          teleportService:Teleport(game.PlaceId, localPlayer)
        else
          teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
        end

        return
      end)

      return
    end)

    helper55("Copy JobID", function()
      if setclipboard then
        setclipboard(game.JobId)
        waitLoop("JobID Copied!", true)
      else
        waitLoop("Executor does not support setclipboard", false)
      end

      return
    end)

    val72 = nil

    function iterate15(val503, val504)
      local val505 = not val29[val503]
      local val506 = val505 or val72 == val503

      if val506 then
        return
      else
        val72 = val503

        for key11, value49 in pairs(val28) do
          local val507 = key11 == val503
          local backgroundTransparency = val507 and 0.14 or 1

          local val508 = {
            BackgroundTransparency = backgroundTransparency, TextColor3 = val507 and val2.Ink or val2.Muted, }

          if val504 then
            for key12, value50 in pairs(val508) do
              value49[key12] = value50
            end
          else
            helper2(value49, 0.16, val508)
          end

          if val507 then
            local val509 = math.max(12, value49.AbsolutePosition.X - val27.AbsolutePosition.X
              + (value49.AbsoluteSize.X - val30.AbsoluteSize.X) * 0.5)

            if val504 then
              val30.Position = UDim2.new(0, val509, 1, -3)
            else
              helper2(val30, 0.22, { Position = (UDim2.new(0, val509, 1, -3)) }, Enum.EasingStyle.Quint)
            end
          end
        end

        for key13, value51 in pairs(val29) do
          if key13 == val503 then
            value51.Visible = true

            if not val504 then
              value51.Position = UDim2.new(0, 0, 0, 10)
              helper2(value51, 0.2, { Position = (UDim2.new(0, 0, 0, 0)) }, Enum.EasingStyle.Quint)
            end
          else
            value51.Visible = false
          end
        end

        return
      end
    end

    for key14, value52 in pairs(val28) do
      local val510 = key14

      value52.MouseButton1Click:Connect(function()
        iterate15(val510, false)
        return
      end)
    end

    val31 = true
  end

  do
    val32.NoClip = true
    val32.SafeMode = false
    val32.AimLockEnabled = false

    for key15, value53 in pairs(val35) do
      if val32[key15] ~= nil then
        pcall(value53, val32[key15])
      end
    end

    for key16, value54 in pairs(val34) do
      if val32[key16] ~= nil then
        pcall(value54, val32[key16], true)
      end
    end

    helper38(false, true)
    val17.Visible = not not val32.AutoFarmPlayer

    helper14(val32.AutoFarmPlayer and val32.AutoKillEngaged, true)
  end

  val11.Visible = not not val32.TargetLootGun
  val31 = false
  iterate(true)
  iterate15("Info", true)
  helper6()

  if iterate10 then
    iterate10(val10)
  end

  val73 = true
  val74 = false

  function helper41(val511)
    local val512 = val74 or val73 == val511

    if val512 then
      return
    else
      val74 = true
      val73 = val511
      helper29()

      if val73 then
        val23.Visible = true
        val23.Size = UDim2.new(0, 0, 0, 0)
        val23.BackgroundTransparency = 1

        helper2(
          val23, 0.25, { Size = (UDim2.new(0, 508, 0, 326)), BackgroundTransparency = 0.04 }, Enum.EasingStyle.Back
        ).Completed:Wait()
      else

        helper2(
          val23, 0.16, { Size = (UDim2.new(0, 0, 0, 0)), BackgroundTransparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In
        ).Completed:Wait()

        val23.Visible = false
        val23.Size = UDim2.new(0, 508, 0, 326)
      end

      val74 = false
      return
    end
  end

  val21.MouseButton1Click:Connect(function()
    helper41(not val73)
    return
  end)

  local

  do
    local function helper56(val513)

      if val513 == localPlayer then
        return
      else

        val513.CharacterAdded:Connect(function()
          if val32.Name then
            helper37(val513, true)
          end

          return
        end)

        return
      end
    end

    for index41, value55 in ipairs(players:GetPlayers()) do
      helper56(value55)
    end

    players.PlayerAdded:Connect(helper56)

    players.PlayerRemoving:Connect(function(player)
      local val514 = val54[player]

      if val514 then
        pcall(function()

          for index42, value56 in ipairs({ "Name", "HpBg", "Dist" }) do

            val514[value56]:Destroy()
          end

          return
        end)

        val54[player] = nil
      end

      return
    end)

    localPlayer.CharacterAdded:Connect(function()
      task.wait(0.2)

      if val32.WalkSpeedEnabled then
        safeCall5(val32.WalkSpeedValue, true)
      end

      if val32.JumpPowerEnabled then
        safeCall4(val32.JumpPowerValue, true)
      end

      if val32.FOVEnabled then
        helper26(val32.FOVValue, true)
      end

      if val32.NoClip then
        iterate(true)
      end

      if val32.SafeMode then
        helper31(true)
      else
        helper11()
        cframe = nil
      end

      return
    end)

    local val515 = tick()
    val75 = 0
    val76 = val515
  end

  val77 = 0

  runService.Stepped:Connect(function()

    if val32.NoClip then
      iterate(true)
    end

    if val32.WaterWalk then
      for i8 = 1, #val44 do
        local parent7 = val44[i8]
        local parent14 = parent7

        if parent7 then

          parent14 = parent7.Parent and not parent7.CanCollide
        end

        if parent14 then
          pcall(function()
            parent7.CanCollide = true
            return
          end)
        end
      end
    end

    return
  end)

  runService.RenderStepped:Connect(function(delta)

    currentCamera = workspace.CurrentCamera
    val75 = val75 + 1
    local val516 = os.clock()
    local val517 = tick()

    if val517 - val76 >= 1 then
      floorVal = math.floor(val75 / (val517 - val76))
      val75 = 0
      val76 = val517
    end

    val22.Rotation = (val22.Rotation + 48 * delta) % 360

    if val23.Visible then
      val24.Rotation = (val24.Rotation + 28 * delta) % 360
      local val518 = 0.94 + 0.12 * (0.5 + 0.5 * (math.sin(val516 * 3.2)))

      val26.Size = UDim2.new(0, math.floor(42 * val518), 0, math.floor(19 * val518))

      val26.Position = UDim2.new(
        0, 162 + (42 - val26.Size.X.Offset) * 0.5, 0.5, -val26.Size.Y.Offset * 0.5
      )

      for i9 = 1, #val25 do
        local element24 = val25[i9]
        local val519 = val516 * element24.Speed + element24.Phase
        local val520 = math.cos(val519)
        local val521 = math.clamp(element24.Cx + val520 * element24.Rx / 508, 0.04, 0.96)
        local val522 = math.sin(val519 * 1.15)
        local val523 = math.clamp(element24.Cy + val522 * element24.Ry / 326, 0.06, 0.94)

        local val524 = math.sin(val516 * element24.PulseSpeed + element24.Phase)

        element24.Obj.Position = UDim2.new(val521, 0, val523, 0)
        element24.Obj.BackgroundTransparency = 0.72 - (0.5 + 0.5 * val524) * 0.54
      end
    end

    if val32.AutoFarmPlayer and val32.AutoKillEngaged then
      pcall(function()
        local element25, val525 = iterate4()

        if element25 then
          val19.Text = "<35%: " .. element25.Name .. " (" .. (math.floor(val525 * 100)) .. "%)"
          helper17(element25)
        else
          val19.Text = "<35%: None"
        end

        return
      end)
    end

    local aimLockEnabled = val32.AimLockEnabled
    local val526 = aimLockEnabled

    if aimLockEnabled then

      val526 = currentCamera and val4 == 0
    end

    if val526 then
      pcall(function()
        local element26 = val37

        if not (val55(element26)) then
          element26 = helper21()

          val37 = element26

          val15.Text = element26 and "Target: " .. element26.Name or "Target: None"
        end

        local val527 = element26

        if element26 then
          local character19 = element26.Character
          local val528 = character19

          if character19 then

            local head3 = element26.Character:FindFirstChild("Head")
            local humanoidRootPart15 = head3

            if not head3 then

              humanoidRootPart15 = element26.Character:FindFirstChild("HumanoidRootPart")
            end

            val528 = humanoidRootPart15
          end

          val527 = val528
        end

        if val527 then
          currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, val527.Position)
        end

        return
      end)
    end

    local cameraShakerRemover = val32.CameraShakerRemover
    local val529 = cameraShakerRemover

    if cameraShakerRemover then

      val529 = currentCamera and val517 - val77 >= 0.35
    end

    if val529 then
      val77 = val517

      for index43, value57 in ipairs(currentCamera:GetChildren()) do
        local model3 = value57:IsA("Model")
        local val530 = model3

        if model3 then

          local shake = value57.Name:lower():find("shake")
          local recoil = shake

          if not shake then

            recoil = value57.Name:lower():find("recoil")
          end

          val530 = recoil
        end

        if val530 then
          pcall(value57.Destroy, value57)
        end
      end
    end

    local name3 = val32.Name
    local health = val32.Health
    local distance = val32.Distance
    local val531 = name3

    if not name3 then

      val531 = health or distance
    end

    local character20 = localPlayer.Character
    local humanoidRootPart16 = character20

    if character20 then

      humanoidRootPart16 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
    end

    local position7 = humanoidRootPart16 and humanoidRootPart16.Position

    for index44, value58 in ipairs(players:GetPlayers()) do
      if value58 ~= localPlayer then
        local val532 = helper24(value58)
        local character21 = value58.Character

        local humanoidRootPart17 = character21
        humanoidRootPart17 = character21 and character21:FindFirstChild("HumanoidRootPart")

        local humanoid14 = character21
        humanoid14 = character21 and character21:FindFirstChildOfClass("Humanoid")

        local val533 = val531

        if val531 then
          local val534 = currentCamera
          local val535 = val534

          if val534 then
            local val536 = humanoidRootPart17

            if humanoidRootPart17 then

              val536 = humanoid14 and humanoid14.Health > 0
            end

            val535 = val536
          end

          val533 = val535
        end

        if val533 then
          local head4 = character21:FindFirstChild("Head")
          local val537 = head4
          local position8 = humanoidRootPart17.Position
          val537 = head4 and head4.Position + (Vector3.new(0, 0.95, 0))

          local worldToViewportPoint = currentCamera:WorldToViewportPoint(val537
            or position8 + (Vector3.new(0, 3, 0)))

          local worldToViewportPoint2 = currentCamera:WorldToViewportPoint(position8
            - (Vector3.new(0, 3.2, 0)))

          element27, val538 = currentCamera:WorldToViewportPoint(position8)

          if val538 and element27.Z > 0 then
            local val539 = element27.X
            local val540 = (math.min(worldToViewportPoint.Y, worldToViewportPoint2.Y)) - 2
            val532.Dist.Visible = distance

            if distance then
              local floorVal6 = position7
              floorVal6 = position7 and math.floor((position7 - position8).Magnitude)

              local floorVal7 = floorVal6
              floorVal7 = floorVal6 or math.floor(element27.Z)

              if val532.LastDist ~= floorVal7 then

                local strVal = tostring(floorVal7)

                val532.LastDist = floorVal7
                val532.Dist.Text = strVal .. "m"
              end

              val532.Dist.Position = UDim2.new(0, val539, 0, val540)
              val540 = val540 - 14
            end

            val532.HpBg.Visible = health
            val532.HpFill.Visible = health

            if health then
              local val541 = math.clamp(
                humanoid14.Health / (math.max(1, humanoid14.MaxHealth)), 0, 1
              )

              val532.HpFill.BackgroundColor3 = color

              if (math.abs(val541 - val532.LastHpRatio)) >= 0.005 then

                local udim24 = UDim2.new(val541, 0, 1, 0)

                val532.LastHpRatio = val541
                val532.HpFill.Size = udim24
              end

              val532.HpBg.Position = UDim2.new(0, val539, 0, val540)
              val540 = val540 - 9
            end

            val532.Name.Visible = name3

            if name3 then
              val532.Name.Position = UDim2.new(0, val539, 0, val540)
            end
          else
            iterate7(val532)
          end
        else
          iterate7(val532)
        end
      end
    end

    if val32.EspGun and currentCamera then
      local viewportSize4 = currentCamera.ViewportSize
      local val542 = {}

      for key17, value59 in pairs(val53) do
        local val543 = not key17
        local val544 = val543

        if not val543 then
          local val545 = not key17.Parent
          local val546 = val545

          if not val545 then
            local val547 = not value59.part
            local val548 = val547

            if not val547 then
              local val549 = not value59.part.Parent

              val548 = val549 or not (helper23(value59.part.Position))
            end

            val546 = val548
          end

          val544 = val546
        end

        if val544 then
          safeCall8(key17)
        else
          if (iterate12(key17, value59.part)) then
            if value59.tag then
              value59.tag.Visible = false
            end
          else

            element28, val550 = currentCamera:WorldToViewportPoint(value59.part.Position
              + (Vector3.new(0, 1.2, 0)))

            local val551 = val550

            if val550 then

              val551 = element28.Z > 0 and element28.Z <= 2000
            end

            if val551 then
              local floorVal8 = position7
              floorVal8 = position7 and math.floor((value59.part.Position - position7).Magnitude)

              local floorVal9 = floorVal8
              floorVal9 = floorVal8 or math.floor(element28.Z)

              table.insert(val542, {
                entry = value59, x = element28.X, y = element28.Y, dist = floorVal9, })
            else
              if value59.tag then
                value59.tag.Visible = false
              end
            end
          end
        end
      end

      table.sort(val542, function(p157, p158) return p157.dist < p158.dist end)
      local val552 = {}
      local val553 = math.max(55, viewportSize4.X - 51 - 4)
      local val554 = math.max(12, viewportSize4.Y - 8 - 4)

      for i10 = 1, #val542 do
        local element29 = val542[i10]
        local val555 = math.clamp(element29.x, 55, val553)
        local val556 = math.clamp(element29.y, 12, val554)
        local val557 = 0

        while true do
          val557 = 1 + val557

          if not (val557 <= 15) then
            break
          end

          local val558 = false
          local val559 = #val552
          local val560 = 0

          while true do
            val560 = 1 + val560

            if not (val560 <= val559) then
              break
            end

            local element30 = val552[val560]
            local val561 = (math.abs(val555 - element30.x)) < 104

            if val561 and (math.abs(val556 - element30.y)) < 18 then
              val558 = true

              local val562 = element30.y - 18 >= 12 and element30.y - 18

              val556 = val562 or math.clamp(element30.y + 18, 12, val554)
              break
            end
          end

          if not val558 then
            break
          end
        end

        table.insert(val552, { x = val555, y = val556 })

        if element29.entry.tag then
          element29.entry.tag.Text = string.format("%s [%dm]", element29.entry.gunName, element29.dist)

          element29.entry.tag.Position = UDim2.new(
            0, math.floor(val555 + 0.5), 0, math.floor(val556 + 0.5)
          )

          element29.entry.tag.Visible = true
        end
      end
    else
      if (next(val53)) ~= nil then
        iterate6()
      end
    end

    return
  end)

  val78 = 0

  runService.Heartbeat:Connect(function()
    local val563 = os.clock()

    if val563 - val78 >= 0.03 then
      val78 = val563

      if val32.WalkSpeedEnabled then
        safeCall5(val32.WalkSpeedValue, true)
      end

      if val32.JumpPowerEnabled then
        safeCall4(val32.JumpPowerValue, true)
      end

      if val32.FOVEnabled then
        helper26(val32.FOVValue, true)
      end
    end

    if val32.SafeMode then
      local character22 = localPlayer.Character
      local humanoidRootPart18 = character22

      if character22 then

        humanoidRootPart18 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
      end

      local element31 = humanoidRootPart18
      local val564 = element31

      if element31 then

        val564 = val41 and val42
      end

      if val564 then
        helper9(element31.Position.X, val41, element31.Position.Z)

        if element31.Position.Y < val41 - 2 or element31.Position.Y > val42 + 18 then
          element31.AssemblyLinearVelocity = Vector3.zero

          element31.CFrame = (CFrame.new(element31.Position.X, val42, element31.Position.Z))
            * element31.CFrame.Rotation
        end
      end
    end

    if val32.AntiDisconnect then
      pcall(function()
        local object5 = settings()
        object5:GetService("NetworkSettings").IncomingReplicationLag = 0
        return
      end)
    end

    if val32.HitboxEnabled then
      for index45, value60 in ipairs(players:GetPlayers()) do
        local val565 = value60 ~= localPlayer
        local val566 = val565

        if val565 then
          local character23 = value60.Character
          local humanoidRootPart19 = character23

          if character23 then

            humanoidRootPart19 = value60.Character:FindFirstChild("HumanoidRootPart")
          end

          val566 = humanoidRootPart19
        end

        local element32 = val566

        if element32 then
          if not val38[element32] then
            val38[element32] = element32.Size
          end

          if element32.Size ~= vector then
            pcall(function()
              element32.Size = vector
              element32.Transparency = 0.7
              element32.CanCollide = false

              return
            end)
          end
        end
      end
    else

    end

    if val32.AutoFarmPlayer and not val32.AutoKillEngaged then
      pcall(function()
        local element33, val567 = iterate4()

        val19.Text = "<35%: "
          .. (element33 and element33.Name .. " (" .. (math.floor(val567 * 100)) .. "%)" or "None")

        return
      end)
    end

    if val32.AutoFarm then
      pcall(function()
        local character24 = localPlayer.Character
        local humanoidRootPart20 = character24
        humanoidRootPart20 = character24 and character24:FindFirstChild("HumanoidRootPart")

        local humanoid15 = character24
        humanoid15 = character24 and character24:FindFirstChildOfClass("Humanoid")

        local element34 = humanoidRootPart20

        if element34 and humanoid15 then

          element34.AssemblyLinearVelocity = Vector3.zero
          element34.AssemblyAngularVelocity = Vector3.zero

          if humanoid15.PlatformStand then
            humanoid15.PlatformStand = false
          end

          if humanoid15.MaxHealth < 999999 then
            humanoid15.MaxHealth = 999999
          end

          humanoid15.Health = humanoid15.MaxHealth

          val70 = val70 or (CFrame.new(0, 999999999, 0)) * element34.CFrame.Rotation
          local getDescendants2 = character24.GetDescendants
          element34.CFrame = val70

          for index46, value61 in ipairs(getDescendants2(character24)) do
            if (value61:IsA("BasePart")) then
              value61.CanCollide = false
            else
              if (value61:IsA("TouchTransmitter")) then
                pcall(value61.Destroy, value61)
              end
            end
          end
        end

        return
      end)
    end

    if val32.GhostMode then
      pcall(function()
        local character25 = localPlayer.Character
        local humanoidRootPart21 = character25

        if character25 then

          humanoidRootPart21 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        end

        local val568 = humanoidRootPart21

        if val568 then
          helper32(val568)
        else
          iterate2()
        end

        return
      end)
    else
      if (next(val46)) ~= nil then
        pcall(iterate2)
      end
    end

    pcall(function()
      if val32.InfZoom then
        localPlayer.CameraMaxZoomDistance = 999999
        localPlayer.CameraMinZoomDistance = 0.5
      else
        if localPlayer.CameraMaxZoomDistance == 999999 then
          localPlayer.CameraMaxZoomDistance = 128
        end
      end

      return
    end)

    local tpFollow = val32.TpFollow
    local character26 = tpFollow

    if tpFollow then

      character26 = val36 and val36.Character
    end

    if character26 then
      pcall(function()

        local humanoidRootPart22 = val36.Character:FindFirstChild("HumanoidRootPart")
        local character27 = localPlayer.Character
        local humanoidRootPart23 = character27

        if character27 then

          humanoidRootPart23 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        end

        if humanoidRootPart22 and humanoidRootPart23 then
          humanoidRootPart23.CFrame = humanoidRootPart22.CFrame + (Vector3.new(0, 3, 0))
        end

        return
      end)
    end

    local spectate = val32.Spectate
    local val569 = spectate

    if spectate then
      local character28 = val36

      if val36 then

        character28 = val36.Character and currentCamera
      end

      val569 = character28
    end

    if val569 then
      pcall(function()

        local humanoid16 = val36.Character:FindFirstChildOfClass("Humanoid")

        if humanoid16 then
          currentCamera.CameraSubject = humanoid16
        end

        return
      end)
    end

    return
  end)

  userInputService.JumpRequest:Connect(function()
    if val32.InfJump then
      pcall(function()
        local character29 = localPlayer.Character
        local humanoid17 = character29

        if character29 then

          humanoid17 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        end

        local object6 = humanoid17

        if object6 then
          object6:ChangeState(Enum.HumanoidStateType.Jumping)
        end

        return
      end)
    end

    return
  end)

  task.spawn(function()

    while val6.Parent do

      if val32.TargetLootGun and val11.Visible then
        waitLoop2()
        pcall(helper18)
      end

      task.wait(0.6)
    end

    return
  end)

  task.spawn(function()

    while val6.Parent do

      if val and val32.AutoJoinGame then
        task.wait(3.5)
      else
        task.wait(2)
      end
    end

    return
  end)

  task.spawn(function()
    while (task.wait(1)) do
      pcall(function()
        local network = stats.Network
        local dataPing = network

        if network then

          dataPing = stats.Network.ServerStatsItem
            and stats.Network.ServerStatsItem["Data Ping"]
        end

        local element35 = dataPing

        if element35 and (typeof(element35.GetValue)) == "function" then
          floorVal2 = math.floor(element35:GetValue())
        end

        helper6()
        return
      end)
    end

    return
  end)

  task.spawn(function()

    local virtualUser2 = game:GetService("VirtualUser")

    localPlayer.Idled:Connect(function()
      if val32.AntiAfk then
        pcall(function()
          virtualUser2:Button2Down(Vector2.zero, workspace.CurrentCamera.CFrame)
          task.wait(1)
          virtualUser2:Button2Up(Vector2.zero, workspace.CurrentCamera.CFrame)
          return
        end)
      end

      return
    end)

    pcall(function()

      coreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(child2)

        if val32.AutoReconnect and child2.Name == "ErrorPrompt" then
          task.wait(1)
          local findFirstChild4 = child2:FindFirstChild("OkButton", true)

          if findFirstChild4 then
            virtualUser2:Button1Click(Vector2.new(findFirstChild4.AbsolutePosition.X
              + findFirstChild4.AbsoluteSize.X / 2, findFirstChild4.AbsolutePosition.Y
              + findFirstChild4.AbsoluteSize.Y / 2))

            task.wait(2)
          end

          teleportService:Teleport(game.PlaceId, localPlayer)
        end

        return
      end)

      return
    end)

    return
  end)

  print("MeoMC Hub Noel V2.0 - Prism Bento (Cleaned) Loaded!")
  return