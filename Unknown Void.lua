local _0x1 = 12187369046
local _0x2 = Font.fromId(_0x1)
local _0x3 = {"icon", "three-dots", "person-plus", "gear", "flag", "tilt", "roblox", "delta"}

local _0x4 = function(_0x5)
	local _0x6 = string.lower(_0x5.Name or "")
	local _0x7 = string.lower(_0x5.Text or "")
	for _, _0x8 in ipairs(_0x3) do
		if string.find(_0x6, _0x8, 1, true) or string.find(_0x7, _0x8, 1, true) then
			return true
		end
	end
	if string.match(_0x7, "^[%a]+%-[%a]+") then
		return true
	end
	return false
end

local _0x9 = function(_0x5)
	if not (_0x5:IsA("TextLabel") or _0x5:IsA("TextButton") or _0x5:IsA("TextBox")) then
		return
	end
	if _0x4(_0x5) then
		return
	end
	pcall(function()
		_0x5.FontFace = _0x2
	end)
end

do
	local _0xa = game:GetService("Players").LocalPlayer
	local _0xb = _0xa and _0xa:FindFirstChildWhichIsA("PlayerGui")
	if _0xb then
		for _, _0xc in ipairs(_0xb:GetDescendants()) do
			_0x9(_0xc)
		end
		_0xb.DescendantAdded:Connect(_0x9)
	end
end

local _0xd = game:GetService("CoreGui")
local _0xe = game:GetService("Players")
local _0xf = game:GetService("RunService")
local _0x10 = game:GetService("Workspace")
local _0x11 = game:GetService("MarketplaceService")
local _0x12 = game:GetService("TextChatService")
local _0x13 = game:GetService("ReplicatedStorage")
local _0x14 = game:GetService("UserInputService")
local _0x15 = game:GetService("Lighting")
local _0x16 = game:GetService("TweenService")
local _0x17 = game:GetService("SoundService")
local _0x18 = Font.new("rbxassetid://12187369046")
local _0x19 = _0xe.LocalPlayer
local _0x1a = _0x10.CurrentCamera
local _0x1b = _0x19:GetMouse()

local _0x1c = pcall(function() return _0xd end) and _0xd or _0x19:WaitForChild("PlayerGui")

local _0x1d = "rbxassetid://18755588842"

local _0x1e = function()
	pcall(function()
		local _0x1f = Instance.new("Sound")
		_0x1f.Name = "UIButtonClickSound"
		_0x1f.SoundId = _0x1d
		_0x1f.Volume = 1
		_0x1f.Parent = _0x17
		_0x1f:Play()
		_0x1f.Ended:Connect(function()
			_0x1f:Destroy()
		end)
		task.delay(5, function()
			if _0x1f and _0x1f.Parent then
				_0x1f:Destroy()
			end
		end)
	end)
end

local _0x20 = function(_0x21, _0x22)
	if typeof(getcustomasset) == "function" and typeof(game.HttpGet) == "function" then
		local _0x23, _0x24 = pcall(function()
			if typeof(writefile) == "function" then
				local _0x25 = game:HttpGet(_0x21)
				if _0x25 and #_0x25 > 0 then
					writefile(_0x22, _0x25)
					return getcustomasset(_0x22)
				end
			end
			return nil
		end)
		if _0x23 and _0x24 then
			return _0x24
		end
	end
	return _0x21
end

local _0x26 = function(_0x27)
	task.spawn(function()
		pcall(function()
			if _0x12.ChatVersion == Enum.ChatVersion.TextChatService then
				local _0x28 = _0x12.TextChannels:WaitForChild("RBXGeneral", 5)
				if _0x28 then
					_0x28:SendAsync(_0x27)
				end
			else
				local _0x29 = _0x13:WaitForChild("DefaultChatSystemChatEvents", 5)
				if _0x29 then
					local _0x2a = _0x29:FindFirstChild("SayMessageRequest")
					if _0x2a then
						_0x2a:FireServer(_0x27, "All")
					end
				end
			end
		end)
	end)
end

_0x26("hi")

local _0x2b = {}

local _0x2c = function(_0x2d, _0x2e, _0x2f)
	if not _0x2d or not (_0x2d:IsA("TextLabel") or _0x2d:IsA("TextButton") or _0x2d:IsA("TextBox")) then
		return
	end

	_0x2d.TextStrokeTransparency = 1

	local _0x30 = Instance.new("UIStroke")
	_0x30.Name = "RainbowTextStroke"
	_0x30.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	_0x30.Thickness = _0x2e or 1.45
	_0x30.Transparency = _0x2f or 0.08
	_0x30.Color = Color3.fromRGB(255, 255, 255)
	_0x30.Parent = _0x2d

	local _0x31 = Instance.new("UIGradient")
	_0x31.Name = "RainbowTextGradient"
	_0x31.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 75, 110)),
		ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 185, 70)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(110, 255, 140)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(80, 210, 255)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(165, 110, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 110))
	})
	_0x31.Parent = _0x30

	table.insert(_0x2b, _0x31)
	return _0x30, _0x31
end

local _0x32 = function(_0x33)
	_0x33.DescendantAdded:Connect(function(_0x34)
		if _0x34:IsA("TextLabel") or _0x34:IsA("TextButton") or _0x34:IsA("TextBox") then
			if _0x34.Name ~= "RoleLabel" and not _0x34:FindFirstChild("RainbowTextStroke") then
				task.defer(function()
					_0x2c(_0x34, 1.25, 0.1)
				end)
			end
		end
	end)
end

task.spawn(function()
	while true do
		local _0x35 = _0xf.RenderStepped:Wait()
		for _0x36 = #_0x2b, 1, -1 do
			local _0x37 = _0x2b[_0x36]
			if _0x37 and _0x37.Parent then
				_0x37.Rotation = (_0x37.Rotation + _0x35 * 140) % 360
			else
				table.remove(_0x2b, _0x36)
			end
		end
	end
end)

local _0x38 = function(_0x39, _0x3a, _0x3b)
	if not _0x39 then return end
	_0x16:Create(_0x39, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = _0x3b and Color3.fromRGB(72, 138, 255) or Color3.fromRGB(30, 40, 64),
		BackgroundTransparency = _0x3b and 0.28 or 0.54
	}):Play()
	if _0x3a then
		_0x16:Create(_0x3a, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Color = _0x3b and Color3.fromRGB(185, 225, 255) or Color3.fromRGB(255, 255, 255),
			Thickness = _0x3b and 1.65 or 1.2,
			Transparency = _0x3b and 0.08 or 0.32
		}):Play()
	end
end

local _0x3c = function(_0x3d, _0x3e, _0x3f)
	_0x3d.BackgroundColor3 = _0x3f and Color3.fromRGB(30, 40, 64) or Color3.fromRGB(16, 22, 38)
	_0x3d.BackgroundTransparency = _0x3f and 0.54 or 0.42

	local _0x40 = _0x3d:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", _0x3d)
	_0x40.CornerRadius = UDim.new(0, _0x3e or 12)

	local _0x41 = _0x3d:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", _0x3d)
	_0x41.Rotation = 135
	_0x41.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(150, 188, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 125, 235))
	})
	_0x41.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, _0x3f and 0.28 or 0.20),
		NumberSequenceKeypoint.new(0.5, _0x3f and 0.56 or 0.48),
		NumberSequenceKeypoint.new(1, _0x3f and 0.34 or 0.28)
	})

	local _0x42 = _0x3d:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", _0x3d)
	_0x42.Thickness = _0x3f and 1.4 or 2.0
	_0x42.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	_0x42.Color = Color3.fromRGB(255, 255, 255)
	_0x42.Transparency = _0x3f and 0.28 or 0.16

	local _0x43 = _0x42:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", _0x42)
	_0x43.Rotation = 45
	_0x43.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(165, 205, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
	})

	if _0x3f and _0x3d:IsA("GuiButton") then
		_0x3d.AutoButtonColor = false
		_0x3d.MouseEnter:Connect(function()
			_0x16:Create(_0x3d, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundTransparency = math.max(_0x3d.BackgroundTransparency - 0.14, 0.22)
			}):Play()
			_0x16:Create(_0x42, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Transparency = 0.10
			}):Play()
		end)
		_0x3d.MouseLeave:Connect(function()
			_0x16:Create(_0x3d, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundTransparency = math.min(_0x3d.BackgroundTransparency + 0.14, 0.54)
			}):Play()
			_0x16:Create(_0x42, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Transparency = 0.28
			}):Play()
		end)
	end

	return _0x42
end

local _0x44 = function(_0x45, _0x46, _0x47)
	_0x1e()
	_0x45.ClipsDescendants = true

	local _0x48 = _0x16:Create(_0x45, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundTransparency = 0.34
	})
	local _0x49 = _0x16:Create(_0x45, TweenInfo.new(0.45, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
		BackgroundTransparency = 0.54
	})
	_0x48:Play()
	_0x48.Completed:Connect(function()
		_0x49:Play()
	end)

	local _0x4a = _0x45.AbsolutePosition
	local _0x4b = _0x45.AbsoluteSize
	local _0x4c = (_0x46 and (_0x46 - _0x4a.X)) or (_0x4b.X / 2)
	local _0x4d = (_0x47 and (_0x47 - _0x4a.Y)) or (_0x4b.Y / 2)

	local _0x4e = Instance.new("Frame", _0x45)
	_0x4e.AnchorPoint = Vector2.new(0.5, 0.5)
	_0x4e.Position = UDim2.new(0, _0x4c, 0, _0x4d)
	_0x4e.Size = UDim2.new(0, 4, 0, 4)
	_0x4e.BackgroundColor3 = Color3.fromRGB(220, 240, 255)
	_0x4e.BackgroundTransparency = 0.20
	_0x4e.ZIndex = _0x45.ZIndex + 3
	_0x4e.BorderSizePixel = 0

	local _0x4f = Instance.new("UICorner", _0x4e)
	_0x4f.CornerRadius = UDim.new(1, 0)

	local _0x50 = Instance.new("UIStroke", _0x4e)
	_0x50.Color = Color3.fromRGB(255, 255, 255)
	_0x50.Thickness = 1.5
	_0x50.Transparency = 0.16

	local _0x51 = math.max(_0x4b.X, _0x4b.Y) * 2.4
	local _0x52 = _0x16:Create(_0x4e, TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, _0x51, 0, _0x51),
		BackgroundTransparency = 1
	})
	local _0x53 = _0x16:Create(_0x50, TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		Transparency = 1
	})

	_0x52:Play()
	_0x53:Play()
	_0x52.Completed:Connect(function()
		_0x4e:Destroy()
	end)
end

local _0x54 = function()
	local _0x55 = os.clock()
	while (os.clock() - _0x55) < 0.3 do
	end

	_0x26("Unknown")

	if _0x1c:FindFirstChild("LimitedEditionUI") then
		_0x1c:FindFirstChild("LimitedEditionUI"):Destroy()
	end

	local _0x56 = Instance.new("ScreenGui")
	_0x56.Name = "LimitedEditionUI"
	_0x56.ResetOnSpawn = false
	_0x56.Parent = _0x1c
	_0x32(_0x56)

	local _0x57 = false
	local _0x58 = false
	local _0x59 = false
	local _0x5a = false
	local _0x5b = false
	local _0x5c = false
	local _0x5d = false
	local _0x5e = false
	local _0x5f = false
	local _0x60 = false
	local _0x61 = 16
	local _0x62 = 50
	local _0x63 = 16
	local _0x64 = false
	local _0x65 = false
	local _0x66 = false
	local _0x67 = false
	local _0x68 = false
	local _0x69 = true
	local _0x6a = 144
	local _0x6b = (_0x10.CurrentCamera and _0x10.CurrentCamera.FieldOfView) or 70
	local _0x6c = nil
	local _0x6d = nil
	local _0x6e = 50
	local _0x6f = 250.67
	local _0x70 = false

	local _0x15d = function(_0x15e)
		if not _0x15e then return _0x63 end
		local _0x15f = _0x15e:FindFirstChild("HumanoidRootPart")
		if _0x15f and _0x15f:IsA("BasePart") then
			local _0x160 = Vector3.new(_0x15f.AssemblyLinearVelocity.X, 0, _0x15f.AssemblyLinearVelocity.Z).Magnitude
			if _0x160 > 0.5 then
				return _0x160
			end
		end
		local _0x161 = _0x15e:FindFirstChildOfClass("Humanoid")
		return (_0x161 and _0x161.WalkSpeed) or _0x63
	end

	local _0x157 = function(_0x158)
		if not _0x158 then return end
		pcall(function()
			_0x158.WalkSpeed = _0x58 and _0x6f or _0x63
		end)
	end

	local _0x159 = function(_0x15a)
		if not _0x15a then return end
		_0x157(_0x15a)
		_0x15a:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if _0x58 and not _0x70 then
				if math.abs(_0x15a.WalkSpeed - _0x6f) > 0.05 then
					pcall(function()
						_0x15a.WalkSpeed = _0x6f
					end)
				end
			end
		end)
	end

	if _0x19.Character then
		local _0x15b = _0x19.Character:FindFirstChildOfClass("Humanoid")
		if _0x15b then _0x159(_0x15b) end
	end
	_0x19.CharacterAdded:Connect(function(_0x77)
		local _0x15b = _0x77:WaitForChild("Humanoid", 5)
		if _0x15b then
			_0x159(_0x15b)
			if _0x58 then
				task.defer(function()
					_0x157(_0x15b)
				end)
			end
		end
	end)

	local _0x71 = {
		targetPartMode = "Head",
		fovCircleEnabled = false,
		fovRadius = 150,
		autoShootEnabled = false
	}

	local _0x72 = 160

	local _0x73 = function(_0x74)
		if not _0x74 then return true end
		if _0x74 == _0x19 then return true end
		local _0x75 = _0x19:GetAttribute("TeamId")
		local _0x76 = _0x74:GetAttribute("TeamId")
		if _0x75 ~= nil and _0x76 ~= nil then
			return _0x75 == _0x76
		end
		if _0x19.Team and _0x74.Team then
			return _0x19.Team == _0x74.Team
		end
		local _0x77 = _0x74.Character
		if _0x77 then
			for _, _0x78 in ipairs(_0x77:GetChildren()) do
				if _0x78:IsA("Highlight") and _0x78.Name ~= "EspHighlight" then
					return true
				end
			end
		end
		return false
	end

	local _0x79 = function(_0x74)
		local _0x75 = _0x19:GetAttribute("TeamId")
		local _0x76 = _0x74:GetAttribute("TeamId")
		local _0x7a = _0x19:HasTag("InMatch")
		local _0x7b = _0x74:HasTag("InMatch")
		if _0x75 ~= nil or _0x76 ~= nil then
			if _0x75 == nil or _0x76 == nil then
				return false
			end
		end
		if _0x7a and not _0x7b then
			return false
		end
		return true
	end

	local _0x7c = function(_0x7d)
		local _0x7e = _0x19.Character and _0x19.Character:FindFirstChild("HumanoidRootPart")
		if not _0x7e or not _0x7d then return math.huge end
		return (_0x7d.Position - _0x7e.Position).Magnitude
	end

	local _0x7f = function(_0x74, _0x80)
		if not _0x74 or _0x74 == _0x19 then return false end
		if _0x73(_0x74) then return false end
		if not _0x79(_0x74) then return false end
		if _0x74:HasTag("Eliminated") then return false end

		local _0x77 = _0x74.Character
		if not _0x77 or not _0x77.Parent then return false end

		local _0x81 = _0x77:FindFirstChildOfClass("Humanoid")
		local _0x7d = _0x77:FindFirstChild("HumanoidRootPart")
		if not _0x81 or not _0x7d or _0x81.Health <= 0 or _0x81:GetState() == Enum.HumanoidStateType.Dead then
			return false
		end

		if _0x80 and _0x7c(_0x7d) > _0x80 then return false end
		return true
	end

	local _0x82 = function(_0x74, _0x77, _0x80)
		if not _0x74 or _0x74 == _0x19 then return false end
		if _0x73(_0x74) then return false end
		if not _0x79(_0x74) then return false end
		if _0x74:HasTag("Eliminated") then return false end

		local _0x83 = _0x77 or _0x74.Character
		if not _0x83 or not _0x83.Parent then return false end

		local _0x81 = _0x83:FindFirstChildOfClass("Humanoid")
		local _0x7d = _0x83:FindFirstChild("HumanoidRootPart")
		if not _0x81 or not _0x7d or _0x81.Health <= 0 or _0x81:GetState() == Enum.HumanoidStateType.Dead then
			return false
		end

		if _0x80 and _0x7c(_0x7d) > _0x80 then return false end
		return true
	end

	local _0x84 = function(_0x85)
		if not _0x85 or not _0x85:IsA("BasePart") then return false end
		local _0x86 = _0x85.FindFirstAncestorOfClass(_0x85, "Model")
		if not _0x86 then return false end

		local _0x77 = _0x19.Character
		local _0x87 = _0x77 and _0x77:FindFirstChild("Head")
		local _0x88 = _0x87 and _0x87.Position or (_0x10.CurrentCamera and _0x10.CurrentCamera.CFrame.Position)
		if not _0x88 then return false end

		local _0x89 = RaycastParams.new()
		_0x89.FilterType = Enum.RaycastFilterType.Exclude
		local _0x8a = {}
		if _0x77 then table.insert(_0x8a, _0x77) end
		if _0x10.CurrentCamera then table.insert(_0x8a, _0x10.CurrentCamera) end
		_0x89.FilterDescendantsInstances = _0x8a
		_0x89.IgnoreWater = true

		local _0x8b = _0x85.Position - _0x88
		local _0x8c = workspace:Raycast(_0x88, _0x8b, _0x89)

		if not _0x8c or not _0x8c.Instance then
			return false
		end

		local _0x8d = _0x8c.Instance:FindFirstAncestorOfClass("Model")
		return _0x8d == _0x86
	end

	local _0x8e = function()
		local _0x8f = nil
		local _0x90 = math.huge

		local _0x91 = _0x19.Character
		local _0x92 = _0x91 and _0x91:FindFirstChild("HumanoidRootPart")
		if not _0x92 then return nil end

		local _0x93 = _0x10.CurrentCamera or _0x1a
		local _0x94 = Vector2.new(_0x1b.X, _0x1b.Y)

		for _, _0x74 in ipairs(_0xe:GetPlayers()) do
			if _0x7f(_0x74, _0x72) and not _0x73(_0x74) then
				local _0x77 = _0x74.Character
				local _0x85 = (_0x71.targetPartMode == "Head") and _0x77:FindFirstChild("Head") or _0x77:FindFirstChild("HumanoidRootPart")

				if _0x85 and _0x84(_0x85) then
					if _0x71.fovCircleEnabled and _0x93 then
						local _0x95, _0x96 = _0x93:WorldToViewportPoint(_0x85.Position)
						if _0x96 then
							local _0x97 = (Vector2.new(_0x95.X, _0x95.Y) - _0x94).Magnitude
							if _0x97 <= _0x71.fovRadius and _0x97 < _0x90 then
								_0x90 = _0x97
								_0x8f = { Position = _0x85.Position, Part = _0x85 }
							end
						end
					else
						local _0x98 = (_0x92.Position - _0x85.Position).Magnitude
						if _0x98 < _0x90 then
							_0x90 = _0x98
							_0x8f = { Position = _0x85.Position, Part = _0x85 }
						end
					end
				end
			end
		end
		return _0x8f
	end

	task.spawn(function()
		while true do
			if _0x71.autoShootEnabled then
				pcall(function()
					local _0x99 = _0x8e()
					if _0x99 and _0x99.Part and _0x84(_0x99.Part) then
						local _0x9a = _0x99.Part:FindFirstAncestorOfClass("Model")
						local _0x9b = _0x9a and _0xe:GetPlayerFromCharacter(_0x9a)
						if _0x9b and not _0x73(_0x9b) and _0x82(_0x9b, _0x9a, _0x72) then
							local _0x9c = { Vector3.new(_0x99.Position.X, _0x99.Position.Y, _0x99.Position.Z), _0x99.Part }
							local _0x77 = _0x19.Character
							if _0x77 then
								local _0x9d = _0x77:FindFirstChildOfClass("Tool")
								if _0x9d then
									local _0x9e = _0x9d:FindFirstChild("ShootStart", true) or _0x9d:FindFirstChildOfClass("RemoteEvent")
									if _0x9e and _0x9e:IsA("RemoteEvent") then
										_0x9e:FireServer(unpack(_0x9c))
									end
								end
							end
						end
					end
				end)
			end
			_0xf.RenderStepped:Wait()
		end
	end)

	local _0x9f = function()
		if not _0x69 then return end
		local _0x93 = _0x10.CurrentCamera
		if _0x93 and _0x93.FieldOfView ~= _0x6a then
			pcall(function()
				_0x93.FieldOfView = _0x6a
			end)
		end
	end

	_0x9f()
	_0x10:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		_0x1a = _0x10.CurrentCamera
		_0x9f()
	end)

	local _0xa0 = Color3.fromRGB(130, 130, 130)
	local _0xa1 = Vector3.new(40, 40, 40)
	local _0xa2 = setmetatable({}, { __mode = "k" })

	local _0xa3 = function(_0x77)
		if not _0x77 or not _0x77.Parent then return false end
		local _0x81 = _0x77:FindFirstChildOfClass("Humanoid")
		if not _0x81 then return false end
		if _0x81.Health <= 0 or _0x81:GetState() == Enum.HumanoidStateType.Dead then
			return false
		end
		return true
	end

	local _0xa4 = function(_0x77)
		if not _0x77 then return end
		local _0x7d = _0x77:FindFirstChild("HumanoidRootPart")
		if not _0x7d or not _0x7d:IsA("BasePart") then return end

		local _0xa5 = _0xa2[_0x7d]
		if _0xa5 then
			pcall(function()
				_0x7d.Size = _0xa5.Size
				_0x7d.Transparency = _0xa5.Transparency
				_0x7d.Color = _0xa5.Color
				_0x7d.Material = _0xa5.Material
				_0x7d.CanCollide = _0xa5.CanCollide
				_0x7d.Massless = _0xa5.Massless
			end)
			_0xa2[_0x7d] = nil
		end
	end

	local _0xa6 = function()
		for _, _0xa7 in ipairs(_0xe:GetPlayers()) do
			if _0xa7 ~= _0x19 and _0xa7.Character then
				_0xa4(_0xa7.Character)
			end
		end
	end

	local _0xa8 = function(_0x77)
		if not _0x77 or not _0xa3(_0x77) then
			_0xa4(_0x77)
			return
		end
		local _0x7d = _0x77:FindFirstChild("HumanoidRootPart")
		if not _0x7d or not _0x7d:IsA("BasePart") then return end

		if not _0xa2[_0x7d] then
			_0xa2[_0x7d] = {
				Size = _0x7d.Size,
				Transparency = _0x7d.Transparency,
				Color = _0x7d.Color,
				Material = _0x7d.Material,
				CanCollide = _0x7d.CanCollide,
				Massless = _0x7d.Massless
			}
		end

		pcall(function()
			_0x7d.Massless = true
			_0x7d.Size = _0xa1
			_0x7d.Transparency = 0.65
			_0x7d.Color = _0xa0
			_0x7d.Material = Enum.Material.SmoothPlastic
			_0x7d.CanCollide = false
		end)
	end

	local _0xa9 = function()
		for _, _0xa7 in ipairs(_0xe:GetPlayers()) do
			if _0xa7 ~= _0x19 then
				local _0x77 = _0xa7.Character
				if _0x77 then
					local _0xaa = _0x82(_0xa7, _0x77)
					if _0x68 and _0xaa then
						_0xa8(_0x77)
					else
						_0xa4(_0x77)
					end
				end
			end
		end
	end

	local _0xab = 0

	local _0xac = function(_0x77)
		if not _0x77 then return end
		local _0xad = _0x77:FindFirstChild("RainbowESP")
		if not _0xad then
			_0xad = Instance.new("Highlight")
			_0xad.Name = "RainbowESP"
			_0xad.FillTransparency = 0.3
			_0xad.OutlineTransparency = 0
			_0xad.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			_0xad.Parent = _0x77
		end
	end

	local _0xae = function(_0x77)
		if not _0x77 then return end
		local _0xad = _0x77:FindFirstChild("RainbowESP")
		if _0xad then _0xad:Destroy() end
		local _0xaf = _0x77:FindFirstChild("UnknownESP")
		if _0xaf then _0xaf:Destroy() end
		local _0x87 = _0x77:FindFirstChild("Head")
		local _0xb0 = _0x87 and _0x87:FindFirstChild("UnknownTag")
		if _0xb0 then _0xb0:Destroy() end
	end

	local _0xb1 = function()
		for _, _0xa7 in ipairs(_0xe:GetPlayers()) do
			if _0xa7 ~= _0x19 and _0xa7.Character then
				_0xae(_0xa7.Character)
			end
		end
	end

	local _0xb2 = function(_0xb3)
		if _0xb3 == _0x19 then return end

		if _0xb3.Character and _0x5a then
			_0xac(_0xb3.Character)
		end

		_0xb3.CharacterAdded:Connect(function(_0x77)
			if _0x5a then
				task.wait(0.1)
				if _0x5a and _0x77 and _0x77.Parent then
					_0xac(_0x77)
				end
			end
		end)
	end

	for _, _0xb4 in ipairs(_0xe:GetPlayers()) do
		_0xb2(_0xb4)
	end

	_0xe.PlayerAdded:Connect(_0xb2)

	_0xf.Heartbeat:Connect(function(_0xb5)
		if not _0x5a then return end

		_0xab = (_0xab + _0xb5 * 0.4) % 1
		local _0xb6 = Color3.fromHSV(_0xab, 0.9, 1)

		for _, _0xb4 in ipairs(_0xe:GetPlayers()) do
			if _0xb4 ~= _0x19 and _0xb4.Character then
				local _0xad = _0xb4.Character:FindFirstChild("RainbowESP")
				if _0xad then
					_0xad.FillColor = _0xb6
					_0xad.OutlineColor = _0xb6
				end
			end
		end
	end)

	local _0xb7 = _0x15.ClockTime
	local _0xb8 = _0x15.Brightness
	local _0xb9 = _0x15.Ambient

	local _0xba = function()
		_0x67 = false
		if _0x6c then
			_0x6c:Disconnect()
			_0x6c = nil
		end
	end

	local _0xbb = function()
		_0xba()
		_0x67 = true

		task.spawn(function()
			pcall(function()
				local _0xbc = game:GetService("InsertService"):LoadAsset(123418794)
				if _0xbc and _0x67 then
					for _, _0x78 in ipairs(_0xbc:GetChildren()) do
						_0x78.Parent = _0x19.Backpack
					end
				end
			end)
		end)

		_0x6c = _0xf.RenderStepped:Connect(function()
			if not _0x67 then return end
			for _, _0xa7 in ipairs(_0xe:GetPlayers()) do
				if _0xa7 ~= _0x19 then
					local _0x77 = _0xa7.Character
					if _0x77 and _0x77:FindFirstChild("HumanoidRootPart") and _0x77:FindFirstChild("Humanoid") and _0x77.Humanoid.Health > 0 then
						if _0x19:DistanceFromCharacter(_0x77.HumanoidRootPart.Position) <= math.huge then
							local _0x9d = _0x19.Character and _0x19.Character:FindFirstChildOfClass("Tool")
							if _0x9d and _0x9d:FindFirstChild("Handle") then
								_0x9d:Activate()
								for _, _0xbd in ipairs(_0x77:GetChildren()) do
									if _0xbd:IsA("BasePart") then
										pcall(function()
											firetouchinterest(_0x9d.Handle, _0xbd, 0)
											firetouchinterest(_0x9d.Handle, _0xbd, 1)
										end)
									end
								end
							end
						end
					end
				end
			end
		end)
	end

	local _0xbe = 17
	local _0xbf = 9
	local _0xc0 = 15.67
	local _0xc1 = nil
	local _0xc2 = false

	local _0xc3 = function()
		_0x65 = false
		_G.FlickEnabled = false
		if _0xc1 then
			_0xc1:Disconnect()
			_0xc1 = nil
		end
	end

	local _0xc4 = function()
		if _G.SG_Cleanup then
			_G.SG_Cleanup()
		end
		if _0xc1 then
			_0xc1:Disconnect()
			_0xc1 = nil
		end

		local _0x93 = _0x10.CurrentCamera
		_0x93.FieldOfView = _0x69 and _0x6a or 120
		_G.FlickEnabled = true

		_0xc1 = _0xf.RenderStepped:Connect(function()
			if not _0x65 or not _G.FlickEnabled then return end

			local _0x77 = _0x19.Character
			local _0x7d = _0x77 and _0x77:FindFirstChild("HumanoidRootPart")
			local _0x81 = _0x77 and _0x77:FindFirstChildOfClass("Humanoid")

			if _0x7d and _0x81 then
				local _0xc5 = _0x81:GetState()
				local _0xc6 = (_0xc5 == Enum.HumanoidStateType.Jumping or _0xc5 == Enum.HumanoidStateType.Freefall)

				if _0xc6 then
					local _0xc7 = _0x93.CFrame.LookVector
					local _0xc8 = Vector3.new(_0xc7.X, 0, _0xc7.Z).Unit
					local _0xc9 = (_0x81.MoveDirection.Magnitude > 0) and _0x81.MoveDirection or _0xc8
					local _0xca = (_0x81.MoveDirection.Magnitude > 0) and _0xbf or _0xc0

					_0xc2 = not _0xc2
					local _0xcb = _0xc2 and _0xbe or -_0xbe

					_0x93.CFrame = _0x93.CFrame * CFrame.Angles(0, math.rad(_0xcb), 0)
					_0x7d.AssemblyLinearVelocity = _0x7d.AssemblyLinearVelocity + (_0xc9 * _0xca)
					_0x93.CFrame = _0x93.CFrame * CFrame.Angles(0, math.rad(-_0xcb), 0)
				end
			end
		end)
	end

	local _0xcc = _0xe.LocalPlayer
	local _0xcd = _0xcc.Character or _0xcc.CharacterAdded:Wait()
	local _0xce = _0xcd:WaitForChild("Humanoid")
	local _0xcf = _0xcd:WaitForChild("HumanoidRootPart")

	local _0xd0 = false
	local _0xd1 = 1
	local _0xd2
	local _0xd3

	local _0xd4 = function()
		if _0xd2 then _0xd2:Destroy() _0xd2 = nil end
		if _0xd3 then _0xd3:Destroy() _0xd3 = nil end
		if _0xce then
			_0xce.PlatformStand = false
		end
	end

	local _0xd5 = function()
		if not _0xcf or not _0xce then return end
		_0xd4()

		_0xd2 = Instance.new("BodyVelocity")
		_0xd2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		_0xd2.Velocity = Vector3.zero
		_0xd2.Parent = _0xcf

		_0xd3 = Instance.new("BodyGyro")
		_0xd3.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		_0xd3.P = 10000
		_0xd3.Parent = _0xcf

		_0xce.PlatformStand = true
	end

	_0xcc.CharacterAdded:Connect(function(_0x77)
		_0xcd = _0x77
		_0xce = _0x77:WaitForChild("Humanoid")
		_0xcf = _0x77:WaitForChild("HumanoidRootPart")
		if _0xd0 then
			_0xd5()
		end
	end)

	_0xf.RenderStepped:Connect(function()
		if _0xd0 and _0xcf and _0xce and _0xd2 and _0xd3 then
			local _0x93 = workspace.CurrentCamera
			local _0xd6 = _0xce.MoveDirection
			local _0xd7 = _0xcf.CFrame:VectorToObjectSpace(_0xd6)
			local _0xd8 =
				(_0xcf.CFrame.LookVector * -_0xd7.Z) +
				(_0xcf.CFrame.RightVector * _0xd7.X)
			if _0xd8.Magnitude > 0 then
				_0xd8 = _0xd8.Unit
			end
			local _0xd9 = _0xd1
			if _0xd1 == 1 then
				_0xd9 = 3
			end
			_0xd2.Velocity = _0xd8 * (_0xd9 * 20)
			_0xd3.CFrame = _0x93.CFrame
		end
	end)

	local _0xda = true
	local _0xdb = RaycastParams.new()
	_0xdb.FilterType = Enum.RaycastFilterType.Exclude

	local _0xdc = function()
		local _0x77 = _0x19.Character
		local _0xdd = _0x77 and _0x77:FindFirstChild("HumanoidRootPart")
		if not _0xdd then
			return nil
		end

		_0xdb.FilterDescendantsInstances = {_0x77}

		local _0xde = {
			_0xdd.CFrame.LookVector,
			-_0xdd.CFrame.LookVector,
			_0xdd.CFrame.RightVector,
			-_0xdd.CFrame.RightVector
		}

		local _0xdf = 2
		local _0xe0 = nil
		local _0xe1 = _0xdf + 1

		for _, _0x8b in ipairs(_0xde) do
			local _0x8c = _0x10:Raycast(_0xdd.Position, _0x8b * _0xdf, _0xdb)
			if _0x8c and _0x8c.Instance and _0x8c.Distance < _0xe1 then
				_0xe1 = _0x8c.Distance
				_0xe0 = _0x8c
			end
		end

		return _0xe0
	end

	local _0xe2 = function(_0xe3, _0xe4)
		local _0xe5 = Vector3.new(_0xe3.X, 0, _0xe3.Z)
		if _0xe5.Magnitude < 0.05 then
			return _0xe4
		end
		return _0xe5.Unit
	end

	_0x14.JumpRequest:Connect(function()
		if not _0x66 or not _0xda then
			return
		end

		local _0x77 = _0x19.Character
		local _0x81 = _0x77 and _0x77:FindFirstChildOfClass("Humanoid")
		local _0xdd = _0x77 and _0x77:FindFirstChild("HumanoidRootPart")
		local _0xe6 = _0x10.CurrentCamera
		if not (_0x81 and _0xdd and _0xe6) then
			return
		end

		local _0xe7 = _0xdc()
		if not _0xe7 then
			return
		end

		_0xda = false

		local _0xe8 = _0xe2(_0xdd.CFrame.LookVector, Vector3.new(0, 0, -1))
		local _0xe9 = _0xe2(_0xe7.Normal, _0xe8)
		local _0xea = _0xe2(_0xe6.CFrame.LookVector, _0xe9)

		local _0xeb = _0xe9:Cross(_0xea)
		local _0xec = math.sign(_0xeb.Y)
		if _0xec == 0 then
			_0xec = 1
		end

		local _0xed = CFrame.Angles(0, math.rad(45) * _0xec, 0) * _0xe9
		_0xdd.CFrame = CFrame.lookAt(_0xdd.Position, _0xdd.Position + _0xed)

		_0xf.Heartbeat:Wait()

		if _0x81:GetState() ~= Enum.HumanoidStateType.Dead then
			_0x81:ChangeState(Enum.HumanoidStateType.Jumping)
			local _0xee = -_0xe9
			_0xdd.CFrame = CFrame.lookAt(_0xdd.Position, _0xdd.Position + _0xee)
		end

		task.wait(0.15)
		_0xda = true
	end)

	local _0xef = function(_0xf0)
		getgenv().StretchFactor = _0xf0
		local _0x93 = workspace.CurrentCamera
		local _0xf1 = game:GetService("RunService")
		if not getgenv().StretchLoaded then
			getgenv().StretchLoaded = true
			_0xf1.RenderStepped:Connect(function()
				_0x93.CFrame = _0x93.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, getgenv().StretchFactor, 0, 0, 0, 1)
			end)
		end
	end

	local _0xf2 = Instance.new("TextButton", _0x56)
	_0xf2.Name = "MenuToggleButton"
	_0xf2.Size = UDim2.new(0, 146, 0, 54)
	_0xf2.Position = UDim2.new(0.05, 0, 0.08, 0)
	_0xf2.Text = "★ MENU"
	_0xf2.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0xf2.TextSize = 19
	_0xf2.FontFace = _0x18
	_0xf2.Active = true
	_0xf2.Draggable = true
	_0xf2.ClipsDescendants = true
	_0x3c(_0xf2, 16, true)
	_0x2c(_0xf2, 1.5, 0.08)

	local _0xf3 = Instance.new("ImageLabel", _0xf2)
	_0xf3.Name = "MenuButtonImage"
	_0xf3.Size = UDim2.new(1, 0, 1, 0)
	_0xf3.BackgroundTransparency = 1
	_0xf3.Image = _0x20(
		"https://cdn.discordapp.com/attachments/1569624625959272458/1576076067783843962/Cau_be_bi_an_duoi_trang_xanh.png?ex=6b0b9ab8&is=6b0a4938&hm=bdadc021d2a337a896d320c7ca9ff727d3a3c88dbe7e67f36fe651d83f10458b",
		"kpd150_menu_button.png"
	)
	_0xf3.ImageTransparency = 0.2
	_0xf3.ScaleType = Enum.ScaleType.Stretch
	_0xf3.ZIndex = 1
	Instance.new("UICorner", _0xf3).CornerRadius = UDim.new(0, 16)

	_0xf2.ZIndex = 2

	local _0xf4 = Instance.new("Frame", _0x56)
	_0xf4.Size = UDim2.new(0, 512, 0, 288)
	_0xf4.Position = UDim2.new(0.5, -256, 0.5, -144)
	_0xf4.Active = true
	_0xf4.Draggable = true
	_0xf4.ClipsDescendants = true
	_0x3c(_0xf4, 20, false)

	local _0xf5 = Instance.new("ImageLabel", _0xf4)
	_0xf5.Name = "BackgroundImage"
	_0xf5.AnchorPoint = Vector2.new(0, 0)
	_0xf5.Size = UDim2.new(1, 0, 1, 0)
	_0xf5.Position = UDim2.new(0, 0, 0, 0)
	_0xf5.BackgroundTransparency = 1
	_0xf5.Image = _0x20(
		"https://cdn.discordapp.com/attachments/1569624625959272458/1573527685328674987/4531aaf1-2cde-4bf7-b962-9282c5cfe210.png?ex=6b14ca5a&is=6b1378da&hm=9e34b3588414a903368c57dbef1a6648c4f6cfef1b9c6b4ae97e92b6f58e5caa",
		"kpd150_windows_wallpaper.png"
	)
	_0xf5.ImageTransparency = 0.05
	_0xf5.ScaleType = Enum.ScaleType.Stretch
	_0xf5.ZIndex = 1
	Instance.new("UICorner", _0xf5).CornerRadius = UDim.new(0, 20)

	local _0xf6 = Instance.new("Frame", _0xf4)
	_0xf6.Name = "LiquidGlassOverlay"
	_0xf6.Size = UDim2.new(1, 0, 1, 0)
	_0xf6.BackgroundColor3 = Color3.fromRGB(22, 32, 56)
	_0xf6.BackgroundTransparency = 0.82
	_0xf6.BorderSizePixel = 0
	_0xf6.ZIndex = 2
	Instance.new("UICorner", _0xf6).CornerRadius = UDim.new(0, 20)

	local _0xf7 = Instance.new("UIGradient", _0xf6)
	_0xf7.Rotation = 135
	_0xf7.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 190, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(85, 125, 235))
	})
	_0xf7.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.32),
		NumberSequenceKeypoint.new(0.5, 0.70),
		NumberSequenceKeypoint.new(1, 0.38)
	})

	local _0xf8 = Instance.new("Frame", _0xf4)
	_0xf8.Name = "GlassSheen"
	_0xf8.Size = UDim2.new(0.28, 0, 1.6, 0)
	_0xf8.Position = UDim2.new(-0.35, 0, -0.3, 0)
	_0xf8.Rotation = 22
	_0xf8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_0xf8.BackgroundTransparency = 0.88
	_0xf8.BorderSizePixel = 0
	_0xf8.ZIndex = 2
	local _0xf9 = Instance.new("UIGradient", _0xf8)
	_0xf9.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.35),
		NumberSequenceKeypoint.new(1, 1)
	})
	task.spawn(function()
		while _0xf4.Parent do
			_0xf8.Position = UDim2.new(-0.35, 0, -0.3, 0)
			local _0xfa = _0x16:Create(_0xf8, TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
				Position = UDim2.new(1.25, 0, -0.3, 0)
			})
			_0xfa:Play()
			_0xfa.Completed:Wait()
			task.wait(3.8)
		end
	end)

	local _0xfb = Instance.new("Frame", _0xf4)
	_0xfb.Name = "LiquidIndicator"
	_0xfb.Size = UDim2.new(0, 114, 0, 25)
	_0xfb.Position = UDim2.new(0, 14, 0, 46)
	_0xfb.BackgroundColor3 = Color3.fromRGB(135, 190, 255)
	_0xfb.BackgroundTransparency = 0.42
	_0xfb.Visible = false
	_0xfb.ZIndex = 2
	Instance.new("UICorner", _0xfb).CornerRadius = UDim.new(0, 8)

	local _0xfc = Instance.new("UIStroke", _0xfb)
	_0xfc.Thickness = 1.6
	_0xfc.Color = Color3.fromRGB(255, 255, 255)
	_0xfc.Transparency = 0.14

	local _0xfd = function(_0xfe, _0x46, _0x47)
		_0x44(_0xfe, _0x46, _0x47)

		local _0xff = _0xf4.AbsolutePosition
		local _0x100 = _0xfe.AbsolutePosition
		local _0x101 = _0xfe.AbsoluteSize

		local _0x102 = UDim2.new(0, _0x100.X - _0xff.X, 0, _0x100.Y - _0xff.Y)
		local _0x103 = UDim2.new(0, _0x101.X, 0, _0x101.Y)

		if not _0xfb.Visible then
			_0xfb.Position = _0x102
			_0xfb.Size = _0x103
			_0xfb.Visible = true
		else
			local _0x104 = _0x16:Create(_0xfb, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
				Position = _0x102,
				Size = _0x103,
				BackgroundTransparency = 0.34
			})
			_0x104:Play()
			task.delay(0.25, function()
				_0x16:Create(_0xfb, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
					BackgroundTransparency = 0.45
				}):Play()
			end)
		end
	end

	local _0x105 = Instance.new("TextButton", _0x56)
	_0x105.Name = "LagTriggerButton"
	_0x105.Size = UDim2.new(0, 174, 0, 60)
	_0x105.Position = UDim2.new(0.4, 0, 0.1, 0)
	_0x105.Text = "⚡ LAG 0.2S"
	_0x105.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x105.TextSize = 19
	_0x105.FontFace = _0x18
	_0x105.Visible = false
	_0x105.Active = true
	_0x105.Draggable = true
	_0x3c(_0x105, 16, true)
	_0x2c(_0x105, 1.4, 0.08)

	local _0x106 = Instance.new("Frame", _0xf4)
	_0x106.Size = UDim2.new(1, 0, 0, 40)
	_0x106.BackgroundTransparency = 1
	_0x106.ZIndex = 3

	local _0x107 = Instance.new("TextLabel", _0x106)
	_0x107.Size = UDim2.new(1, -130, 1, 0)
	_0x107.Position = UDim2.new(0, 16, 0, 2)
	_0x107.Text = "★ Limited Edition • Liquid Glass UI"
	_0x107.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x107.TextXAlignment = Enum.TextXAlignment.Left
	_0x107.BackgroundTransparency = 1
	_0x107.TextSize = 17
	_0x107.FontFace = _0x18
	_0x107.ZIndex = 3
	_0x2c(_0x107, 1.45, 0.08)

	local _0x108 = Instance.new("TextButton", _0x106)
	_0x108.Name = "MinimizeButton"
	_0x108.Size = UDim2.new(0, 36, 0, 25)
	_0x108.Position = UDim2.new(1, -50, 0.5, -12.5)
	_0x108.Text = "-"
	_0x108.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x108.TextSize = 14
	_0x108.FontFace = _0x18
	_0x108.ZIndex = 4
	_0x3c(_0x108, 8, true)
	_0x2c(_0x108, 1.2, 0.1)

	local _0x109 = Instance.new("Frame", _0xf4)
	_0x109.Size = UDim2.new(1, -30, 0, 1)
	_0x109.Position = UDim2.new(0, 15, 0, 40)
	_0x109.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_0x109.BackgroundTransparency = 0.46
	_0x109.BorderSizePixel = 0
	_0x109.ZIndex = 3

	local _0x10a = Instance.new("Frame", _0xf4)
	_0x10a.Size = UDim2.new(1, -30, 0, 170)
	_0x10a.Position = UDim2.new(0, 15, 0, 48)
	_0x10a.BackgroundTransparency = 1
	_0x10a.ZIndex = 3

	local _0x10b = Instance.new("UIGridLayout", _0x10a)
	_0x10b.CellSize = UDim2.new(0, 114, 0, 25)
	_0x10b.CellPadding = UDim2.new(0, 8, 0, 6)
	_0x10b.SortOrder = Enum.SortOrder.LayoutOrder

	local _0x10c = function(_0x10d, _0x10e, _0x10f)
		local _0x110 = Instance.new("TextButton", _0x10f)
		_0x110.LayoutOrder = _0x10e
		_0x110.Text = _0x10d
		_0x110.TextColor3 = Color3.fromRGB(235, 242, 255)
		_0x110.TextSize = 11
		_0x110.FontFace = _0x18
		_0x110.ZIndex = 3
		local _0x111 = _0x3c(_0x110, 8, true)
		_0x111.Thickness = 1.2
		_0x111.Transparency = 0.32
		_0x2c(_0x110, 1.2, 0.1)
		return _0x110, _0x111
	end

	local _0x112, _0x113 = _0x10c("SPEED x3 : OFF", 1, _0x10a)
	local _0x114, _0x115 = _0x10c("SPEED THƯỜNG : OFF", 2, _0x10a)
	local _0x116, _0x117 = _0x10c("XOAY 360 : OFF", 3, _0x10a)
	local _0x118, _0x119 = _0x10c("ESP : OFF", 4, _0x10a)
	local _0x11a, _0x11b = _0x10c("AUTO NHẢY : OFF", 5, _0x10a)
	local _0x11c, _0x11d = _0x10c("NHẢY VÔ HẠN : OFF", 6, _0x10a)
	local _0x11e, _0x11f = _0x10c("LAG : OFF", 7, _0x10a)
	local _0x120, _0x121 = _0x10c("DAWN MODE : OFF", 8, _0x10a)
	local _0x122, _0x123 = _0x10c("MÀN 4:3 : OFF", 9, _0x10a)
	local _0x124, _0x125 = _0x10c("BHOP : OFF", 10, _0x10a)
	local _0x126, _0x127 = _0x10c("NOCLIP : OFF", 11, _0x10a)
	local _0x128, _0x129 = _0x10c("Glitch Speed : OFF", 12, _0x10a)
	local _0x12a, _0x12b = _0x10c("FLY : OFF", 13, _0x10a)
	local _0x12c, _0x12d = _0x10c("WALLHOP : OFF", 14, _0x10a)
	local _0x12e, _0x12f = _0x10c("KILL AURA : OFF", 15, _0x10a)
	local _0x130, _0x131 = _0x10c("Hitbox : OFF", 16, _0x10a)
	local _0x132, _0x133 = _0x10c("Auto Bắn : OFF", 17, _0x10a)
	local _0x134, _0x135 = _0x10c("FOV 144 : ON", 18, _0x10a)
	_0x134.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x38(_0x134, _0x135, _0x69)

	local _0x136 = Instance.new("Frame", _0xf4)
	_0x136.Size = UDim2.new(1, -30, 0, 1)
	_0x136.Position = UDim2.new(0, 15, 0, 232)
	_0x136.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	_0x136.BackgroundTransparency = 0.54
	_0x136.BorderSizePixel = 0
	_0x136.ZIndex = 3

	local _0x137 = Instance.new("Frame", _0xf4)
	_0x137.Size = UDim2.new(1, -30, 0, 36)
	_0x137.Position = UDim2.new(0, 15, 0, 241)
	_0x137.BackgroundTransparency = 1
	_0x137.ZIndex = 3

	local _0x138 = Instance.new("TextButton", _0x137)
	_0x138.Size = UDim2.new(0.5, -4, 0, 30)
	_0x138.Position = UDim2.new(0, 0, 0, 2)
	_0x138.Text = "Chọn người chơi"
	_0x138.TextColor3 = Color3.fromRGB(245, 248, 255)
	_0x138.TextSize = 11
	_0x138.FontFace = _0x18
	_0x138.ZIndex = 3
	_0x3c(_0x138, 9, true)
	_0x2c(_0x138, 1.25, 0.08)

	local _0x139 = Instance.new("TextButton", _0x137)
	_0x139.Size = UDim2.new(0.5, -4, 0, 30)
	_0x139.Position = UDim2.new(0.5, 4, 0, 2)
	_0x139.Text = "Dịch chuyển"
	_0x139.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x139.TextSize = 12
	_0x139.FontFace = _0x18
	_0x139.ZIndex = 3
	local _0x13a = _0x3c(_0x139, 9, true)
	_0x13a.Transparency = 0.2
	_0x2c(_0x139, 1.25, 0.08)

	local _0x13b = Instance.new("ScrollingFrame", _0x56)
	_0x13b.Name = "PlayerSelectPanel"
	_0x13b.Size = UDim2.new(0, 246, 0, 168)
	_0x13b.Position = UDim2.new(0.5, 62, 0.5, -84)
	_0x13b.Visible = false
	_0x13b.CanvasSize = UDim2.new(0, 0, 0, 0)
	_0x13b.ScrollBarThickness = 5
	_0x13b.ScrollBarImageColor3 = Color3.fromRGB(165, 200, 255)
	_0x13b.ZIndex = 30
	_0x3c(_0x13b, 14, false)
	_0x13b.BackgroundColor3 = Color3.fromRGB(14, 19, 34)
	_0x13b.BackgroundTransparency = 0.14

	local _0x13c = Instance.new("UIPadding", _0x13b)
	_0x13c.PaddingTop = UDim.new(0, 7)
	_0x13c.PaddingBottom = UDim.new(0, 7)
	_0x13c.PaddingLeft = UDim.new(0, 7)
	_0x13c.PaddingRight = UDim.new(0, 8)

	local _0x13d = Instance.new("UIListLayout", _0x13b)
	_0x13d.Padding = UDim.new(0, 5)
	_0x13d.SortOrder = Enum.SortOrder.LayoutOrder

	local _0x13e = function(_0x13f)
		for _, _0x34 in ipairs(_0x13f:GetDescendants()) do
			if _0x34:IsA("GuiButton") and not _0x34:GetAttribute("SoundHooked") then
				_0x34:SetAttribute("SoundHooked", true)
				_0x34.MouseButton1Click:Connect(_0x1e)
			end
		end
		_0x13f.DescendantAdded:Connect(function(_0x34)
			if _0x34:IsA("GuiButton") and not _0x34:GetAttribute("SoundHooked") then
				_0x34:SetAttribute("SoundHooked", true)
				_0x34.MouseButton1Click:Connect(_0x1e)
			end
		end)
	end
	_0x13e(_0x56)

	_0x108.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0x44(_0x108, _0x46, _0x47)
		_0xf4.Visible = false
		_0x13b.Visible = false
	end)

	_0xf2.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0x44(_0xf2, _0x46, _0x47)
		_0xf4.Visible = not _0xf4.Visible
		if not _0xf4.Visible then
			_0x13b.Visible = false
		end
	end)

	local _0x140 = nil
	local _0x141 = function()
		local _0x77 = _0x19.Character
		if not _0x77 then return end
		local _0x7d = _0x77:FindFirstChild("HumanoidRootPart")
		if not _0x7d then return end

		if _0x59 then
			if not _0x140 or _0x140.Parent ~= _0x7d then
				if _0x140 then _0x140:Destroy() end
				_0x140 = Instance.new("BodyAngularVelocity")
				_0x140.Name = "UnknownSpin"
				_0x140.MaxTorque = Vector3.new(0, math.huge, 0)
				_0x140.AngularVelocity = Vector3.new(0, 44, 0)
				_0x140.Parent = _0x7d
			end
		else
			if _0x140 then
				_0x140:Destroy()
				_0x140 = nil
			end
			local _0x142 = _0x7d:FindFirstChild("UnknownSpin")
			if _0x142 then _0x142:Destroy() end
		end
	end

	_0x14.JumpRequest:Connect(function()
		if _0x5c then
			local _0x77 = _0x19.Character
			if _0x77 then
				local _0x143 = _0x77:FindFirstChildOfClass("Humanoid")
				if _0x143 then
					_0x143:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end
	end)

	_0x112.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x112, _0x46, _0x47)
		_0x57 = not _0x57
		_0x112.Text = _0x57 and "SPEED x3 : ON" or "SPEED x3 : OFF"
		_0x112.TextColor3 = _0x57 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x112, _0x113, _0x57)
	end)

	_0x114.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x114, _0x46, _0x47)
		_0x58 = not _0x58
		_0x114.Text = _0x58 and "SPEED THƯỜNG : ON" or "SPEED THƯỜNG : OFF"
		_0x114.TextColor3 = _0x58 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x114, _0x115, _0x58)
		if _0x19.Character then
			local _0x81 = _0x19.Character:FindFirstChildOfClass("Humanoid")
			if _0x81 then
				_0x157(_0x81)
			end
		end
	end)

	_0x116.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x116, _0x46, _0x47)
		_0x59 = not _0x59
		_0x116.Text = _0x59 and "XOAY 360 : ON" or "XOAY 360 : OFF"
		_0x116.TextColor3 = _0x59 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x116, _0x117, _0x59)
		_0x141()
	end)

	_0x118.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x118, _0x46, _0x47)
		_0x5a = not _0x5a
		_0x118.Text = _0x5a and "ESP : ON" or "ESP : OFF"
		_0x118.TextColor3 = _0x5a and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x118, _0x119, _0x5a)

		if _0x5a then
			for _, _0xb4 in ipairs(_0xe:GetPlayers()) do
				if _0xb4 ~= _0x19 and _0xb4.Character then
					_0xac(_0xb4.Character)
				end
			end
		else
			_0xb1()
		end
	end)

	_0x11a.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x11a, _0x46, _0x47)
		_0x5b = not _0x5b
		_0x11a.Text = _0x5b and "AUTO NHẢY : ON" or "AUTO NHẢY : OFF"
		_0x11a.TextColor3 = _0x5b and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x11a, _0x11b, _0x5b)
	end)

	_0x11c.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x11c, _0x46, _0x47)
		_0x5c = not _0x5c
		_0x11c.Text = _0x5c and "NHẢY VÔ HẠN : ON" or "NHẢY VÔ HẠN : OFF"
		_0x11c.TextColor3 = _0x5c and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x11c, _0x11d, _0x5c)
	end)

	_0x11e.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x11e, _0x46, _0x47)
		_0x5d = not _0x5d
		_0x11e.Text = _0x5d and "LAG : ON" or "LAG : OFF"
		_0x11e.TextColor3 = _0x5d and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x11e, _0x11f, _0x5d)
		_0x105.Visible = _0x5d
	end)

	_0x120.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x120, _0x46, _0x47)
		_0x5e = not _0x5e
		_0x120.Text = _0x5e and "DAWN MODE : ON" or "DAWN MODE : OFF"
		_0x120.TextColor3 = _0x5e and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x120, _0x121, _0x5e)

		if _0x5e then
			_0x15.ClockTime = 6.5
			_0x15.Brightness = 1.5
			_0x15.Ambient = Color3.fromRGB(95, 75, 110)
		else
			_0x15.ClockTime = _0xb7
			_0x15.Brightness = _0xb8
			_0x15.Ambient = _0xb9
		end
	end)

	_0x122.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x122, _0x46, _0x47)
		_0x5f = not _0x5f
		_0x122.Text = _0x5f and "MÀN 4:3 : ON" or "MÀN 4:3 : OFF"
		_0x122.TextColor3 = _0x5f and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x122, _0x123, _0x5f)

		if _0x5f then
			_0xef(0.676767)
		else
			_0xef(1)
		end
	end)

	_0x124.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x124, _0x46, _0x47)
		_0x60 = not _0x60
		_0x61 = _0x63
		_0x124.Text = _0x60 and "BHOP : ON" or "BHOP : OFF"
		_0x124.TextColor3 = _0x60 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x124, _0x125, _0x60)
		if not _0x60 and _0x19.Character then
			local _0x81 = _0x19.Character:FindFirstChildOfClass("Humanoid")
			if _0x81 and not _0x58 then
				_0x81.WalkSpeed = _0x63
			end
		end
	end)

	_0x126.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x126, _0x46, _0x47)
		_0x64 = not _0x64
		_0x126.Text = _0x64 and "NOCLIP : ON" or "NOCLIP : OFF"
		_0x126.TextColor3 = _0x64 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x126, _0x127, _0x64)
		if not _0x64 and _0x19.Character then
			for _, _0xbd in ipairs(_0x19.Character:GetDescendants()) do
				if _0xbd:IsA("BasePart") and _0xbd.Name ~= "HumanoidRootPart" then
					_0xbd.CanCollide = true
				end
			end
		end
	end)

	_0x128.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x128, _0x46, _0x47)
		_0x65 = not _0x65
		_0x128.Text = _0x65 and "Glitch Speed : ON" or "Glitch Speed : OFF"
		_0x128.TextColor3 = _0x65 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x128, _0x129, _0x65)

		if _0x65 then
			_0xc4()
		else
			_0xc3()
		end
	end)

	_0x12a.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x12a, _0x46, _0x47)
		_0xd0 = not _0xd0
		_0x12a.Text = _0xd0 and "FLY : ON" or "FLY : OFF"
		_0x12a.TextColor3 = _0xd0 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x12a, _0x12b, _0xd0)

		if _0xd0 then
			_0xd5()
		else
			_0xd4()
		end
	end)

	_0x12c.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x12c, _0x46, _0x47)
		_0x66 = not _0x66
		_0xda = true
		_0x12c.Text = _0x66 and "WALLHOP : ON" or "WALLHOP : OFF"
		_0x12c.TextColor3 = _0x66 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x12c, _0x12d, _0x66)
	end)

	_0x12e.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x12e, _0x46, _0x47)
		if not _0x67 then
			_0x12e.Text = "KILL AURA : ON"
			_0x12e.TextColor3 = Color3.fromRGB(255, 255, 255)
			_0x38(_0x12e, _0x12f, true)
			_0xbb()
		else
			_0xba()
			_0x12e.Text = "KILL AURA : OFF"
			_0x12e.TextColor3 = Color3.fromRGB(235, 242, 255)
			_0x38(_0x12e, _0x12f, false)
		end
	end)

	_0x130.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x130, _0x46, _0x47)
		_0x68 = not _0x68
		_0x130.Text = _0x68 and "Hitbox : ON" or "Hitbox : OFF"
		_0x130.TextColor3 = _0x68 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x130, _0x131, _0x68)

		if _0x68 then
			_0xa9()
		else
			_0xa6()
		end
	end)

	_0x132.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x132, _0x46, _0x47)
		_0x71.autoShootEnabled = not _0x71.autoShootEnabled
		_0x132.Text = _0x71.autoShootEnabled and "Auto Bắn : ON" or "Auto Bắn : OFF"
		_0x132.TextColor3 = _0x71.autoShootEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x132, _0x133, _0x71.autoShootEnabled)
	end)

	_0x134.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x134, _0x46, _0x47)
		_0x69 = not _0x69
		_0x134.Text = _0x69 and "FOV 144 : ON" or "FOV 144 : OFF"
		_0x134.TextColor3 = _0x69 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(235, 242, 255)
		_0x38(_0x134, _0x135, _0x69)
		if _0x69 then
			_0x9f()
		elseif _0x10.CurrentCamera then
			pcall(function()
				_0x10.CurrentCamera.FieldOfView = _0x6b
			end)
		end
	end)

	_0x105.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0x44(_0x105, _0x46, _0x47)
		if _0x70 then return end
		_0x70 = true

		local _0x77 = _0x19.Character
		local _0x144 = _0x77 and _0x77:FindFirstChild("HumanoidRootPart")
		local _0x143 = _0x77 and _0x77:FindFirstChildOfClass("Humanoid")

		if _0x144 and _0x143 then
			local _0x145 = _0x144.CFrame
			local _0xd6 = _0x143.MoveDirection

			local _0x146 = os.clock()
			while (os.clock() - _0x146) < 0.2 do
			end

			if _0xd6.Magnitude > 0 then
				local _0x147 = 25
				_0x144.CFrame = _0x145 + (_0xd6 * _0x147)
			else
				_0x144.CFrame = _0x145
			end
		end

		_0x70 = false
	end)

	local _0x148 = function(_0x74)
		if not _0x74.Character then return "Innocent" end
		if _0x74.Character:FindFirstChild("Knife") or (_0x74:FindFirstChild("Backpack") and _0x74.Backpack:FindFirstChild("Knife")) then
			return "Murderer"
		elseif _0x74.Character:FindFirstChild("Gun") or (_0x74:FindFirstChild("Backpack") and _0x74.Backpack:FindFirstChild("Gun")) then
			return "Sheriff"
		end
		return "Innocent"
	end

	local _0x149 = function()
		for _, _0x34 in pairs(_0x13b:GetChildren()) do
			if _0x34:IsA("TextButton") then _0x34:Destroy() end
		end

		local _0x14a = 0
		for _, _0x74 in pairs(_0xe:GetPlayers()) do
			if _0x74 ~= _0x19 then
				_0x14a = _0x14a + 1
				local _0xfe = Instance.new("TextButton", _0x13b)
				_0xfe.LayoutOrder = _0x14a
				_0xfe.Size = UDim2.new(1, -6, 0, 29)
				_0xfe.Text = "  " .. _0x74.DisplayName .. " (@" .. _0x74.Name .. ")"
				_0xfe.TextXAlignment = Enum.TextXAlignment.Left
				_0xfe.TextColor3 = (_0x6d == _0x74) and Color3.fromRGB(150, 255, 195) or Color3.fromRGB(255, 255, 255)
				_0xfe.TextSize = 12
				_0xfe.FontFace = _0x18
				_0xfe.ZIndex = 31
				_0x3c(_0xfe, 7, true)
				_0xfe.BackgroundColor3 = (_0x6d == _0x74) and Color3.fromRGB(45, 78, 125) or Color3.fromRGB(32, 42, 68)
				_0xfe.BackgroundTransparency = 0.28
				_0x2c(_0xfe, 1.2, 0.1)

				_0xfe.MouseButton1Click:Connect(function(_0x46, _0x47)
					_0x44(_0xfe, _0x46, _0x47)
					_0x6d = _0x74
					_0x138.Text = _0x74.DisplayName
					_0x13b.Visible = false
				end)
			end
		end
		_0x13b.CanvasSize = UDim2.new(0, 0, 0, math.max(_0x14a * 34 + 14, 0))
	end

	_0x138.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x138, _0x46, _0x47)
		_0x13b.Visible = not _0x13b.Visible
		if _0x13b.Visible then
			_0x149()
		end
	end)

	_0x139.MouseButton1Click:Connect(function(_0x46, _0x47)
		_0xfd(_0x139, _0x46, _0x47)
		if _0x6d then
			_0x26("/tp " .. _0x6d.Name)
			if _0x6d.Character and _0x6d.Character:FindFirstChild("HumanoidRootPart") then
				if _0x19.Character and _0x19.Character:FindFirstChild("HumanoidRootPart") then
					_0x19.Character.HumanoidRootPart.CFrame = _0x6d.Character.HumanoidRootPart.CFrame
				end
			end
		end
	end)

	_0xf.Stepped:Connect(function()
		if _0x64 and _0x19.Character then
			for _, _0xbd in ipairs(_0x19.Character:GetDescendants()) do
				if _0xbd:IsA("BasePart") then
					_0xbd.CanCollide = false
				end
			end
		end
	end)

	_0xf.RenderStepped:Connect(function(_0x14b)
		_0x9f()

		if _0x19.Character and not _0x70 then
			local _0x143 = _0x19.Character:FindFirstChildOfClass("Humanoid")
			local _0x144 = _0x19.Character:FindFirstChild("HumanoidRootPart")

			if _0x143 then
				if _0x58 then
					_0x157(_0x143)
					local _0x162 = _0x15d(_0x19.Character)
					if _0x144 and _0x143.MoveDirection.Magnitude > 0 then
						local _0x15c = Vector3.new(_0x143.MoveDirection.X, 0, _0x143.MoveDirection.Z)
						if _0x15c.Magnitude > 0 then
							local _0x163 = math.max(_0x162, _0x143.WalkSpeed, _0x6f)
							_0x144.AssemblyLinearVelocity = Vector3.new(
								_0x15c.Unit.X * _0x163,
								_0x144.AssemblyLinearVelocity.Y,
								_0x15c.Unit.Z * _0x163
							)
						end
					end
				elseif not _0x60 then
					if _0x143.WalkSpeed ~= _0x63 then
						_0x143.WalkSpeed = _0x63
					end
				end
			end

			if _0x5b and _0x143 then
				if _0x143.FloorMaterial ~= Enum.Material.Air then
					_0x143:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end

			if _0x60 and _0x143 and _0x144 and not _0x58 then
				local _0xd6 = _0x143.MoveDirection
				local _0x14c = (_0x143.FloorMaterial == Enum.Material.Air) or (_0x143:GetState() == Enum.HumanoidStateType.Jumping)

				if _0xd6.Magnitude > 0 then
					local _0x14d = RaycastParams.new()
					_0x14d.FilterType = Enum.RaycastFilterType.Exclude
					_0x14d.FilterDescendantsInstances = {_0x19.Character}
					_0x14d.IgnoreWater = true

					local _0xc8 = Vector3.new(_0xd6.X, 0, _0xd6.Z)
					local _0x14e = 2.6 + ((_0x61 - _0x63) * 0.06)
					local _0x14f = false

					if _0xc8.Magnitude > 0 then
						local _0x150 = _0x10:Raycast(_0x144.Position, _0xc8.Unit * _0x14e, _0x14d)
						local _0x151 = _0x10:Raycast(_0x144.Position - Vector3.new(0, 1.2, 0), _0xc8.Unit * _0x14e, _0x14d)
						local _0x152 = _0x10:Raycast(_0x144.Position + Vector3.new(0, 1.2, 0), _0xc8.Unit * _0x14e, _0x14d)
						if _0x150 or _0x151 or _0x152 then
							_0x14f = true
						end
					end

					if _0x14f then
						_0x61 = _0x63
						_0x143.WalkSpeed = _0x63
					else
						if _0x14c then
							_0x61 = math.min(_0x61 + (_0x14b * 26), _0x62)
							_0x143.WalkSpeed = _0x61
						else
							_0x61 = math.max(_0x61 - (_0x14b * 18), _0x63)
							_0x143.WalkSpeed = _0x61
						end
					end
				else
					_0x61 = _0x63
					_0x143.WalkSpeed = _0x63
				end
			end

			if _0x57 and _0x143 and _0x144 then
				local _0xd6 = _0x143.MoveDirection
				if _0xd6.Magnitude > 0 then
					local _0x14d = RaycastParams.new()
					_0x14d.FilterType = Enum.RaycastFilterType.Exclude
					_0x14d.FilterDescendantsInstances = {_0x19.Character}
					_0x14d.IgnoreWater = true

					local _0x153 = _0x10:Raycast(_0x144.Position, _0xd6 * 3.0, _0x14d)

					if not _0x153 then
						_0x144.CFrame = _0x144.CFrame + (_0xd6 * (_0x6e / 29.6))
					else
						local _0x154 = _0xd6 - _0x153.Normal * _0xd6:Dot(_0x153.Normal)
						if _0x154.Magnitude > 0 then
							_0x144.CFrame = _0x144.CFrame + (_0x154.Unit * (_0x6e / 29.6))
						end
					end
				end
			end
		end

		for _, _0x74 in pairs(_0xe:GetPlayers()) do
			if _0x74 ~= _0x19 then
				if _0x74.Character then
					local _0x155 = _0xa3(_0x74.Character)
					local _0xaa = _0x82(_0x74, _0x74.Character)

					if _0x68 and _0xaa then
						_0xa8(_0x74.Character)
					else
						_0xa4(_0x74.Character)
					end

					if _0x155 then
						if _0x5a then
							_0xac(_0x74.Character)
						else
							_0xae(_0x74.Character)
						end
					else
						_0xae(_0x74.Character)
					end
				end
			end
		end
	end)
end

local _0x156 = 5 * 3600

task.delay(_0x156, function()
    game:Shutdown()
end)

_0x54()
