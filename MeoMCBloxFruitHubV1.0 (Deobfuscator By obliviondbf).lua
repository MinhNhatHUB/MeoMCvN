-- Deobfuscated by gg/obliviondbf (Prometheus)
do
	players = game:GetService("Players")
	runService = game:GetService("RunService")
	workspace = game:GetService("Workspace")
	replicatedStorage = game:GetService("ReplicatedStorage")
	virtualUser = game:GetService("VirtualUser")
	game:GetService("VirtualInputManager")
end

stats = game:GetService("Stats")

userInputService = game:GetService("UserInputService")

game:GetService("HttpService")

local L_1_ = game:GetService("CoreGui")
localPlayer = players.LocalPlayer

local L_2_ = localPlayer:WaitForChild("PlayerGui")

local function L_3_func(L_100_arg0)
	local L_101_ = not (pcall(function()
		L_100_arg0.Parent = L_1_
		return
	end))
	if L_101_ or not L_100_arg0.Parent then
		L_100_arg0.Parent = L_2_
	end
	return
end

for L_102_forvar0, L_103_forvar1 in ipairs({
	"MeoMC_Hub_UI",
	"MeoMC_Hub_Toast"
}) do
	local L_104_ = L_103_forvar1
	for L_105_forvar0, L_106_forvar1 in ipairs({
		L_1_,
		L_2_
	}) do
		local L_107_ = L_106_forvar1
		pcall(function()
			local L_108_ = L_107_:FindFirstChild(L_104_)
			if L_108_ then
				L_108_:Destroy()
			end
			return
		end)
	end
end

local L_4_ = Color3.fromRGB(10, 11, 14)
local L_5_ = Color3.fromRGB(20, 22, 27)
local L_6_ = Color3.fromRGB(24, 26, 32)
local L_7_ = Color3.fromRGB(34, 37, 45)
local L_8_ = Color3.fromRGB(12, 13, 16)
local L_9_ = Color3.fromRGB(64, 70, 84)
local L_10_ = Color3.fromRGB(125, 236, 252)
local L_11_ = Color3.fromRGB(34, 211, 238)
local L_12_ = Color3.fromRGB(52, 211, 153)
local L_13_ = Color3.fromRGB(248, 113, 113)
local L_14_ = Color3.fromRGB(58, 63, 75)
local L_15_ = Color3.fromRGB(244, 246, 250)
local L_16_ = Color3.fromRGB(156, 163, 175)

local function L_17_func(L_109_arg0, L_110_arg1, L_111_arg2, L_112_arg3, L_113_arg4, L_114_arg5, L_115_arg6)
	local L_116_ = Instance.new(L_109_arg0)
	if (L_116_:IsA("GuiObject")) then
		local L_118_ = L_116_:IsA("GuiButton")
		local L_119_ = L_118_
		if not L_118_ then
			local L_120_ = L_116_:IsA("ScrollingFrame")
			local L_121_ = L_120_
			if not L_120_ then
				L_121_ = L_116_:IsA("TextBox")
			end
			L_119_ = L_121_
		end
		if L_119_ then
			L_116_.Active = true
		else
			L_116_.Active = false
		end
	end
	local L_117_ = pairs
	for L_122_forvar0, L_123_forvar1 in L_117_(L_110_arg1 or {}) do
		local L_124_ = L_122_forvar0
		local L_125_ = L_123_forvar1
		pcall(function()
			L_116_[L_124_] = L_125_
			return
		end)
	end
	if L_112_arg3 then
		local L_126_ = Instance.new("UICorner")
		L_126_.CornerRadius = UDim.new(0, L_112_arg3)
		L_126_.Parent = L_116_
	end
	if L_113_arg4 then
		local L_127_ = Instance.new("UIStroke")
		L_127_.Color = L_113_arg4
		L_127_.Thickness = L_114_arg5 or 1
		L_127_.Transparency = L_115_arg6 or 0.35
		L_127_.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		L_127_.Parent = L_116_
	end
	if L_111_arg2 then
		L_116_.Parent = L_111_arg2
	end
	return L_116_
end

val = {
	Void = L_4_,
	PanelAlt = L_5_,
	Surface = L_6_,
	SurfaceHi = L_7_,
	Well = L_8_,
	Line = L_9_,
	Ice = L_10_,
	Cyan = L_11_,
	Mint = L_12_,
	Coral = L_13_,
	Off = L_14_,
	Text = L_15_,
	Muted = L_16_,
}

local function L_18_func(L_128_arg0)
	local L_129_ = L_128_arg0.UserInputType == Enum.UserInputType.MouseButton1
	return L_129_ or L_128_arg0.UserInputType == Enum.UserInputType.Touch
end

local function L_19_func(L_130_arg0)
	local L_131_ = L_130_arg0.UserInputType == Enum.UserInputType.MouseButton1
	return L_131_ or L_130_arg0.UserInputType == Enum.UserInputType.Touch
end

local function L_20_func(L_132_arg0)
	local L_133_ = L_132_arg0.UserInputType == Enum.UserInputType.MouseMovement
	return L_133_ or L_132_arg0.UserInputType == Enum.UserInputType.Touch
end

local function L_21_func(L_134_arg0, L_135_arg1)
	return L_17_func("TextLabel", L_135_arg1, L_134_arg0)
end

local function L_22_func(L_136_arg0)
	local L_137_
	if L_136_arg0 and (typeof(L_136_arg0.Position)) == "Vector3" then
		local L_138_ = L_136_arg0.Position
		local L_139_ = (math.abs(L_138_.X)) > 0
		if L_139_ or (math.abs(L_138_.Y)) > 0 then
			return Vector2.new(L_138_.X, L_138_.Y)
		else
			::L7253860::
			L_137_ = userInputService
			return userInputService:GetMouseLocation()
		end
	else
		goto L7253860
	end
end
val2 = {
	mode = nil,
	target = nil,
	input = nil,
	startPos = nil,
	originScreen = nil,
	moved = false,
	lastDragEnd = 0,
	onMove = nil,
	onFinish = nil,
	scrollFrame = nil,
}

local function L_23_func()
	val3 = false
	if val2.scrollFrame and val2.scrollFrame.Parent then
		val2.scrollFrame.ScrollingEnabled = true
	end
	return
end
val3 = false

local function L_24_func()
	local L_140_ = val2.mode
	if not L_140_ then
		L_23_func()
		return
	else
		local L_141_ = val2.scrollFrame
		val2.mode = nil
		val2.target = nil
		val2.input = nil
		val2.startPos = nil
		val2.originScreen = nil
		val2.moved = false
		val2.onMove = nil
		val2.onFinish = nil
		val2.scrollFrame = nil
		if L_140_ == "float" and val2.moved then
			val2.lastDragEnd = os.clock()
		else
			if L_140_ == "slider" then
				val3 = false
				if L_141_ and L_141_.Parent then
					L_141_.ScrollingEnabled = true
				end
			end
		end
		return
	end
end

do
	userInputService.InputChanged:Connect(function(L_143_arg0)
		if not val2.mode then
			return
		else
			if val2.input and L_143_arg0.UserInputType == val2.input.UserInputType then
				::L899481::
				val57 = L_22_func(L_143_arg0)
				val58 = val57 - val2.originScreen
				val59 = val2.mode == "float"
				startPos = val59
				if val59 then
					startPos = val2.target and val2.startPos
				end
				if startPos then
					if val58.Magnitude > 7 then
						val2.moved = true
					end
					if val2.moved then
						val2.target.Position = UDim2.new(
              val2.startPos.X.Scale, val2.startPos.X.Offset + val58.X, val2.startPos.Y.Scale, val2.startPos.Y.Offset + val58.Y)
					end
				else
					if val2.mode == "slider" and val2.onMove then
						val2.onMove(val57.X)
					end
				end
				return
			else
				if not (L_20_func(L_143_arg0)) then
					return
				else
					goto L899481
				end
			end
		end
	end)
	local function L_142_func(L_144_arg0)
		if not val2.mode then
			L_23_func()
			return
		else
			local L_145_ = not L_144_arg0
			if L_145_ or L_18_func(L_144_arg0) then
				L_24_func()
			end
			return
		end
	end
	userInputService.InputEnded:Connect(L_142_func)
	userInputService.TouchEnded:Connect(L_142_func)
	userInputService.WindowFocusReleased:Connect(function()
		L_24_func()
		L_23_func()
		return
	end)
end

local function L_25_func()
	local L_146_ = localPlayer.DisplayName
	local L_147_ = (typeof(L_146_)) == "string"
	return L_147_ and L_146_ ~= "" and L_146_ or localPlayer.Name
end

local function L_26_func(L_148_arg0)
	local L_149_ = L_148_arg0
	L_149_ = tostring(L_149_ or "")
	local L_150_ = {
		pcall(function()
			return utf8.len(L_149_)
		end)
	}
	local L_151_ = L_150_[2]
	local L_152_ = not L_150_[1]
	local L_153_ = L_152_
	if not L_152_ then
		L_153_ = (typeof(L_151_)) ~= "number" or L_151_ <= 0
	end
	if L_153_ then
		L_151_ = # L_149_
	end
	return string.rep("â¢", math.clamp(L_151_, 5, 10))
end

val4 = {
	HideName = false,
	TweenSpeed = 350,
	FarmDistance = 20,
	InstantTeleportation = true,
	InstantTpDistance = 120,
	SetWalkSpeed = false,
	WalkSpeedValue = 16,
	SetJump = false,
	JumpValue = 50,
	FastAttackDelay = 0.05,
	FastAttack = false,
	AttackMob = false,
	AttackPlayer = false,
	NoClip = false,
	AutoHaki = false,
	AutoKen = false,
	AutoTurnOnV4 = false,
	AutoSpawnKatakuri = false,
	AutoKillKatakuri = false,
	AutoKillRipIndra = false,
	AutoKillDarkbeard = false,
	AutoPirateRaid = false,
	AutoFactory = false,
	KillAfterTrial = false,
	AutoStoreFruit = false,
	AutoDodgeSkill = true,
}

vector = Vector3.new(-2128, 70, -12399)
vector2 = Vector3.new(-5107, 315, -2969)
vector3 = Vector3.new(3747, 15, -3457)
vector4 = Vector3.new(-5548, 314, -2970)
vector5 = Vector3.new(429, 212, -430)

val5 = {
	{
		id = "temple_of_time",
		title = "Teleport Great Tree - Temple of Time",
		short = "Temple of Time",
		pos = (Vector3.new(3032, 2281, -7324)),
	},
	{
		id = "pull",
		title = "Teleport Pull",
		short = "Pull",
		pos = (Vector3.new(28576, 14938, 73)),
	},
	{
		id = "race_shark",
		title = "Teleport Race Shark",
		short = "Race Shark",
		pos = (Vector3.new(28225, 14891, -212)),
	},
	{
		id = "race_cyborg",
		title = "Teleport Race Cyborg",
		short = "Race Cyborg",
		pos = (Vector3.new(28494, 14896, -423)),
	},
	{
		id = "race_rabbit",
		title = "Teleport Race Rabbit",
		short = "Race Rabbit",
		pos = (Vector3.new(29020, 14891, -380)),
	},
	{
		id = "race_human",
		title = "Teleport Race Human",
		short = "Race Human",
		pos = (Vector3.new(29236, 14891, -206)),
	},
	{
		id = "race_angel",
		title = "Teleport Race Angel",
		short = "Race Angel",
		pos = (Vector3.new(28967, 14919, 234)),
	},
	{
		id = "race_ghoul",
		title = "Teleport Race Ghoul",
		short = "Race Ghoul",
		pos = (Vector3.new(28673, 14890, 454)),
	},
	{
		id = "ancient_one",
		title = "Teleport Ancient One",
		short = "Ancient One",
		pos = (Vector3.new(28976, 14890, -114)),
	},
	{
		id = "ancient_clock",
		title = "Teleport Ancient Clock",
		short = "Ancient Clock",
		pos = (Vector3.new(29548, 15069, -88)),
	},
}

val6 = {
	"cake prince",
	"dough king",
	"katakuri"
}
val7 = {
	"rip_indra",
	"rip indra"
}
val8 = {
	"darkbeard",
	"dark beard"
}

val9 = {
	ProximityRange = 75,
	PirateRaidScanRadius = 1400,
	TrialScanRadius = 420,
	TrialHealRoamRadius = 62.4,
	LastGateOpenTry = 0,
	GateOpenCooldown = 2,
	KataGateEntered = false,
	LastGateEnterTry = 0,
	RipIndraCoordDone = false,
	DarkbeardCoordDone = false,
	RaidLoopDone = false,
	RaidLoopAngle = 0,
	RaidLoopRadius = 18,
	TrialArenaAnchor = nil,
	TrialRetreating = false,
	TrialHealSpot = nil,
	LastTrialHealMove = 0,
	DodgeDirSign = 1,
	LastDodgeFlip = 0,
	DodgeUntil = 0,
	LastStoreTry = 0,
	StoreCooldown = 1.5,
	LastV4Try = 0,
	V4Cooldown = 2.5,
	ActiveTpId = nil,
	ClickTpTarget = nil,
	ClickTpLabel = nil,
}

val10 = {}
val11 = {}
val12 = false

local function L_27_func()
	val12 = true
	return
end

local L_28_ = L_17_func("ScreenGui", {
	Name = "MeoMC_Hub_Toast",
	ResetOnSpawn = false,
	DisplayOrder = 1050,
})

L_3_func(L_28_)

local L_29_ = L_17_func("Frame", {
	AnchorPoint = (Vector2.new(1, 1)),
	Size = (UDim2.new(0, 192, 0, 128)),
	Position = (UDim2.new(1, -12, 1, -12)),
	BackgroundTransparency = 1,
	ZIndex = 40,
}, L_28_)

local L_30_ = UDim.new(0, 4)

local function L_31_func()
	val9.RipIndraCoordDone = false
	val9.DodgeUntil = 0
	val9.DodgeDirSign = 1
	val9.LastDodgeFlip = 0
	return
end

L_17_func("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	Padding = L_30_,
}, L_29_)

local function L_32_func()
	val9.DarkbeardCoordDone = false
	val9.DodgeUntil = 0
	val9.DodgeDirSign = 1
	val9.LastDodgeFlip = 0
	return
end

local L_33_ = {}

local function L_34_func(L_154_arg0, L_155_arg1)
	local L_156_ = L_155_arg1 and val.Mint or val.Coral
	local L_157_ = L_17_func("Frame", {
		Size = (UDim2.new(0, 182, 0, 22)),
		BackgroundColor3 = val.PanelAlt,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 41,
	}, L_29_, 7, L_156_, 0.75, 0.3)
	L_17_func("Frame", {
		Size = (UDim2.new(0, 2.5, 1, -8)),
		Position = (UDim2.new(0, 5, 0, 4)),
		BackgroundColor3 = L_156_,
		BorderSizePixel = 0,
		ZIndex = 42,
	}, L_157_, 999)
	local L_158_ = UDim2.new(0, 25, 0, 13)
	local L_159_ = UDim2.new(1, -30, 0.5, NaN)
	local L_160_ = L_155_arg1
	L_160_ = L_155_arg1 and Color3.fromRGB(16, 56, 46)
	local L_161_ = L_160_
	L_161_ = L_160_ or Color3.fromRGB(58, 22, 28)
	local L_162_ = L_17_func("Frame", {
		Size = L_158_,
		Position = L_159_,
		BackgroundColor3 = L_161_,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 42,
	}, L_157_, 5, L_156_, 0.65, 0.35)
	local L_163_ = UDim2.new(1, 0, 1, 0)
	local L_164_ = L_155_arg1 and "ON" or "OFF"
	L_21_func(L_162_, {
		Size = L_163_,
		BackgroundTransparency = 1,
		Text = L_164_,
		TextColor3 = L_156_,
		TextSize = 6.4,
		Font = Enum.Font.GothamBlack,
		ZIndex = 43,
	})
	L_21_func(L_157_, {
		Size = (UDim2.new(1, -44, 1, 0)),
		Position = (UDim2.new(0, 12, 0, 0)),
		BackgroundTransparency = 1,
		Text = (tostring(L_154_arg0)),
		TextColor3 = val.Text,
		TextSize = 7.4,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 42,
	})
	table.insert(L_33_, L_157_)
	while # L_33_ > 4 do
		local L_165_ = table.remove(L_33_, 1)
	end
	task.delay(1.8, function()
		local L_166_ = not L_157_
		if L_166_ or not L_157_.Parent then
			return
		else
			local L_167_ = table.find(L_33_, L_157_)
			if L_167_ then
				table.remove(L_33_, L_167_)
			end
			pcall(function()
				L_157_:Destroy()
				return
			end)
			return
		end
	end)
	return
end

local function L_35_func()
	val9.RaidLoopDone = false
	val9.RaidLoopAngle = 0
	return
end

local function L_36_func(L_168_arg0)
	val9.TrialRetreating = false
	val9.TrialHealSpot = nil
	val9.LastTrialHealMove = 0
	val9.DodgeUntil = 0
	val9.DodgeDirSign = 1
	val9.LastDodgeFlip = 0
	local L_169_ = L_168_arg0 and L_168_arg0.Position
	val9.TrialArenaAnchor = L_169_ or nil
	return
end

local function L_37_func(L_170_arg0)
	local L_171_ = val9.ClickTpLabel
	local L_172_ = val9.ActiveTpId ~= nil
	local L_173_ = L_172_ or val9.ClickTpTarget ~= nil
	val9.ActiveTpId = nil
	val9.ClickTpTarget = nil
	val9.ClickTpLabel = nil
	L_27_func()
	local L_174_ = L_170_arg0
	if L_170_arg0 then
		L_174_ = L_173_ and L_171_
	end
	if L_174_ then
		L_34_func("TP: " .. L_171_, false)
	end
	return
end

local function L_38_func()
	val9.KataGateEntered = false
	val9.LastGateEnterTry = 0
	return
end

local function L_39_func(L_175_arg0, L_176_arg1)
	if L_176_arg1 then
		val9.ActiveTpId = L_175_arg0.id
		val9.ClickTpTarget = L_175_arg0.pos
		val9.ClickTpLabel = L_175_arg0.short
		L_27_func()
		L_34_func("TP: " .. L_175_arg0.short, true)
	else
		if val9.ActiveTpId == L_175_arg0.id then
			L_37_func(true)
		else
		end
	end
	return
end

do
	val4.AutoStoreFruit = not not val4.AutoStoreFruit
	val4.NoClip = not not val4.NoClip
	val4.KillAfterTrial = not not val4.KillAfterTrial
	val4.SetWalkSpeed = not not val4.SetWalkSpeed
	val4.SetJump = not not val4.SetJump
	val4.WalkSpeedValue = math.clamp((tonumber(val4.WalkSpeedValue)) or 16, 10, 250)
	val4.JumpValue = math.clamp((tonumber(val4.JumpValue)) or 50, 10, 150)
end

val4.InstantTpDistance = math.clamp((tonumber(val4.InstantTpDistance)) or 120, 1, 120)
local L_40_ = tonumber(val4.TweenSpeed)
local L_41_ = math.clamp(L_40_ or 350, 50, 600)

local function L_42_func(L_177_arg0)
	if not L_177_arg0 then
		return nil
	else
		local L_178_ = tostring(L_177_arg0.Name):gsub("%s*Fruit%s*", ""):gsub("^%s+", ""):gsub("%s+$", "")
		if L_178_ == "" then
			return L_177_arg0.Name
		else
			if (string.find(string.lower(L_178_), "dragon", 1, true)) then
				return "Dragon-Dragon"
			else
				return L_178_ .. "-" .. L_178_
			end
		end
	end
end

val4.TweenSpeed = L_41_

local function L_43_func(L_179_arg0)
	local L_180_ = not L_179_arg0
	if L_180_ or not (L_179_arg0:IsA("Tool")) then
		return false
	else
		local L_181_ = string.lower(L_179_arg0.Name)
		if (string.find(L_181_, "fruit", 1, true)) then
			local L_182_ = L_179_arg0:FindFirstChild("Fruit")
			local L_183_ = L_182_
			if not L_182_ then
				local L_184_ = L_179_arg0:FindFirstChild("EatRemote")
				local L_185_ = L_184_
				if not L_184_ then
					L_185_ = (string.lower(tostring(L_179_arg0.ToolTip or ""))) == "blox fruit"
				end
				L_183_ = L_185_
			end
			if L_183_ then
				return true
			else
				::L8112919::
				return false
			end
		else
			goto L8112919
		end
	end
end

local function L_44_func()
	local L_186_
	if val4.AutoStoreFruit ~= true then
		return
	else
		local L_187_ = os.clock()
		if L_187_ - val9.LastStoreTry < val9.StoreCooldown then
			return
		else
			val9.LastStoreTry = L_187_
			local L_188_ = {}
			local L_189_ = localPlayer:FindFirstChild("Backpack")
			if L_189_ then
				table.insert(L_188_, L_189_)
			end
			if localPlayer.Character then
				table.insert(L_188_, localPlayer.Character)
			end
			local L_190_ = replicatedStorage:FindFirstChild("Remotes")
			L_186_ = L_190_ and L_190_:FindFirstChild("CommF_")
			if not L_186_ then
				return
			else
				for L_191_forvar0, L_192_forvar1 in ipairs(L_188_) do
					for L_193_forvar0, L_194_forvar1 in ipairs(L_192_forvar1:GetChildren()) do
						local L_195_ = L_194_forvar1
						if val4.AutoStoreFruit ~= true then
							return
						else
							if (L_43_func(L_195_)) then
								local L_196_ = L_42_func(L_195_)
								pcall(function()
									if L_196_ then
										L_186_:InvokeServer("StoreFruit", L_196_, L_195_)
									end
									return
								end)
							end
						end
					end
				end
				return
			end
		end
	end
end

val13 = L_17_func("ScreenGui", {
	Name = "MeoMC_Hub_UI",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 1000,
})

L_3_func(val13)
udim5 = UDim2.new(0.5, 0, 0.5, 0)

val14 = L_17_func("Frame", {
	AnchorPoint = (Vector2.new(0.5, 0.5)),
	Size = (UDim2.new(0, 520, 0, 316)),
	Position = udim5,
	BackgroundColor3 = val.Void,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Visible = true,
	ZIndex = 2,
}, val13, 14, val.Line, 1.1, 0.3)

local L_45_

local function L_46_func(L_197_arg0)
	val14.Position = udim5
	L_45_ = L_197_arg0 == true
	val14.Visible = L_45_
	return
end

do
	L_45_ = true
	local L_198_ = 0
	local function L_199_func()
		local L_205_ = os.clock()
		local L_206_ = L_205_ - L_198_ < 0.14
		if L_206_ or L_205_ - val2.lastDragEnd < 0.1 then
			return
		else
			L_198_ = L_205_
			L_46_func(not L_45_)
			return
		end
	end
	local L_200_ = L_17_func("ImageButton", {
		Size = (UDim2.new(0, 44, 0, 44)),
		Position = (UDim2.new(0, 14, 0, 82)),
		BackgroundColor3 = val.PanelAlt,
		BackgroundTransparency = 0.15,
		Image = "rbxassetid://123056268075192",
		ScaleType = Enum.ScaleType.Crop,
		AutoButtonColor = false,
		Active = true,
		Selectable = true,
		BorderSizePixel = 0,
		ZIndex = 120,
	}, val13, 10, val.Ice, 1.2, 0.2)
	local L_201_ = false
	local L_202_ = false
	local L_203_
	L_200_.InputBegan:Connect(function(L_207_arg0)
		if not (L_19_func(L_207_arg0)) then
			return
		else
			if val2.mode and val2.mode ~= "float" then
				L_24_func()
			end
			L_203_ = L_22_func(L_207_arg0)
			L_201_ = false
			L_202_ = false
			val2.mode = "float"
			val2.target = L_200_
			val2.input = L_207_arg0
			val2.startPos = L_200_.Position
			val2.originScreen = L_203_
			val2.moved = false
			return
		end
	end)
	L_200_.InputChanged:Connect(function(L_208_arg0)
		local L_209_ = val2.mode == "float"
		local L_210_ = L_209_
		if L_209_ then
			L_210_ = (L_20_func(L_208_arg0)) and L_203_
		end
		if L_210_ then
			local L_211_ = (L_22_func(L_208_arg0)) - L_203_
			if L_211_.Magnitude > 7 then
				L_201_ = true
				val2.moved = true
			end
			if L_201_ and val2.startPos then
				L_200_.Position = UDim2.new(
          val2.startPos.X.Scale, val2.startPos.X.Offset + L_211_.X, val2.startPos.Y.Scale, val2.startPos.Y.Offset + L_211_.Y)
			end
		end
		return
	end)
	local function L_204_func(L_212_arg0)
		if L_202_ then
			return
		else
			local L_213_ = L_22_func(L_212_arg0)
			local L_214_ = L_203_ and (L_213_ - L_203_).Magnitude
			local L_215_ = not L_201_
			local L_216_ = L_214_ or 0
			local L_217_ = L_215_
			if L_215_ then
				L_217_ = not val2.moved and L_216_ <= 7
			end
			L_203_ = nil
			L_201_ = false
			if L_217_ then
				L_202_ = true
				L_199_func()
			end
			return
		end
	end
	L_200_.InputEnded:Connect(function(L_218_arg0)
		if (L_18_func(L_218_arg0)) then
			L_204_func(L_218_arg0)
		end
		return
	end)
	L_200_.Activated:Connect(function()
		local L_219_ = not L_201_
		local L_220_ = L_219_
		if L_219_ then
			L_220_ = not val2.moved and not L_202_
		end
		if L_220_ then
			L_202_ = true
			L_199_func()
		end
		return
	end)
end

do
	local L_221_ = L_17_func("Frame", {
		Size = (UDim2.new(1, -12, 0, 34)),
		Position = (UDim2.new(0, 6, 0, 6)),
		BackgroundColor3 = val.PanelAlt,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, val14, 9, val.Line, 0.9, 0.4)
	L_21_func(L_221_, {
		Size = (UDim2.new(1, -86, 0, 15)),
		Position = (UDim2.new(0, 8, 0, 3)),
		BackgroundTransparency = 1,
		Text = "MeoMC Hub",
		TextColor3 = val.Text,
		TextSize = 10.5,
		Font = Enum.Font.GothamBlack,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 8,
	})
	L_21_func(L_221_, {
		Size = (UDim2.new(1, -86, 0, 12)),
		Position = (UDim2.new(0, 8, 0, 19)),
		BackgroundTransparency = 1,
		Text = "Blox Fruit  â¢  Tuesday",
		TextColor3 = val.Ice,
		TextSize = 7.5,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 8,
	})
	for L_222_forvar0, L_223_forvar1 in ipairs({
		{
			-58,
			"-",
			val.Text,
			11
		},
		{
			-30,
			"X",
			val.Coral,
			8.5
		}
	}) do
		local L_224_ = L_17_func("TextButton", {
			Size = (UDim2.new(0, 22, 0, 22)),
			Position = (UDim2.new(1, L_223_forvar1[1], 0.5, -11)),
			BackgroundColor3 = val.Well,
			BackgroundTransparency = 0.25,
			Text = L_223_forvar1[2],
			TextColor3 = L_223_forvar1[3],
			TextSize = L_223_forvar1[4],
			Font = Enum.Font.GothamBlack,
			AutoButtonColor = false,
			Active = true,
			BorderSizePixel = 0,
			ZIndex = 16,
		}, L_221_, 5, val.Line, 0.85, 0.4)
		L_224_.MouseButton1Click:Connect(function()
			L_46_func(false)
			return
		end)
		L_224_.TouchTap:Connect(function()
			L_46_func(false)
			return
		end)
	end
	val15 = L_17_func("Frame", {
		Size = (UDim2.new(1, -12, 1, -46)),
		Position = (UDim2.new(0, 6, 0, 44)),
		BackgroundTransparency = 1,
		ZIndex = 4,
	}, val14)
end

local L_47_ = UDim2.new(0, 142, 1, 0)

local function L_48_func(L_225_arg0, L_226_arg1, L_227_arg2)
	local L_228_ = L_225_arg0.hrp.Position
	local L_229_ = os.clock()
	if L_229_ - val9.LastDodgeFlip >= 0.45 then
		val9.LastDodgeFlip = L_229_
		val9.DodgeDirSign = - val9.DodgeDirSign
	end
	local L_230_ = Vector3.new(L_226_arg1.X - L_228_.X, 0, L_226_arg1.Z - L_228_.Z)
	local L_231_ = L_230_.Magnitude > 0.1 and L_230_.Unit
	local L_232_ = L_231_ or Vector3.new(0, 0, 1)
	local L_233_ = Vector3.new(- L_232_.Z, 0, L_232_.X)
	local L_234_ = math.max(L_227_arg2 + 18, 36)
	return L_228_ + (L_232_ * (L_234_ * 0.72) + L_233_ * val9.DodgeDirSign * (L_234_ * 0.68) + (Vector3.new(0, L_227_arg2 + 12, 0)))
end

val16 = L_17_func("Frame", {
	Size = L_47_,
	BackgroundColor3 = val.Surface,
	BackgroundTransparency = 0.32,
	BorderSizePixel = 0,
	ZIndex = 6,
}, val15, 9, val.Line, 0.85, 0.4)

local L_49_ = UDim2.new(1, -14, 0, 14)
local L_50_ = UDim2.new(0, 7, 0, 4)

local function L_51_func(L_235_arg0)
	local L_236_ = not val4.AutoDodgeSkill
	local L_237_ = L_236_
	if not L_236_ then
		L_237_ = not L_235_arg0 or not L_235_arg0.model
	end
	if L_237_ then
		return false
	else
		local L_238_ = L_235_arg0.model
		hum = L_235_arg0.hum
		local L_239_ = L_235_arg0.hrp
		if hum then
			val120, success3 = pcall(function()
				return hum:GetPlayingAnimationTracks()
			end)
			if val120 and (typeof(success3)) == "table" then
				for L_240_forvar0, L_241_forvar1 in ipairs(success3) do
					if L_241_forvar1 and L_241_forvar1.IsPlaying then
						local L_242_ = string.lower(L_241_forvar1.Name or "")
						local L_243_ = string.lower(L_241_forvar1.Animation and L_241_forvar1.Animation.AnimationId or "")
						local L_244_ = string.find(L_242_, "skill", 1, true)
						local L_245_ = L_244_
						if not L_244_ then
							local L_246_ = string.find(L_242_, "attack", 1, true)
							local L_247_ = L_246_
							if not L_246_ then
								local L_248_ = string.find(L_242_, "slash", 1, true)
								local L_249_ = L_248_
								if not L_248_ then
									local L_250_ = string.find(L_242_, "cast", 1, true)
									local L_251_ = L_250_
									if not L_250_ then
										local L_252_ = string.find(L_242_, "ability", 1, true)
										local L_253_ = L_252_
										if not L_252_ then
											local L_254_ = string.find(L_243_, "skill", 1, true)
											L_253_ = L_254_ or string.find(L_243_, "attack", 1, true)
										end
										L_251_ = L_253_
									end
									L_249_ = L_251_
								end
								L_247_ = L_249_
							end
							L_245_ = L_247_
						end
						if L_245_ then
							return true
						else
							::L7181364::
						end
					else
						goto L7181364
					end
				end
				::L1784946::
				::L13114858::
				for L_255_forvar0, L_256_forvar1 in ipairs(L_238_:GetDescendants()) do
					local L_257_ = L_256_forvar1:IsA("ParticleEmitter")
					local L_258_ = L_257_
					if L_257_ then
						L_258_ = L_256_forvar1.Enabled and L_256_forvar1.Rate > 25
					end
					if L_258_ then
						return true
					else
						local L_259_ = L_256_forvar1:IsA("Beam")
						local L_260_ = L_259_
						if not L_259_ then
							local L_261_ = L_256_forvar1:IsA("Trail")
							L_260_ = L_261_ or L_256_forvar1:IsA("Highlight")
						end
						if L_260_ then
							return true
						end
					end
				end
				val118 = workspace
				worldOrigin = workspace:FindFirstChild("_WorldOrigin")
				effects = worldOrigin
				if not worldOrigin then
					effects = workspace:FindFirstChild("Effects")
				end
				val119 = effects
				if effects and L_239_ then
					for L_262_forvar0, L_263_forvar1 in ipairs(effects:GetChildren()) do
						local L_264_ = string.lower(L_263_forvar1.Name)
						local L_265_ = string.find(L_264_, "indra", 1, true)
						local L_266_ = L_265_
						if not L_265_ then
							local L_267_ = string.find(L_264_, "darkbeard", 1, true)
							local L_268_ = L_267_
							if not L_267_ then
								local L_269_ = string.find(L_264_, "slash", 1, true)
								local L_270_ = L_269_
								if not L_269_ then
									local L_271_ = string.find(L_264_, "ring", 1, true)
									L_270_ = L_271_ or string.find(L_264_, "beam", 1, true)
								end
								L_268_ = L_270_
							end
							L_266_ = L_268_
						end
						if L_266_ then
							local L_272_ = (L_263_forvar1:IsA("BasePart")) and L_263_forvar1
							local L_273_ = L_272_
							L_273_ = L_272_ or L_263_forvar1:FindFirstChildWhichIsA("BasePart", true)
							if L_273_ and (L_273_.Position - L_239_.Position).Magnitude <= 85 then
								return true
							else
								::L789029::
							end
						else
							goto L789029
						end
					end
					::L1662884::
					return false
				else
					goto L1662884
				end
			else
				goto L1784946
			end
		else
			goto L13114858
		end
	end
end

local function L_52_func()
	if not val4.AutoSpawnKatakuri then
		return
	else
		local L_274_ = os.clock()
		if L_274_ - val9.LastGateOpenTry < val9.GateOpenCooldown then
			return
		else
			val9.LastGateOpenTry = L_274_
			pcall(function()
				local L_275_ = replicatedStorage:FindFirstChild("Remotes")
				local L_276_ = L_275_ and L_275_:FindFirstChild("CommF_")
				if L_276_ then
					L_276_:InvokeServer("CakePrinceSpawner", true)
					L_276_:InvokeServer("CakePrinceSpawner")
				end
				return
			end)
			pcall(function()
				local L_277_ = workspace:FindFirstChild("Map")
				local L_278_ = L_277_ and L_277_:FindFirstChild("CakeLoaf")
				local L_279_ = L_278_ and L_278_:FindFirstChild("Gate")
				if L_279_ then
					for L_280_forvar0, L_281_forvar1 in ipairs(L_279_:GetDescendants()) do
						if (L_281_forvar1:IsA("ProximityPrompt")) and (typeof(fireproximityprompt)) == "function" then
							fireproximityprompt(L_281_forvar1)
						else
							if (L_281_forvar1:IsA("ClickDetector")) and (typeof(fireclickdetector)) == "function" then
								fireclickdetector(L_281_forvar1)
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

L_21_func(val16, {
	Size = L_49_,
	Position = L_50_,
	BackgroundTransparency = 1,
	Text = "Player Info",
	TextColor3 = val.Text,
	TextSize = 8.4,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 8,
})

local L_53_ = UDim2.new(0, 28, 0, 28)
local L_54_ = UDim2.new(0, 7, 0, 20)

local function L_55_func()
	local L_282_ = localPlayer.Character
	if not L_282_ then
		return nil
	else
		for L_283_forvar0, L_284_forvar1 in ipairs(L_282_:GetChildren()) do
			if (L_284_forvar1:IsA("Tool")) then
				return L_284_forvar1
			end
		end
		return nil
	end
end

do
	local L_285_ = L_17_func("Frame", {
		Size = L_53_,
		Position = L_54_,
		BackgroundColor3 = val.Well,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 8,
	}, val16, 999, val.Cyan, 1.2, 0.3)
	local L_286_ = L_17_func("ImageLabel", {
		Size = (UDim2.new(1, -4, 1, -4)),
		Position = (UDim2.new(0, 2, 0, 2)),
		BackgroundTransparency = 1,
		Image = "rbxassetid://123056268075192",
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 9,
	}, L_285_, 999)
	task.spawn(function()
		pcall(function()
			local L_287_ = players:GetUserThumbnailAsync(
        localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			local L_288_ = L_287_
			if L_287_ then
				L_288_ = L_288_ and L_288_.Parent
			end
			if L_288_ then
				L_288_.Image = L_287_
			end
			return
		end)
		return
	end)
end

local L_56_ = UDim2.new(1, -42, 0, 13)
local L_57_ = UDim2.new(0, 39, 0, 20)
local L_58_ = L_25_func()

local function L_59_func(L_289_arg0, L_290_arg1)
	local L_291_
	if not L_289_arg0 then
		return
	else
		L_291_ = L_289_arg0:FindFirstChildOfClass("Humanoid")
		if L_290_arg1 and L_291_ then
			pcall(function()
				L_291_.PlatformStand = false
				local L_292_ = (L_291_:GetState()) == Enum.HumanoidStateType.FallingDown
				local L_293_ = L_292_
				if not L_292_ then
					local L_294_ = (L_291_:GetState()) == Enum.HumanoidStateType.Ragdoll
					local L_295_ = L_294_
					if not L_294_ then
						L_295_ = (L_291_:GetState()) == Enum.HumanoidStateType.Seated
					end
					L_293_ = L_295_
				end
				if L_293_ then
					L_291_:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
				return
			end)
		end
		for L_296_forvar0, L_297_forvar1 in ipairs(L_289_arg0:GetDescendants()) do
			if (L_297_forvar1:IsA("BasePart")) then
				L_297_forvar1.CanCollide = not L_290_arg1
				if L_290_arg1 then
					L_297_forvar1.AssemblyAngularVelocity = Vector3.zero
				end
			end
		end
		return
	end
end

local function L_60_func(L_298_arg0)
	if not L_298_arg0 then
		return
	else
		for L_299_forvar0, L_300_forvar1 in ipairs(L_298_arg0:GetChildren()) do
			local L_301_ = L_300_forvar1
			local L_302_ = L_301_.Name == "MeoMC_HoverBV"
			local L_303_ = L_302_
			if not L_302_ then
				local L_304_ = L_301_.Name == "MeoMC_HoverBG"
				local L_305_ = L_304_
				if not L_304_ then
					local L_306_ = L_301_:IsA("BodyVelocity")
					local L_307_ = L_306_
					if not L_306_ then
						L_307_ = L_301_:IsA("BodyGyro")
					end
					L_305_ = L_307_
				end
				L_303_ = L_305_
			end
			if L_303_ then
				if L_301_.Name ~= "MeoMC_WalkSpeedBV" then
					pcall(function()
						L_301_:Destroy()
						return
					end)
				end
			end
		end
		return
	end
end

val17 = L_21_func(val16, {
	Size = L_56_,
	Position = L_57_,
	BackgroundTransparency = 1,
	Text = L_58_,
	TextColor3 = val.Text,
	TextSize = 7.4,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 8,
})

local L_61_ = UDim2.new(0, 58, 0, 13)
local L_62_ = UDim2.new(0, 39, 0, 35)

local function L_63_func(L_308_arg0)
	if not val9.TrialArenaAnchor then
		val9.TrialArenaAnchor = L_308_arg0
	end
	local L_309_ = val9.TrialArenaAnchor
	local L_310_ = math.huge
	local L_311_
	for L_312_forvar0, L_313_forvar1 in ipairs(players:GetPlayers()) do
		if L_313_forvar1 ~= localPlayer and L_313_forvar1.Character then
			local L_314_ = L_313_forvar1.Character
			local L_315_ = L_314_:FindFirstChildOfClass("Humanoid")
			local L_316_ = L_315_
			local L_317_ = L_314_:FindFirstChild("HumanoidRootPart")
			if L_315_ then
				L_316_ = L_317_ and L_315_.Health > 0
			end
			if L_316_ then
				local L_318_ = (L_317_.Position - L_308_arg0).Magnitude
				if (L_317_.Position - L_309_).Magnitude <= val9.TrialScanRadius or L_318_ <= val9.TrialScanRadius then
					if L_318_ < L_310_ then
						L_310_ = L_318_
						L_311_ = {
							model = L_314_,
							hum = L_315_,
							hrp = L_317_,
							dist = L_318_,
						}
					end
				end
			end
		end
	end
	return L_311_
end

val18 = L_17_func("TextButton", {
	Size = L_61_,
	Position = L_62_,
	BackgroundColor3 = val.Well,
	BackgroundTransparency = 0.25,
	Text = "Hide Name",
	TextColor3 = val.Muted,
	TextSize = 6.6,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	Active = true,
	BorderSizePixel = 0,
	ZIndex = 12,
}, val16, 4, val.Line, 0.8, 0.4)

local L_64_ = UDim2.new(1, -12, 1, -116)
local L_65_ = UDim2.new(0, 6, 0, 112)

local function L_66_func(L_319_arg0)
	local L_320_ = {}
	for L_321_forvar0, L_322_forvar1 in ipairs(players:GetPlayers()) do
		if L_322_forvar1 ~= localPlayer and L_322_forvar1.Character then
			local L_323_ = L_322_forvar1.Character:FindFirstChildOfClass("Humanoid")
			local L_324_ = L_322_forvar1.Character:FindFirstChild("HumanoidRootPart")
			local L_325_ = L_323_
			if L_323_ then
				L_325_ = L_324_ and L_323_.Health > 0
			end
			if L_325_ then
				local L_326_ = (L_324_.Position - L_319_arg0).Magnitude
				if L_326_ <= val9.ProximityRange then
					table.insert(L_320_, {
						model = L_322_forvar1.Character,
						hum = L_323_,
						hrp = L_324_,
						dist = L_326_,
					})
				end
			end
		end
	end
	return L_320_
end

local L_67_ = L_17_func("Frame", {
	Size = L_64_,
	Position = L_65_,
	BackgroundColor3 = val.Well,
	BackgroundTransparency = 0.28,
	BorderSizePixel = 0,
	ZIndex = 7,
}, val16, 6, val.Line, 0.75, 0.4)

local L_68_ = UDim2.new(1, -10, 0, 12)
local L_69_ = UDim2.new(0, 5, 0, 2)

local function L_70_func(L_327_arg0)
	local L_328_ = os.clock()
	if L_328_ - val9.LastGateEnterTry < 0.7 then
		return
	else
		val9.LastGateEnterTry = L_328_
		pcall(function()
			local L_329_ = replicatedStorage:FindFirstChild("Remotes")
			local L_330_ = L_329_ and L_329_:FindFirstChild("CommF_")
			if L_330_ then
				L_330_:InvokeServer("CakePrinceSpawner", true)
				L_330_:InvokeServer("CakePrinceSpawner")
				L_330_:InvokeServer("EnterCakePrince")
				L_330_:InvokeServer("CakePrincePortal")
			end
			return
		end)
		pcall(function()
			local L_331_ = {}
			local L_332_ = workspace:FindFirstChild("Map")
			if L_332_ and L_332_:FindFirstChild("CakeLoaf") then
				table.insert(L_331_, L_332_.CakeLoaf)
			end
			for L_333_forvar0, L_334_forvar1 in ipairs({
				"Portals",
				"Gates",
				"Map",
				"Locations"
			}) do
				local L_335_ = workspace:FindFirstChild(L_334_forvar1)
				if L_335_ then
					table.insert(L_331_, L_335_)
				end
			end
			for L_336_forvar0, L_337_forvar1 in ipairs(L_331_) do
				for L_338_forvar0, L_339_forvar1 in ipairs(L_337_forvar1:GetDescendants()) do
					if (L_339_forvar1:IsA("ProximityPrompt")) and (typeof(fireproximityprompt)) == "function" then
						local L_340_ = L_339_forvar1.Parent
						if L_340_ and L_340_:IsA("BasePart") then
							local L_341_ = (L_340_.Position - vector).Magnitude <= 45
							local L_342_ = L_341_
							if not L_341_ then
								L_342_ = L_327_arg0 and (L_340_.Position - L_327_arg0.Position).Magnitude <= 35
							end
							if L_342_ then
								fireproximityprompt(L_339_forvar1)
							end
						end
					else
						if (L_339_forvar1:IsA("ClickDetector")) and (typeof(fireclickdetector)) == "function" then
							local L_343_ = L_339_forvar1.Parent
							if L_343_ and L_343_:IsA("BasePart") then
								local L_344_ = (L_343_.Position - vector).Magnitude <= 45
								local L_345_ = L_344_
								if not L_344_ then
									L_345_ = L_327_arg0 and (L_343_.Position - L_327_arg0.Position).Magnitude <= 35
								end
								if L_345_ then
									fireclickdetector(L_339_forvar1)
								end
							end
						end
					end
				end
			end
			return
		end)
		return
	end
end

L_21_func(L_67_, {
	Size = L_68_,
	Position = L_69_,
	BackgroundTransparency = 1,
	Text = "Active",
	TextColor3 = val.Cyan,
	TextSize = 6.8,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 8,
})

local L_71_ = UDim2.new(1, -6, 1, -16)

local function L_72_func()
	if (tick()) - val19 < 2 then
		return
	else
		val19 = tick()
		local L_346_ = localPlayer.Character
		if L_346_ and not (L_346_:FindFirstChild("HasBuso")) then
			pcall(function()
				local L_347_ = replicatedStorage:FindFirstChild("Remotes")
				local L_348_ = L_347_ and L_347_:FindFirstChild("CommF_")
				if L_348_ then
					L_348_:InvokeServer("Buso")
				end
				return
			end)
		end
		return
	end
end

local L_73_ = UDim2.new(0, 3, 0, 15)

local function L_74_func(L_349_arg0, L_350_arg1)
	for L_351_forvar0, L_352_forvar1 in ipairs(L_350_arg1) do
		if (string.find(L_349_arg0, L_352_forvar1, 1, true)) then
			return true
		end
	end
	return false
end

local L_75_ = L_17_func("ScrollingFrame", {
	Size = L_71_,
	Position = L_73_,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 2,
	ScrollBarImageColor3 = val.Cyan,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = (UDim2.new(0, 0, 0, 0)),
	ClipsDescendants = true,
	Active = true,
	ZIndex = 8,
}, L_67_)

local L_76_ = UDim.new(0, 2)

local function L_77_func()
	local L_353_ = localPlayer.Character
	if L_353_ then
		for L_354_forvar0, L_355_forvar1 in ipairs(L_353_:GetChildren()) do
			local L_356_ = string.lower(L_355_forvar1.Name)
			local L_357_ = string.find(L_356_, "ken", 1, true)
			local L_358_ = L_357_
			if not L_357_ then
				local L_359_ = string.find(L_356_, "observation", 1, true)
				L_358_ = L_359_ or string.find(L_356_, "instinct", 1, true)
			end
			if L_358_ then
				local L_360_ = L_355_forvar1:IsA("BoolValue")
				local L_361_ = L_360_
				if not L_360_ then
					local L_362_ = L_355_forvar1:IsA("IntValue")
					L_361_ = L_362_ or L_355_forvar1:IsA("NumberValue")
				end
				if L_361_ then
					if (tonumber(L_355_forvar1.Value)) and (tonumber(L_355_forvar1.Value)) > 0 then
						return true
					else
						::L9700034::
						::L10229544::
					end
				else
					local L_363_ = L_355_forvar1:IsA("BasePart")
					local L_364_ = L_363_
					if not L_363_ then
						local L_365_ = L_355_forvar1:IsA("Highlight")
						L_364_ = L_365_ or L_355_forvar1:IsA("Folder")
					end
					if L_364_ then
						return true
					else
						goto L9700034
					end
				end
			else
				goto L10229544
			end
		end
		::L10109850::
		val160 = localPlayer
		dodge = localPlayer:GetAttribute("Dodge")
		val161 = (typeof(dodge)) == "number"
		val162 = val161
		return val161 and dodge > 0
	else
		goto L10109850
	end
end

L_17_func("UIPadding", {
	PaddingRight = L_76_,
	PaddingBottom = (UDim.new(0, 2))
}, L_75_)

local function L_78_func(L_366_arg0)
	local L_367_ = workspace:FindFirstChild("Enemies")
	if not L_367_ then
		return nil, {}
	else
		local L_368_ = {}
		local L_369_ = math.huge
		for L_370_forvar0, L_371_forvar1 in ipairs(L_367_:GetChildren()) do
			local L_372_ = L_371_forvar1:FindFirstChildOfClass("Humanoid")
			local L_373_ = L_372_
			local L_374_ = L_371_forvar1:FindFirstChild("HumanoidRootPart")
			if L_372_ then
				L_373_ = L_374_ and L_372_.Health > 0
			end
			if L_373_ then
				if (L_374_.Position - vector4).Magnitude <= val9.PirateRaidScanRadius then
					local L_375_ = (L_374_.Position - L_366_arg0).Magnitude
					local L_376_ = {
						model = L_371_forvar1,
						hum = L_372_,
						hrp = L_374_,
						dist = L_375_,
					}
					table.insert(L_368_, L_376_)
					if L_375_ < L_369_ then
						L_369_ = L_375_
						val166 = L_376_
					end
				end
			end
		end
		if not val166 then
			return nil, {}
		else
			local L_377_ = {
				val166
			}
			local L_378_ = val166.hrp.Position
			for L_379_forvar0, L_380_forvar1 in ipairs(L_368_) do
				if L_380_forvar1 ~= val166 and (L_380_forvar1.hrp.Position - L_378_).Magnitude <= 28 then
					table.insert(L_377_, L_380_forvar1)
				end
			end
			return val166, L_377_
		end
	end
end

local function L_79_func(L_381_arg0)
	local L_382_ = val9.TrialArenaAnchor or L_381_arg0
	local L_383_ = val9.TrialHealRoamRadius
	local L_384_ = {
		L_382_ + (Vector3.new(L_383_, 14, L_383_ * 0.4)),
		L_382_ + (Vector3.new(- L_383_, 14, L_383_ * 0.4)),
		L_382_ + (Vector3.new(L_383_ * 0.4, 16, - L_383_)),
		L_382_ + (Vector3.new(- L_383_ * 0.4, 16, - L_383_)),
		L_382_ + (Vector3.new(0, 18, L_383_)),
	}
	local L_385_ = L_384_[1]
	local L_386_ = -1
	for L_387_forvar0, L_388_forvar1 in ipairs(L_384_) do
		local L_389_ = (L_388_forvar1 - L_381_arg0).Magnitude
		if L_389_ > L_386_ then
			L_385_ = L_388_forvar1
			L_386_ = L_389_
		end
	end
	return L_385_
end

local function L_80_func(L_390_arg0)
	if not L_390_arg0 then
		return false
	else
		val175, success4 = pcall(function()
			return L_390_arg0.MoveDirection
		end)
		local L_391_ = val175
		if val175 then
			L_391_ = (typeof(success4)) == "Vector3" and success4.Magnitude > 0.08
		end
		if L_391_ then
			return true
		else
			local L_392_ = userInputService:IsKeyDown(Enum.KeyCode.W)
			local L_393_ = L_392_
			if not L_392_ then
				local L_394_ = userInputService:IsKeyDown(Enum.KeyCode.A)
				local L_395_ = L_394_
				if not L_394_ then
					local L_396_ = userInputService:IsKeyDown(Enum.KeyCode.S)
					local L_397_ = L_396_
					if not L_396_ then
						local L_398_ = userInputService:IsKeyDown(Enum.KeyCode.D)
						local L_399_ = L_398_
						if not L_398_ then
							local L_400_ = userInputService:IsKeyDown(Enum.KeyCode.Up)
							local L_401_ = L_400_
							if not L_400_ then
								local L_402_ = userInputService:IsKeyDown(Enum.KeyCode.Down)
								local L_403_ = L_402_
								if not L_402_ then
									local L_404_ = userInputService:IsKeyDown(Enum.KeyCode.Left)
									local L_405_ = L_404_
									if not L_404_ then
										local L_406_ = userInputService:IsKeyDown(Enum.KeyCode.Right)
										local L_407_ = L_406_
										if not L_406_ then
											L_407_ = userInputService:IsKeyDown(Enum.KeyCode.Space)
										end
										L_405_ = L_407_
									end
									L_403_ = L_405_
								end
								L_401_ = L_403_
							end
							L_399_ = L_401_
						end
						L_397_ = L_399_
					end
					L_395_ = L_397_
				end
				L_393_ = L_395_
			end
			return L_393_
		end
	end
end

local function L_81_func()
	local L_408_ = val4.AutoKillKatakuri
	local L_409_ = L_408_
	if not L_408_ then
		local L_410_ = val4.AutoKillRipIndra
		local L_411_ = L_410_
		if not L_410_ then
			local L_412_ = val4.AutoKillDarkbeard
			local L_413_ = L_412_
			if not L_412_ then
				local L_414_ = val4.AutoPirateRaid
				local L_415_ = L_414_
				if not L_414_ then
					L_415_ = val4.AutoFactory or val4.KillAfterTrial
				end
				L_413_ = L_415_
			end
			L_411_ = L_413_
		end
		L_409_ = L_411_
	end
	return L_409_
end

L_17_func("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	Padding = (UDim.new(0, 3)),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, L_75_)

local function L_82_func(L_416_arg0)
	local L_417_ = L_25_func()
	local L_418_ = val4.HideName and L_26_func(L_417_) or L_417_
	val17.Text = L_418_
	val18.BackgroundColor3 = val4.HideName and val.Cyan or val.Well
	val18.BackgroundTransparency = val4.HideName and 0.1 or 0.25
	val18.TextColor3 = val4.HideName and val.Void or val.Muted
	L_27_func()
	iterate()
	if L_416_arg0 then
		L_34_func("Hide Name", val4.HideName)
	end
	return
end

do
	function iterate()
		if not val12 then
			return
		else
			val12 = false
			for L_421_forvar0, L_422_forvar1 in ipairs(L_75_:GetChildren()) do
				local L_423_ = not (L_422_forvar1:IsA("UIListLayout"))
				if L_423_ and not (L_422_forvar1:IsA("UIPadding")) then
					L_422_forvar1:Destroy()
				end
			end
			local L_420_ = {}
			if val4.HideName then
				table.insert(L_420_, "Hide Name")
			end
			if val9.ClickTpTarget then
				table.insert(L_420_, "TP: " .. (tostring(val9.ClickTpLabel or "Temple of Time")))
			end
			for L_424_forvar0, L_425_forvar1 in ipairs(val11) do
				if (L_425_forvar1.IsEnabled()) then
					table.insert(L_420_, L_425_forvar1.Label)
				end
			end
			if # L_420_ == 0 then
				L_21_func(L_75_, {
					Size = (UDim2.new(1, 0, 0, 15)),
					BackgroundTransparency = 1,
					Text = "No active features",
					TextColor3 = val.Muted,
					TextSize = 6.6,
					Font = Enum.Font.GothamMedium,
					TextXAlignment = Enum.TextXAlignment.Left,
					LayoutOrder = 1,
					ZIndex = 9,
				})
				return
			else
				for L_426_forvar0, L_427_forvar1 in ipairs(L_420_) do
					local L_428_ = L_17_func("Frame", {
						Size = (UDim2.new(1, 0, 0, 16)),
						BackgroundColor3 = val.SurfaceHi,
						BackgroundTransparency = 0.25,
						BorderSizePixel = 0,
						LayoutOrder = L_426_forvar0,
						ZIndex = 9,
					}, L_75_, 4)
					L_17_func("Frame", {
						Size = (UDim2.new(0, 4, 0, 4)),
						Position = (UDim2.new(0, 5, 0.5, -2)),
						BackgroundColor3 = val.Mint,
						BorderSizePixel = 0,
						ZIndex = 10,
					}, L_428_, 999)
					L_21_func(L_428_, {
						Size = (UDim2.new(1, -13, 1, 0)),
						Position = (UDim2.new(0, 12, 0, 0)),
						BackgroundTransparency = 1,
						Text = L_427_forvar1,
						TextColor3 = val.Text,
						TextSize = 6.6,
						Font = Enum.Font.GothamBold,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 10,
					})
				end
				return
			end
		end
	end
	val18.MouseButton1Click:Connect(function()
		val4.HideName = not val4.HideName
		L_82_func(true)
		return
	end)
	local function L_419_func(L_429_arg0, L_430_arg1, L_431_arg2, L_432_arg3)
		L_21_func(val16, {
			Size = (UDim2.new(0.42, 0, 0, 13)),
			Position = (UDim2.new(0, 7, 0, L_430_arg1)),
			BackgroundTransparency = 1,
			Text = L_429_arg0,
			TextColor3 = val.Muted,
			TextSize = 7,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 8,
		})
		local L_433_ = UDim2.new(0.58, -14, 0, 13)
		local L_434_ = UDim2.new(0.42, 0, 0, L_430_arg1)
		local L_435_ = L_432_arg3 or val.Text
		return L_21_func(val16, {
			Size = L_433_,
			Position = L_434_,
			BackgroundTransparency = 1,
			Text = L_431_arg2,
			TextColor3 = L_435_,
			TextSize = 7,
			Font = Enum.Font.GothamBold,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 8,
		})
	end
	val20 = L_419_func("Real Time", 54, "00:00:00", val.Ice)
	val21 = L_419_func("Server", 68, "0m", val.Mint)
	val22 = L_419_func("Ping", 82, "0ms", val.Mint)
	val23 = L_419_func("FPS", 96, "60", val.Ice)
end

local L_83_ = UDim2.new(1, -148, 1, 0)

local function L_84_func(L_436_arg0)
	local L_437_
	if not L_436_arg0 then
		return
	else
		L_437_ = L_436_arg0:FindFirstChild("MeoMC_WalkSpeedBV")
		if L_437_ then
			pcall(function()
				L_437_:Destroy()
				return
			end)
		end
		return
	end
end

local L_85_ = L_17_func("Frame", {
	Size = L_83_,
	Position = (UDim2.new(0, 148, 0, 0)),
	BackgroundTransparency = 1,
	ZIndex = 5,
}, val15)

local function L_86_func(L_438_arg0, L_439_arg1, L_440_arg2)
	local L_441_ = L_17_func("Frame", {
		Size = (UDim2.new(0.5, -3, 1, 0)),
		Position = (UDim2.new(L_438_arg0, L_439_arg1, 0, 0)),
		BackgroundColor3 = val.Surface,
		BackgroundTransparency = 0.32,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, L_85_, 9, val.Line, 0.85, 0.4)
	L_21_func(L_17_func("Frame", {
		Size = (UDim2.new(1, -16, 0, 22)),
		Position = (UDim2.new(0, 8, 0, 2)),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, L_441_), {
		Size = (UDim2.new(1, 0, 0, 14)),
		Position = (UDim2.new(0, 0, 0, 4)),
		BackgroundTransparency = 1,
		Text = L_440_arg2,
		TextColor3 = val.Text,
		TextSize = 8.4,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 8,
	})
	L_17_func("Frame", {
		Size = (UDim2.new(1, -16, 0, 1)),
		Position = (UDim2.new(0, 8, 0, 24)),
		BackgroundColor3 = val.Line,
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, L_441_)
	local L_442_ = L_17_func("ScrollingFrame", {
		Size = (UDim2.new(1, -10, 1, -28)),
		Position = (UDim2.new(0, 5, 0, 26)),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = val.Cyan,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		ScrollingEnabled = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = (UDim2.new(0, 0, 0, 0)),
		ClipsDescendants = true,
		Active = true,
		ZIndex = 8,
	}, L_441_)
	L_17_func("UIPadding", {
		PaddingLeft = (UDim.new(0, 2)),
		PaddingRight = (UDim.new(0, 5)),
		PaddingBottom = (UDim.new(0, 10)),
	}, L_442_)
	local L_443_ = L_17_func("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		Padding = (UDim.new(0, 6)),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, L_442_)
	L_443_:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		L_442_.CanvasSize = UDim2.new(0, 0, 0, L_443_.AbsoluteContentSize.Y + 14)
		return
	end)
	local L_444_ = 0
	return L_442_, function()
		L_444_ = L_444_ + 1
		return L_444_
	end
end

val24, val25 = L_86_func(0, 0, "Main")
local L_87_

local function L_88_func()
	local L_445_ = localPlayer.Character
	local L_446_ = L_445_ and L_445_:FindFirstChildOfClass("Humanoid")
	local L_447_
	if not L_446_ then
		return
	else
		if val4.SetJump == true then
			L_447_ = math.clamp((tonumber(val4.JumpValue)) or 50, 10, 150)
			pcall(function()
				L_446_.UseJumpPower = true
				if L_446_.JumpPower ~= L_447_ then
					L_446_.JumpPower = L_447_
				end
				return
			end)
			L_87_ = L_447_
		else
			if L_87_ ~= nil then
				pcall(function()
					if L_446_.JumpPower == L_87_ then
						L_446_.JumpPower = 50
					end
					return
				end)
				L_87_ = nil
			end
		end
		return
	end
end

val26, val27 = L_86_func(0.5, 3, "Settings")

local function L_89_func(L_448_arg0, L_449_arg1, L_450_arg2)
	local L_451_ = L_17_func("Frame", {
		Size = (UDim2.new(1, 0, 0, 30)),
		BackgroundColor3 = val.Well,
		BackgroundTransparency = 0.28,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = L_449_arg1,
		ZIndex = 10,
	}, L_448_arg0, 7, val.Line, 0.85, 0.42)
	L_21_func(L_451_, {
		Size = (UDim2.new(1, -54, 1, 0)),
		Position = (UDim2.new(0, 8, 0, 0)),
		BackgroundTransparency = 1,
		Text = L_450_arg2.title,
		TextColor3 = val.Text,
		TextSize = 7.1,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	local L_452_ = L_17_func("Frame", {
		Size = (UDim2.new(0, 32, 0, 16)),
		Position = (UDim2.new(1, -38, 0.5, -8)),
		BackgroundColor3 = val.Off,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = 12,
	}, L_451_, 999)
	local L_453_ = L_17_func("Frame", {
		Size = (UDim2.new(0, 10, 0, 10)),
		Position = (UDim2.new(0, 3, 0.5, -5)),
		BackgroundColor3 = val.Text,
		BorderSizePixel = 0,
		ZIndex = 13,
	}, L_452_, 999)
	local L_454_ = UDim2.new(0, 48, 1, 0)
	local L_455_ = L_17_func("TextButton", {
		Size = L_454_,
		Position = (UDim2.new(1, -48, 0, 0)),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 14,
	}, L_451_)
	local function L_456_func(L_458_arg0)
		L_452_.BackgroundColor3 = L_458_arg0 and val.Cyan or val.Off
		L_452_.BackgroundTransparency = L_458_arg0 and 0.08 or 0.2
		local L_459_ = L_458_arg0
		L_459_ = L_458_arg0 and UDim2.new(1, -13, 0.5, -5)
		L_453_.Position = L_459_ or UDim2.new(0, 3, 0.5, -5)
		return
	end
	val10[L_450_arg2.id] = L_456_func
	L_456_func(false)
	local L_457_ = 0
	L_455_.MouseButton1Click:Connect(function()
		local L_460_ = os.clock()
		if L_460_ - L_457_ < 0.08 then
			return
		else
			L_457_ = L_460_
			L_39_func(L_450_arg2, val9.ActiveTpId ~= L_450_arg2.id)
			return
		end
	end)
	return
end

local function L_90_func(L_461_arg0, L_462_arg1, L_463_arg2, L_464_arg3)
	local L_465_ = L_17_func("TextButton", {
		Size = (UDim2.new(1, 0, 0, 30)),
		BackgroundColor3 = val.Well,
		BackgroundTransparency = 0.28,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = L_462_arg1,
		ZIndex = 10,
	}, L_461_arg0, 7, val.Line, 0.85, 0.42)
	L_21_func(L_465_, {
		Size = (UDim2.new(1, -26, 1, 0)),
		Position = (UDim2.new(0, 8, 0, 0)),
		BackgroundTransparency = 1,
		Text = L_463_arg2,
		TextColor3 = val.Text,
		TextSize = 7.3,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	L_21_func(L_465_, {
		Size = (UDim2.new(0, 16, 1, 0)),
		Position = (UDim2.new(1, -20, 0, 0)),
		BackgroundTransparency = 1,
		Text = "â¸",
		TextColor3 = val.Ice,
		TextSize = 8.5,
		Font = Enum.Font.GothamBold,
		ZIndex = 11,
	})
	local L_466_ = 0
	L_465_.MouseButton1Click:Connect(function()
		local L_467_ = os.clock()
		if L_467_ - L_466_ < 0.25 then
			return
		else
			L_466_ = L_467_
			return
		end
	end)
	return
end

local function L_91_func(L_468_arg0, L_469_arg1, L_470_arg2)
	local L_471_ = L_17_func("Frame", {
		Size = (UDim2.new(1, 0, 0, 18)),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = L_469_arg1,
		ZIndex = 9,
	}, L_468_arg0)
	L_17_func("Frame", {
		Size = (UDim2.new(1, 0, 0, 1)),
		Position = (UDim2.new(0, 0, 0.5, 0)),
		BackgroundColor3 = val.Cyan,
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		ZIndex = 9,
	}, L_471_)
	L_21_func(L_17_func("Frame", {
		Size = (UDim2.new(0, 56, 1, 0)),
		Position = (UDim2.new(0, 4, 0, 0)),
		BackgroundColor3 = val.Surface,
		BackgroundTransparency = 0.08,
		BorderSizePixel = 0,
		ZIndex = 10,
	}, L_471_, 4), {
		Size = (UDim2.new(1, -4, 1, 0)),
		Position = (UDim2.new(0, 2, 0, 0)),
		BackgroundTransparency = 1,
		Text = L_470_arg2,
		TextColor3 = val.Ice,
		TextSize = 7.2,
		Font = Enum.Font.GothamBlack,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	return
end

local function L_92_func(L_472_arg0, L_473_arg1, L_474_arg2, L_475_arg3, L_476_arg4)
	local L_477_ = L_17_func("Frame", {
		Size = (UDim2.new(1, 0, 0, 30)),
		BackgroundColor3 = val.Well,
		BackgroundTransparency = 0.28,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = L_473_arg1,
		ZIndex = 10,
	}, L_472_arg0, 7, val.Line, 0.85, 0.42)
	L_21_func(L_477_, {
		Size = (UDim2.new(1, -54, 1, 0)),
		Position = (UDim2.new(0, 8, 0, 0)),
		BackgroundTransparency = 1,
		Text = L_474_arg2,
		TextColor3 = val.Text,
		TextSize = 7.3,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	local L_478_ = L_17_func("Frame", {
		Size = (UDim2.new(0, 32, 0, 16)),
		Position = (UDim2.new(1, -38, 0.5, -8)),
		BackgroundColor3 = val.Off,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		ZIndex = 12,
	}, L_477_, 999)
	local L_479_ = L_17_func("Frame", {
		Size = (UDim2.new(0, 10, 0, 10)),
		Position = (UDim2.new(0, 3, 0.5, -5)),
		BackgroundColor3 = val.Text,
		BorderSizePixel = 0,
		ZIndex = 13,
	}, L_478_, 999)
	local L_480_ = UDim2.new(0, 48, 1, 0)
	local L_481_ = L_17_func("TextButton", {
		Size = L_480_,
		Position = (UDim2.new(1, -48, 0, 0)),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 14,
	}, L_477_)
	table.insert(val11, {
		Label = L_474_arg2,
		IsEnabled = function()
			return val4[L_475_arg3] == true
		end
	})
	local function L_482_func(L_484_arg0)
		val4[L_475_arg3] = val4[L_475_arg3] == true
		local L_485_ = val4[L_475_arg3]
		L_478_.BackgroundColor3 = L_485_ and val.Cyan or val.Off
		L_478_.BackgroundTransparency = L_485_ and 0.08 or 0.2
		local L_486_ = L_485_
		L_486_ = L_485_ and UDim2.new(1, -13, 0.5, -5)
		L_479_.Position = L_486_ or UDim2.new(0, 3, 0.5, -5)
		L_27_func()
		iterate()
		if L_476_arg4 then
			pcall(L_476_arg4, L_485_)
		end
		if L_484_arg0 then
			L_34_func(L_474_arg2, L_485_)
		end
		return
	end
	local L_483_ = 0
	L_481_.MouseButton1Click:Connect(function()
		local L_487_ = os.clock()
		if L_487_ - L_483_ < 0.08 then
			return
		else
			L_483_ = L_487_
			val4[L_475_arg3] = not (val4[L_475_arg3] == true)
			L_482_func(true)
			return
		end
	end)
	L_482_func(false)
	return
end

local function L_93_func(L_488_arg0, L_489_arg1, L_490_arg2, L_491_arg3, L_492_arg4, L_493_arg5, L_494_arg6, L_495_arg7, L_496_arg8)
	local L_497_
	local function L_498_func(L_511_arg0)
		local L_512_ = (tonumber(L_511_arg0)) or L_492_arg4
		local L_513_ = L_512_
		if L_495_arg7 and L_495_arg7 > 0 then
			L_513_ = L_492_arg4 + (math.floor((L_513_ - L_492_arg4) / L_495_arg7 + 0.5)) * L_495_arg7
		end
		return (math.floor((math.clamp(L_513_, L_492_arg4, L_493_arg5)) * L_497_ + 0.5)) / L_497_
	end
	L_497_ = 10 ^ (L_494_arg6 or 0)
	local function L_499_func(L_514_arg0)
		if (L_494_arg6 or 0) <= 0 then
			return tostring(math.floor(L_514_arg0 + 0.5))
		else
			return string.format("%." .. (tostring(L_494_arg6)) .. "f", L_514_arg0)
		end
	end
	local L_500_ = L_498_func(L_496_arg8)
	local L_501_ = L_17_func("Frame", {
		Size = (UDim2.new(1, 0, 0, 42)),
		BackgroundColor3 = val.Well,
		BackgroundTransparency = 0.28,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = L_489_arg1,
		ZIndex = 10,
	}, L_488_arg0, 7, val.Line, 0.85, 0.42)
	L_21_func(L_501_, {
		Size = (UDim2.new(0.66, -10, 0, 14)),
		Position = (UDim2.new(0, 8, 0, 4)),
		BackgroundTransparency = 1,
		Text = L_490_arg2,
		TextColor3 = val.Text,
		TextSize = 7.3,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	local L_502_ = L_21_func(L_501_, {
		Size = (UDim2.new(0.34, -10, 0, 14)),
		Position = (UDim2.new(0.66, 0, 0, 4)),
		BackgroundTransparency = 1,
		Text = (L_499_func(L_500_)),
		TextColor3 = val.Ice,
		TextSize = 7.3,
		Font = Enum.Font.GothamBlack,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 11,
	})
	local L_503_ = L_17_func("Frame", {
		Size = (UDim2.new(1, -18, 0, 8)),
		Position = (UDim2.new(0, 9, 0, 25)),
		BackgroundColor3 = val.SurfaceHi,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 11,
	}, L_501_, 999)
	local function L_504_func(L_515_arg0)
		local L_516_ = L_493_arg5 <= L_492_arg4 and 0
		return L_516_ or math.clamp((L_515_arg0 - L_492_arg4) / (L_493_arg5 - L_492_arg4), 0, 1)
	end
	local L_505_ = L_17_func("Frame", {
		Size = (UDim2.new(L_504_func(L_500_), 0, 1, 0)),
		BackgroundColor3 = val.Cyan,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		ZIndex = 12,
	}, L_503_, 999)
	local L_506_ = L_17_func("Frame", {
		AnchorPoint = (Vector2.new(0.5, 0.5)),
		Size = (UDim2.new(0, 13, 0, 13)),
		Position = (UDim2.new(L_504_func(L_500_), 0, 0.5, 0)),
		BackgroundColor3 = val.Text,
		BorderSizePixel = 0,
		ZIndex = 13,
	}, L_503_, 999, val.Cyan, 1.2, 0.15)
	local L_507_ = UDim2.new(1, -6, 0, 24)
	local L_508_ = L_17_func("TextButton", {
		Size = L_507_,
		Position = (UDim2.new(0, 3, 0, 17)),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 15,
	}, L_501_)
	local function L_509_func(L_517_arg0)
		L_500_ = L_498_func(L_517_arg0)
		val4[L_491_arg3] = L_500_
		local L_518_ = L_504_func(L_500_)
		L_505_.Size = UDim2.new(L_518_, 0, 1, 0)
		L_506_.Position = UDim2.new(L_518_, 0, 0.5, 0)
		L_502_.Text = L_499_func(L_500_)
		return
	end
	local function L_510_func(L_519_arg0)
		local L_520_ = L_503_.AbsoluteSize.X
		if L_520_ > 0 then
			L_509_func(L_492_arg4 + (math.clamp((L_519_arg0 - L_503_.AbsolutePosition.X) / L_520_, 0, 1)) * (L_493_arg5 - L_492_arg4))
		end
		return
	end
	L_508_.InputBegan:Connect(function(L_521_arg0)
		if not (L_19_func(L_521_arg0)) then
			return
		else
			L_24_func()
			val3 = true
			L_488_arg0.ScrollingEnabled = false
			local L_522_ = L_22_func(L_521_arg0)
			L_510_func(L_522_.X)
			val2.mode = "slider"
			val2.input = L_521_arg0
			val2.originScreen = L_522_
			val2.scrollFrame = L_488_arg0
			val2.onMove = L_510_func
			function val2.onFinish()
				L_34_func(L_490_arg2 .. ": " .. (L_499_func(L_500_)), true)
				return
			end
			return
		end
	end)
	L_509_func(L_500_)
	return
end

do
	val28 = {}
	val29 = false
	L_87_ = nil
end

local L_94_

local function L_95_func()
	local L_523_ = localPlayer.Character
	local L_524_ = L_523_ and L_523_:FindFirstChildOfClass("Humanoid")
	local L_525_ = L_523_ and L_523_:FindFirstChild("HumanoidRootPart")
	local L_526_
	if not L_524_ or not L_525_ then
		return
	else
		if val4.SetWalkSpeed == true then
			L_526_ = math.clamp((tonumber(val4.WalkSpeedValue)) or 16, 10, 250)
			if L_524_.WalkSpeed ~= L_526_ then
				pcall(function()
					L_524_.WalkSpeed = L_526_
					return
				end)
			end
			L_94_ = L_526_
			local L_527_ = not (L_81_func())
			if (L_527_ or L_80_func(L_524_)) and not val9.ClickTpTarget then
				local L_528_ = L_524_.MoveDirection
				local L_529_ = Vector3.new(L_528_.X, 0, L_528_.Z)
				if L_529_.Magnitude > 0.05 then
					local L_530_ = L_525_:FindFirstChild("MeoMC_WalkSpeedBV")
					if not L_530_ then
						L_530_ = Instance.new("BodyVelocity")
						L_530_.Name = "MeoMC_WalkSpeedBV"
						L_530_.MaxForce = Vector3.new(100000, 0, 100000)
						L_530_.Parent = L_525_
					end
					L_530_.Velocity = L_529_.Unit * L_526_
				else
					L_84_func(L_525_)
				end
			else
				L_84_func(L_525_)
			end
		else
			L_84_func(L_525_)
			if L_94_ ~= nil then
				pcall(function()
					if L_524_.WalkSpeed == L_94_ then
						L_524_.WalkSpeed = 16
					end
					return
				end)
				L_94_ = nil
			end
		end
		return
	end
end

local function L_96_func()
	if val4.AutoTurnOnV4 ~= true then
		return
	else
		local L_531_ = os.clock()
		if L_531_ - val9.LastV4Try < val9.V4Cooldown then
			return
		else
			val9.LastV4Try = L_531_
			pcall(function()
				local L_532_ = replicatedStorage:FindFirstChild("Remotes")
				local L_533_ = L_532_ and L_532_:FindFirstChild("CommE")
				if L_533_ and L_533_:IsA("RemoteEvent") then
					L_533_:FireServer("Y")
					L_533_:FireServer("RaceV4")
					L_533_:FireServer("Awakening", true)
				end
				return
			end)
			return
		end
	end
end

local function L_97_func(L_534_arg0, L_535_arg1)
	local L_536_ = {}
	local L_537_ = workspace:FindFirstChild("Enemies")
	if L_537_ then
		table.insert(L_536_, L_537_)
	end
	if (workspace:FindFirstChild("CakeLoaf")) then
		table.insert(L_536_, workspace.CakeLoaf)
	end
	local L_538_ = math.huge
	local L_539_
	for L_540_forvar0, L_541_forvar1 in ipairs(L_536_) do
		for L_542_forvar0, L_543_forvar1 in ipairs(L_541_forvar1:GetChildren()) do
			local L_544_ = L_543_forvar1:FindFirstChildOfClass("Humanoid")
			local L_545_ = L_544_
			local L_546_ = L_543_forvar1:FindFirstChild("HumanoidRootPart")
			if L_544_ then
				L_545_ = L_546_ and L_544_.Health > 0
			end
			if L_545_ then
				if (L_74_func(string.lower(L_543_forvar1.Name), L_535_arg1)) then
					local L_547_ = (L_546_.Position - L_534_arg0).Magnitude
					if L_547_ < L_538_ then
						L_538_ = L_547_
						L_539_ = {
							model = L_543_forvar1,
							hum = L_544_,
							hrp = L_546_,
							dist = L_547_,
						}
					end
				end
			end
		end
	end
	return L_539_
end

local function L_98_func()
	local L_548_ = localPlayer.Character
	local L_549_ = val4.NoClip == true
	if val30 == L_549_ and L_548_ then
		if L_549_ then
			L_59_func(L_548_, true)
		end
		return
	else
		val30 = L_549_
		if L_548_ then
			L_59_func(L_548_, L_549_)
		end
		return
	end
end

do
	val19 = 0
	val31 = 0
end

local function L_99_func()
	if not val4.AutoKen then
		return
	else
		if (tick()) - val31 < 1.8 then
			return
		else
			if (L_77_func()) then
				return
			else
				val31 = tick()
				return
			end
		end
	end
end

do
	local function L_550_func(L_554_arg0, L_555_arg1, L_556_arg2, L_557_arg3, L_558_arg4, L_559_arg5, L_560_arg6, L_561_arg7)
		local L_562_ = not L_554_arg0
		local L_563_ = L_562_ or not L_555_arg1
		if L_563_ then
			return 0
		else
			local L_564_ = L_554_arg0:FindFirstChildOfClass("Humanoid")
			if L_564_ and L_80_func(L_564_) then
				L_60_func(L_555_arg1)
				return (L_556_arg2 - L_555_arg1.Position).Magnitude
			else
				L_60_func(L_555_arg1)
				local L_565_ = L_556_arg2 - L_555_arg1.Position
				local L_566_ = L_565_.Magnitude
				local L_567_ = L_557_arg3 and (L_557_arg3 - L_556_arg2).Magnitude > 0.1
				local L_568_ = L_567_
				L_568_ = L_567_ and CFrame.lookAt(L_556_arg2, L_557_arg3)
				local L_569_ = L_568_ or CFrame.new(L_556_arg2)
				local L_570_ = L_566_ <= 1.5
				local L_571_ = L_570_
				if not L_570_ then
					local L_572_ = L_561_arg7
					if L_561_arg7 then
						L_572_ = val4.InstantTeleportation and L_566_ <= L_559_arg5
					end
					L_571_ = L_572_
				end
				if L_571_ then
					L_555_arg1.AssemblyLinearVelocity = Vector3.zero
					L_555_arg1.AssemblyAngularVelocity = Vector3.zero
					L_555_arg1.CFrame = L_569_
					return 0
				else
					local L_573_ = math.clamp((tonumber(L_558_arg4)) or 350, 20, 600)
					local L_574_ = math.max(L_560_arg6, 0.016666666666667)
					local L_575_ = math.min(L_566_, L_573_ * L_574_)
					local L_576_ = L_555_arg1.Position + L_565_.Unit * L_575_
					local L_577_ = L_557_arg3 and (L_557_arg3 - L_576_).Magnitude > 0.1
					local L_578_ = L_577_
					L_578_ = L_577_ and CFrame.lookAt(L_576_, L_557_arg3)
					local L_579_ = L_578_ or CFrame.new(L_576_)
					L_555_arg1.AssemblyLinearVelocity = Vector3.zero
					L_555_arg1.AssemblyAngularVelocity = Vector3.zero
					L_555_arg1.CFrame = L_579_
					return (L_556_arg2 - L_576_).Magnitude
				end
			end
		end
	end
	pcall(function()
		local L_580_ = replicatedStorage:FindFirstChild("Modules")
		if L_580_ and L_580_:FindFirstChild("Net") then
			reRegisterAttack = L_580_.Net:FindFirstChild("RE/RegisterAttack")
			reRegisterHit = L_580_.Net:FindFirstChild("RE/RegisterHit")
		end
		return
	end)
	local L_551_
	pcall(function()
		local L_581_ = localPlayer:FindFirstChild("PlayerScripts")
		local L_582_ = L_581_ and L_581_:FindFirstChild("CombatFramework")
		if L_582_ and (typeof(require)) == "function" then
			local L_583_ = {
				pcall(require, L_582_)
			}
			local L_584_ = L_583_[1]
			local L_585_ = L_584_
			local L_586_ = L_583_[2]
			if L_584_ then
				local L_587_ = (type(L_586_)) == "table"
				local L_588_ = L_587_
				if L_587_ then
					L_588_ = debug and (type(debug.getupvalues)) == "function"
				end
				L_585_ = L_588_
			end
			if L_585_ then
				val284, success6 = pcall(debug.getupvalues, L_586_)
				if val284 and (type(success6)) == "table" then
					for L_589_forvar0, L_590_forvar1 in pairs(success6) do
						if (type(L_590_forvar1)) == "table" and L_590_forvar1.activeController then
							L_551_ = L_590_forvar1.activeController
							break
						end
					end
				end
			end
		end
		return
	end)
	local function L_552_func(L_591_arg0)
		local L_592_ = L_55_func()
		if not L_592_ then
			return
		else
			local L_593_ = # L_591_arg0 > 0
			local L_594_ = L_593_
			if L_593_ then
				L_594_ = reRegisterAttack and reRegisterHit
			end
			if L_594_ then
				pcall(function()
					local L_595_ = {}
					local L_596_
					for L_597_forvar0, L_598_forvar1 in ipairs(L_591_arg0) do
						local L_599_ = L_598_forvar1.hum
						local L_600_ = L_599_
						if L_599_ then
							L_600_ = L_598_forvar1.hum.Health > 0 and L_598_forvar1.model
						end
						if L_600_ then
							local L_601_ = (L_598_forvar1.model:FindFirstChild("Head")) or L_598_forvar1.hrp
							if L_601_ then
								if not L_596_ then
									L_596_ = L_601_
								end
								table.insert(L_595_, {
									L_598_forvar1.model,
									L_601_
								})
							end
						end
					end
					if L_596_ and # L_595_ > 0 then
						reRegisterAttack:FireServer(0)
						reRegisterHit:FireServer(L_596_, L_595_)
					end
					return
				end)
			end
			if (L_81_func()) and L_551_ then
				pcall(function()
					L_551_.timeToNextAttack = 0
					L_551_.hitboxMagnitude = 70
					if L_551_.increment then
						L_551_.increment = 3
					end
					if L_551_.attack then
						L_551_:attack()
					end
					return
				end)
			end
			pcall(function()
				L_592_:Activate()
				return
			end)
			return
		end
	end
	local function L_553_func(L_602_arg0)
		local L_603_ = workspace:FindFirstChild("Enemies")
		if not L_603_ then
			return {}
		else
			local L_604_ = {}
			for L_605_forvar0, L_606_forvar1 in ipairs(L_603_:GetChildren()) do
				local L_607_ = L_606_forvar1:FindFirstChildOfClass("Humanoid")
				local L_608_ = L_606_forvar1:FindFirstChild("HumanoidRootPart")
				local L_609_ = L_607_
				if L_607_ then
					L_609_ = L_608_ and L_607_.Health > 0
				end
				if L_609_ then
					local L_610_ = (L_608_.Position - L_602_arg0).Magnitude
					if L_610_ <= val9.ProximityRange then
						table.insert(L_604_, {
							model = L_606_forvar1,
							hum = L_607_,
							hrp = L_608_,
							dist = L_610_,
						})
					end
				end
			end
			return L_604_
		end
	end
	localPlayer.Idled:Connect(function()
		pcall(function()
			virtualUser:CaptureController()
			virtualUser:ClickButton2(Vector2.new())
			return
		end)
		return
	end)
	localPlayer.CharacterRemoving:Connect(function()
		L_37_func(false)
		L_27_func()
		return
	end)
	runService.Stepped:Connect(function()
		L_98_func()
		L_95_func()
		L_88_func()
		return
	end)
	val32 = 0
	runService.RenderStepped:Connect(function()
		if val14 and val14.Visible then
			val14.Position = udim5
		end
		if val4.AutoStoreFruit == true then
			L_44_func()
		end
		if val4.AutoTurnOnV4 == true then
			L_96_func()
		end
		local L_611_ = not val4.FastAttack
		if L_611_ and not (L_81_func()) then
			return
		else
			local L_612_ = localPlayer.Character
			local L_613_ = L_612_ and L_612_:FindFirstChild("HumanoidRootPart")
			local L_614_ = L_612_ and L_612_:FindFirstChildOfClass("Humanoid")
			local L_615_ = not L_612_
			local L_616_ = L_615_
			if not L_615_ then
				local L_617_ = not L_613_
				local L_618_ = L_617_
				if not L_617_ then
					L_618_ = not L_614_ or L_614_.Health <= 0
				end
				L_616_ = L_618_
			end
			if L_616_ then
				return
			else
				local L_619_ = L_81_func()
				local L_620_ = {}
				local L_621_ = L_619_
				if L_619_ then
					L_621_ = val29 and # val28 > 0
				end
				if L_621_ then
					for L_623_forvar0, L_624_forvar1 in ipairs(val28) do
						local L_625_ = L_624_forvar1.hum
						local L_626_ = L_625_
						if L_625_ then
							L_626_ = L_624_forvar1.hum.Health > 0 and L_624_forvar1.hrp
						end
						if L_626_ then
							table.insert(L_620_, L_624_forvar1)
						end
					end
				else
					if val4.AutoFactory and val29 then
						for L_627_forvar0, L_628_forvar1 in ipairs(L_553_func(L_613_.Position)) do
							table.insert(L_620_, L_628_forvar1)
						end
					else
						if val4.FastAttack and val4.AttackMob then
							for L_629_forvar0, L_630_forvar1 in ipairs(L_553_func(L_613_.Position)) do
								table.insert(L_620_, L_630_forvar1)
							end
						end
					end
				end
				if val4.FastAttack and val4.AttackPlayer then
					for L_631_forvar0, L_632_forvar1 in ipairs(L_66_func(L_613_.Position)) do
						table.insert(L_620_, L_632_forvar1)
					end
				end
				local L_622_ = val4.AutoFactory and val29
				if # L_620_ == 0 and not L_622_ then
					return
				else
					local L_633_ = os.clock()
					local L_634_ = L_81_func()
					local L_635_ = L_634_
					L_635_ = L_634_ and math.clamp((tonumber(val4.FastAttackDelay)) or 0.05, 0, 0.25)
					local L_636_ = L_635_
					L_636_ = L_635_ or math.clamp((tonumber(val4.FastAttackDelay)) or 0.05, 0, 5)
					if L_633_ - val32 >= L_636_ then
						val32 = L_633_
						L_552_func(L_620_)
					end
					return
				end
			end
		end
	end)
	runService.Heartbeat:Connect(function(L_637_arg0)
		if val4.AutoSpawnKatakuri then
			L_52_func()
		end
		if val4.AutoHaki or L_81_func() then
			L_72_func()
		end
		if val4.AutoKen then
			L_99_func()
		end
		local L_638_ = localPlayer.Character
		local L_639_ = L_638_ and L_638_:FindFirstChild("HumanoidRootPart")
		local L_640_ = L_638_
		L_640_ = L_638_ and L_638_:FindFirstChildOfClass("Humanoid")
		local L_641_ = not L_638_
		local L_642_ = L_640_
		local L_643_ = L_641_
		if not L_641_ then
			local L_644_ = not L_639_
			local L_645_ = L_644_
			if not L_644_ then
				L_645_ = not L_642_ or L_642_.Health <= 0
			end
			L_643_ = L_645_
		end
		if L_643_ then
			val29 = false
			val28 = {}
			if val9.ClickTpTarget then
				L_37_func(false)
				L_27_func()
			end
			return
		else
			if (L_81_func()) then
				if val9.ClickTpTarget then
					L_37_func(false)
					L_27_func()
				end
				::L7375757::
				if not (L_81_func()) then
					val29 = false
					val28 = {}
					L_60_func(L_639_)
					return
				else
					L_84_func(L_639_)
					local L_646_ = math.clamp((tonumber(val4.FarmDistance)) or 20, 10, 30)
					local L_647_ = math.clamp((tonumber(val4.TweenSpeed)) or 350, 50, 600)
					local L_648_ = math.clamp((tonumber(val4.InstantTpDistance)) or 120, 1, 120)
					L_60_func(L_639_)
					local L_649_ = L_80_func(L_642_)
					if val4.KillAfterTrial then
						if not val9.TrialArenaAnchor then
							val9.TrialArenaAnchor = L_639_.Position
						end
						local L_650_ = L_642_.MaxHealth > 0 and L_642_.Health / L_642_.MaxHealth or 1
						if L_650_ < 0.35 then
							val9.TrialRetreating = true
						else
							if val9.TrialRetreating and L_650_ >= 0.75 then
								val9.TrialRetreating = false
								val9.TrialHealSpot = nil
							end
						end
						local L_651_ = L_63_func(L_639_.Position)
						local L_652_ = L_651_ and L_651_.hrp and L_651_.hrp.Position or val9.TrialArenaAnchor
						if val9.TrialRetreating then
							if not L_649_ then
								local L_653_ = os.clock()
								local L_654_ = not val9.TrialHealSpot
								local L_655_ = L_654_
								if not L_654_ then
									L_655_ = (L_639_.Position - val9.TrialHealSpot).Magnitude <= 6 or L_653_ - val9.LastTrialHealMove >= 1.4
								end
								if L_655_ then
									val9.TrialHealSpot = L_79_func(L_639_.Position)
									val9.LastTrialHealMove = L_653_
								end
								L_550_func(
                  L_638_, L_639_, val9.TrialHealSpot, L_652_, L_647_, L_648_, L_637_arg0, true)
							end
							val29 = false
							val28 = {}
							return
						else
							local L_656_ = L_651_
							if L_651_ then
								local L_657_ = L_651_.hrp
								local L_658_ = L_657_
								if L_657_ then
									L_658_ = L_651_.hum and L_651_.hum.Health > 0
								end
								L_656_ = L_658_
							end
							if L_656_ then
								local L_659_ = os.clock()
								if val4.AutoDodgeSkill and L_51_func(L_651_) then
									val9.DodgeUntil = math.max(val9.DodgeUntil, L_659_ + 0.65)
								end
								local L_660_ = L_651_.hrp.Position
								if not L_649_ then
									if val4.AutoDodgeSkill and L_659_ < val9.DodgeUntil then
										L_550_func(
                      L_638_, L_639_, L_48_func(L_651_, L_639_.Position, L_646_), L_660_, L_647_, L_648_, L_637_arg0, true)
										val29 = false
										val28 = {}
										return
									else
										L_550_func(
                      L_638_, L_639_, L_660_ + (Vector3.new(0, L_646_, 0)), L_660_, L_647_, L_648_, L_637_arg0, true)
										::L8162540::
										if (L_639_.Position - L_660_).Magnitude <= (math.max(L_646_ + 50, 85)) then
											val28 = {
												L_651_
											}
											val29 = true
										else
											val29 = false
											val28 = {}
										end
										::L1867811::
										return
									end
								else
									goto L8162540
								end
							else
								if not L_649_ then
									L_550_func(
                    L_638_, L_639_, val9.TrialArenaAnchor + (Vector3.new(0, 12, 0)), val9.TrialArenaAnchor, L_647_, L_648_, L_637_arg0, true)
								end
								val29 = false
								val28 = {}
								goto L1867811
							end
						end
					else
						if val4.AutoFactory then
							if not L_649_ then
								L_550_func(
                  L_638_, L_639_, vector5, vector5 + (Vector3.new(0, 0, -5)), L_647_, L_648_, L_637_arg0, true)
							end
							val28 = L_553_func(L_639_.Position)
							val29 = true
							return
						else
							if val4.AutoKillDarkbeard then
								if not val9.DarkbeardCoordDone then
									if (L_639_.Position - vector3).Magnitude > 12 then
										if not L_649_ then
											L_550_func(
                        L_638_, L_639_, vector3, vector3, L_647_, L_648_, L_637_arg0, true)
										end
										val29 = false
										val28 = {}
										return
									else
										val9.DarkbeardCoordDone = true
										if not L_649_ then
											L_639_.AssemblyLinearVelocity = Vector3.zero
										end
										::L5080008::
										val310 = L_97_func(L_639_.Position, val8)
										val311 = val310
										if val310 then
											local L_661_ = val310.hrp
											local L_662_ = L_661_
											if L_661_ then
												L_662_ = val310.hum and val310.hum.Health > 0
											end
											val311 = L_662_
										end
										if val311 then
											local L_663_ = os.clock()
											if val4.AutoDodgeSkill and L_51_func(val310) then
												val9.DodgeUntil = math.max(val9.DodgeUntil, L_663_ + 0.65)
											end
											local L_664_ = val310.hrp.Position
											if not L_649_ then
												if val4.AutoDodgeSkill and L_663_ < val9.DodgeUntil then
													L_550_func(
                            L_638_, L_639_, L_48_func(val310, L_639_.Position, L_646_), L_664_, L_647_, L_648_, L_637_arg0, true)
													val29 = false
													val28 = {}
													return
												else
													L_550_func(
                            L_638_, L_639_, L_664_ + (Vector3.new(0, L_646_, 0)), L_664_, L_647_, L_648_, L_637_arg0, true)
													::L6903223::
													if (L_639_.Position - L_664_).Magnitude <= 120 then
														val28 = {
															val310
														}
														val29 = true
													else
														val29 = false
														val28 = {}
													end
													::L9347353::
													return
												end
											else
												goto L6903223
											end
										else
											if not L_649_ then
												L_639_.AssemblyLinearVelocity = Vector3.zero
											end
											val29 = false
											val28 = {}
											goto L9347353
										end
									end
								else
									goto L5080008
								end
							else
								if val4.AutoPirateRaid then
									val320, val321 = L_78_func(L_639_.Position)
									if not val9.RaidLoopDone then
										local L_665_ = math.max(val9.RaidLoopRadius, 1)
										local L_666_ = math.max(2.2, L_647_ / L_665_)
										val9.RaidLoopAngle = val9.RaidLoopAngle + L_666_ * L_637_arg0
										if not L_649_ then
											L_550_func(L_638_, L_639_, vector4 + (Vector3.new((math.cos(val9.RaidLoopAngle)) * val9.RaidLoopRadius, 4, (math.sin(val9.RaidLoopAngle)) * val9.RaidLoopRadius)), vector4, L_647_, L_648_, L_637_arg0, true)
										end
										if val9.RaidLoopAngle >= math.pi * 2 then
											val9.RaidLoopDone = true
											val9.RaidLoopAngle = 0
										end
										val29 = false
										val28 = {}
										return
									else
										local L_667_ = val320
										if val320 then
											local L_668_ = val320.hrp
											local L_669_ = L_668_
											if L_668_ then
												L_669_ = val320.hum and val320.hum.Health > 0
											end
											L_667_ = L_669_
										end
										if L_667_ then
											local L_670_ = val320.hrp.Position
											if not L_649_ then
												L_550_func(
                          L_638_, L_639_, L_670_ + (Vector3.new(0, L_646_, 0)), L_670_, L_647_, L_648_, L_637_arg0, true)
											end
											if (L_639_.Position - L_670_).Magnitude <= 120 and # val321 > 0 then
												val28 = val321
												val29 = true
											else
												val29 = false
												val28 = {}
											end
										else
											val29 = false
											val28 = {}
											if not L_649_ then
												L_550_func(
                          L_638_, L_639_, vector4 + (Vector3.new(0, 6, 0)), vector4, L_647_, L_648_, L_637_arg0, true)
											end
										end
										return
									end
								else
									if val4.AutoKillRipIndra then
										if not val9.RipIndraCoordDone then
											if (L_639_.Position - vector2).Magnitude > 12 then
												if not L_649_ then
													L_550_func(
                            L_638_, L_639_, vector2, vector2, L_647_, L_648_, L_637_arg0, true)
												end
												val29 = false
												val28 = {}
												return
											else
												val9.RipIndraCoordDone = true
												if not L_649_ then
													L_639_.AssemblyLinearVelocity = Vector3.zero
												end
												::L14453477::
												val308 = L_97_func(L_639_.Position, val7)
												val309 = val308
												if val308 then
													local L_671_ = val308.hrp
													local L_672_ = L_671_
													if L_671_ then
														L_672_ = val308.hum and val308.hum.Health > 0
													end
													val309 = L_672_
												end
												if val309 then
													local L_673_ = os.clock()
													if val4.AutoDodgeSkill and L_51_func(val308) then
														val9.DodgeUntil = math.max(val9.DodgeUntil, L_673_ + 0.65)
													end
													local L_674_ = val308.hrp.Position
													if not L_649_ then
														if val4.AutoDodgeSkill and L_673_ < val9.DodgeUntil then
															L_550_func(
                                L_638_, L_639_, L_48_func(val308, L_639_.Position, L_646_), L_674_, L_647_, L_648_, L_637_arg0, true)
															val29 = false
															val28 = {}
															return
														else
															L_550_func(
                                L_638_, L_639_, L_674_ + (Vector3.new(0, L_646_, 0)), L_674_, L_647_, L_648_, L_637_arg0, true)
															::L9911566::
															if (L_639_.Position - L_674_).Magnitude <= 120 then
																val28 = {
																	val308
																}
																val29 = true
															else
																val29 = false
																val28 = {}
															end
															::L14897502::
															return
														end
													else
														goto L9911566
													end
												else
													if not L_649_ then
														L_639_.AssemblyLinearVelocity = Vector3.zero
													end
													val29 = false
													val28 = {}
													goto L14897502
												end
											end
										else
											goto L14453477
										end
									else
										if val4.AutoKillKatakuri then
											local L_675_ = L_97_func(L_639_.Position, val6)
											if not val9.KataGateEntered then
												if (L_639_.Position - vector).Magnitude > 10 then
													if not L_649_ then
														L_550_func(
                              L_638_, L_639_, vector, vector, L_647_, L_648_, L_637_arg0, true)
													end
													val29 = false
													val28 = {}
													return
												else
													L_70_func(L_639_)
													val9.KataGateEntered = true
													if not L_649_ then
														L_639_.AssemblyLinearVelocity = Vector3.zero
													end
													val29 = false
													val28 = {}
													return
												end
											else
												local L_676_ = L_675_
												if L_675_ then
													local L_677_ = L_675_.hrp
													local L_678_ = L_677_
													if L_677_ then
														L_678_ = L_675_.hum and L_675_.hum.Health > 0
													end
													L_676_ = L_678_
												end
												if L_676_ then
													local L_679_ = os.clock()
													if val4.AutoDodgeSkill and L_51_func(L_675_) then
														val9.DodgeUntil = math.max(val9.DodgeUntil, L_679_ + 0.55)
													end
													local L_680_ = L_675_.hrp.Position
													if not L_649_ then
														if val4.AutoDodgeSkill and L_679_ < val9.DodgeUntil then
															L_550_func(
                                L_638_, L_639_, L_48_func(L_675_, L_639_.Position, L_646_), L_680_, L_647_, L_648_, L_637_arg0, true)
															val29 = false
															val28 = {}
															return
														else
															L_550_func(
                                L_638_, L_639_, L_680_ + (Vector3.new(0, L_646_, 0)), L_680_, L_647_, L_648_, L_637_arg0, true)
															::L4720388::
															if (L_639_.Position - L_680_).Magnitude <= 120 then
																val28 = {
																	L_675_
																}
																val29 = true
															else
																val29 = false
																val28 = {}
															end
															::L10579727::
															return
														end
													else
														goto L4720388
													end
												else
													if not L_649_ then
														L_639_.AssemblyLinearVelocity = Vector3.zero
													end
													val29 = false
													val28 = {}
													goto L10579727
												end
											end
										else
											val29 = false
											val28 = {}
											return
										end
									end
								end
							end
						end
					end
				end
			else
				if val9.ClickTpTarget then
					val29 = false
					val28 = {}
					L_84_func(L_639_)
					local L_681_ = math.clamp((tonumber(val4.TweenSpeed)) or 350, 50, 600)
					local L_682_ = math.clamp((tonumber(val4.InstantTpDistance)) or 120, 1, 120)
					local L_683_ = val9.ClickTpTarget
					local L_684_ = val9.ClickTpLabel or "Target"
					if (L_550_func(
            L_638_, L_639_, L_683_, L_683_, L_681_, L_682_, L_637_arg0, true)) <= 3 then
						L_639_.AssemblyLinearVelocity = Vector3.zero
						L_37_func(false)
						L_27_func()
						L_34_func("Arrived: " .. L_684_, true)
					end
					return
				else
					goto L7375757
				end
			end
		end
	end)
end

L_90_func(val24, val25(), "MeoMC Hub Auto Farm Gui", function()
	L_34_func("MeoMC Hub Auto Farm Gui", true)
	task.spawn(function()
		local L_685_, L_686_ = pcall(function()
			loadstring(game:HttpGet("https://pastefy.app/NYBkhPgT/raw"))()
			return
		end)
		if not L_685_ then
			warn("MeoMC Hub Auto Farm Gui error: " .. (tostring(L_686_)))
		end
		return
	end)
	return
end)

L_92_func(val24, val25(), "Auto Spawn Katakuri", "AutoSpawnKatakuri", function(L_687_arg0)
	if L_687_arg0 then
		val9.LastGateOpenTry = 0
		L_52_func()
	end
	return
end)

L_92_func(val24, val25(), "Auto Kill Katakuri", "AutoKillKatakuri", function(L_688_arg0)
	local L_689_ = not L_688_arg0
	L_38_func()
	if L_689_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		local L_690_ = localPlayer.Character
		L_60_func(L_690_ and L_690_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_92_func(val24, val25(), "Auto Kill Rip indra", "AutoKillRipIndra", function(L_691_arg0)
	L_31_func()
	local L_692_ = not L_691_arg0
	if L_692_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		local L_693_ = localPlayer.Character
		L_60_func(L_693_ and L_693_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_92_func(val24, val25(), "Auto Farm Darkbeard", "AutoKillDarkbeard", function(L_694_arg0)
	local L_695_ = not L_694_arg0
	L_32_func()
	if L_695_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		local L_696_ = localPlayer.Character
		L_60_func(L_696_ and L_696_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_92_func(val24, val25(), "Auto Pirate Raid", "AutoPirateRaid", function(L_697_arg0)
	L_35_func()
	local L_698_ = not L_697_arg0
	if L_698_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		local L_699_ = localPlayer.Character
		L_60_func(L_699_ and L_699_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_92_func(val24, val25(), "Auto Factory", "AutoFactory", function(L_700_arg0)
	local L_701_ = not L_700_arg0
	if L_701_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		local L_702_ = localPlayer.Character
		L_60_func(L_702_ and L_702_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_92_func(val24, val25(), "Auto Store Fruit", "AutoStoreFruit", function(L_703_arg0)
	if L_703_arg0 then
		val9.LastStoreTry = 0
		pcall(L_44_func)
	end
	return
end)

L_91_func(val24, val25(), "Trial V4")

for L_704_forvar0, L_705_forvar1 in ipairs(val5) do
	L_89_func(val24, val25(), L_705_forvar1)
end

L_92_func(val24, val25(), "Kill Player After Trial", "KillAfterTrial", function(L_706_arg0)
	local L_707_ = localPlayer.Character
	local L_708_ = L_707_
	L_708_ = L_707_ and L_707_:FindFirstChild("HumanoidRootPart")
	local L_709_ = L_708_
	local L_710_ = L_706_arg0 and L_709_
	local L_711_ = not L_706_arg0
	L_36_func(L_710_ or nil)
	if L_711_ and not (L_81_func()) then
		val29 = false
		val28 = {}
		L_60_func(L_709_)
	end
	return
end)

L_92_func(val26, val27(), "Set Walk Speed", "SetWalkSpeed", function(L_712_arg0)
	L_95_func()
	if not L_712_arg0 then
		local L_713_ = localPlayer.Character
		L_84_func(L_713_ and L_713_:FindFirstChild("HumanoidRootPart"))
	end
	return
end)

L_93_func(val26, val27(), "Walk Speed", "WalkSpeedValue", 10, 250, 0, 1, val4.WalkSpeedValue)

L_92_func(val26, val27(), "Set Jump", "SetJump", function()
	L_88_func()
	return
end)

L_93_func(val26, val27(), "Jump", "JumpValue", 10, 150, 0, 1, val4.JumpValue)

L_92_func(val26, val27(), "NoClip", "NoClip", function()
	val30 = nil
	L_98_func()
	return
end)

L_93_func(val26, val27(), "Tween Speed", "TweenSpeed", 50, 600, 0, 25, val4.TweenSpeed)
L_93_func(val26, val27(), "Farm Distance", "FarmDistance", 10, 30, 0, 1, val4.FarmDistance)

L_92_func(val26, val27(), "Instant Teleportation", "InstantTeleportation")

L_93_func(
  val26, val27(), "Instant TP Distance", "InstantTpDistance", 1, 120, 0, 5, val4.InstantTpDistance)

L_93_func(val26, val27(), "Fast Attack Delay", "FastAttackDelay", 0, 5, 2, 0.05, val4.FastAttackDelay)

L_92_func(val26, val27(), "Fast Attack", "FastAttack", function(L_714_arg0)
	if not L_714_arg0 then
		val32 = 0
	end
	return
end)

L_92_func(val26, val27(), "Attack Mob", "AttackMob")
L_92_func(val26, val27(), "Attack Player", "AttackPlayer")

do
	L_92_func(val26, val27(), "Auto Dodge Skill", "AutoDodgeSkill", function(L_720_arg0)
		if not L_720_arg0 then
			val9.DodgeUntil = 0
		end
		return
	end)
	L_92_func(val26, val27(), "Auto Haki", "AutoHaki", function(L_721_arg0)
		if L_721_arg0 then
			val19 = 0
			L_72_func()
		end
		return
	end)
	L_92_func(val26, val27(), "Auto Ken", "AutoKen", function(L_722_arg0)
		if L_722_arg0 then
			val31 = 0
			L_99_func()
		end
		return
	end)
	L_92_func(val26, val27(), "Auto Turn On V4", "AutoTurnOnV4", function(L_723_arg0)
		if L_723_arg0 then
			val9.LastV4Try = 0
			pcall(L_96_func)
		end
		return
	end)
	val24.CanvasSize = UDim2.new(0, 0, 0, val24.UIListLayout.AbsoluteContentSize.Y + 14)
	val26.CanvasSize = UDim2.new(0, 0, 0, val26.UIListLayout.AbsoluteContentSize.Y + 14)
	L_46_func(true)
	L_82_func(false)
	local L_715_ = os.clock()
	local L_716_ = 0
	local L_717_ = L_715_
	local L_718_ = 60
	runService.RenderStepped:Connect(function()
		L_716_ = L_716_ + 1
		local L_724_ = os.clock()
		if L_724_ - L_717_ >= 1 then
			L_718_ = math.max(1, math.floor(L_716_ / (L_724_ - L_717_)))
			L_716_ = 0
			L_717_ = L_724_
		end
		return
	end)
	local function L_719_func(L_725_arg0)
		local L_726_ = math.max(0, math.floor(L_725_arg0 / 60))
		if L_726_ < 60 then
			return L_726_ .. "m"
		else
			return string.format("%dh %dm", math.floor(L_726_ / 60), L_726_ % 60)
		end
	end
	task.spawn(function()
		while val13.Parent do
			if not val3 then
				iterate()
			end
			pcall(function()
				val20.Text = os.date("%H:%M:%S", math.floor(os.time()))
				return
			end)
			val21.Text = L_719_func(workspace.DistributedGameTime or 0)
			local L_727_
			function v6319()
				local L_728_ = stats:FindFirstChild("PerformanceStats")
				local L_729_ = L_728_
				if L_728_ then
					L_729_ = stats.PerformanceStats:FindFirstChild("Ping")
				end
				local L_730_ = L_729_
				if L_730_ and (typeof(L_730_.GetValue)) == "function" then
					L_727_ = (tonumber(L_730_.GetValue())) or 0
				end
				return
			end
			L_727_ = 0
			if L_727_ <= 0 then
				pcall(function()
					L_727_ = ((localPlayer:GetNetworkPing()) or 0) * 1000
					return
				end)
			end
			val22.Text = (math.max(0, math.floor(L_727_ + 0.5))) .. "ms"
			val23.Text = tostring(L_718_)
			task.wait(1)
		end
		return
	end)
end

print("MeoMC Hub Unified Borders Ready!")