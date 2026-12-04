local CustomFont = Font.new("rbxassetid://12187369046")

local FONT_ID = 12187369046
local CUSTOM_FONT = Font.fromId(FONT_ID)
local SKIP_KEYWORDS = {"icon", "three-dots", "person-plus", "gear", "flag", "tilt", "roblox", "delta"}

local function shouldSkip(obj)
	local nameLower = string.lower(obj.Name or "")
	local textLower = string.lower(obj.Text or "")
	for _, kw in ipairs(SKIP_KEYWORDS) do
		if string.find(nameLower, kw, 1, true) or string.find(textLower, kw, 1, true) then
			return true
		end
	end
	if string.match(textLower, "^[%a]+%-[%a]+") then
		return true
	end
	return false
end

local function applySafeFont(obj)
	if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then
		return
	end
	if shouldSkip(obj) then
		return
	end
	pcall(function()
		obj.FontFace = CUSTOM_FONT
	end)
end

local function startAutoFontWatcher()
	local lp = game:GetService("Players").LocalPlayer
	local playerGui = lp and lp:FindFirstChildWhichIsA("PlayerGui")
	if playerGui then
		for _, desc in ipairs(playerGui:GetDescendants()) do
			applySafeFont(desc)
		end
		playerGui.DescendantAdded:Connect(applySafeFont)
	end
end

local utility = {
	dropkick = Instance.new("Animation"),
	Players = game:GetService("Players"),
	RunService = game:GetService("RunService"),
	UserInputService = game:GetService("UserInputService"),
	TweenService = game:GetService("TweenService"),
	Debris = game:GetService("Debris"),
	HttpService = game:GetService("HttpService"),
	StarterGui = game:GetService("StarterGui"),
	conns = {}
}

utility.dropkick.AnimationId = "rbxassetid://133566007754001"

task.spawn(function()
	local instancesToLoad = {utility.dropkick}
	pcall(function()
		game:GetService("ContentProvider"):PreloadAsync(instancesToLoad)
	end)
end)

utility.selectedMethod = "UI Button"
utility.selectedKey = Enum.KeyCode.F
utility.flingForce = 5000
utility.buttonLocked = false

utility.keyListening = false
utility.recordingKey = false
utility.actionRunning = false
utility.menuOpen = false
utility.uiReady = false
utility.actionId = 0
utility.currentTrack = nil
utility.AnimationCutTime = 0.3
utility.savedWalkSpeed = nil
utility.savedAutoRotate = true
utility.walkflinging = false
utility.godActive = false
utility.godDuration = 5.5 -- Khoảng 5.5s khi mới ấn
utility.godToken = 0
utility.godSnapshot = nil
utility.cacheFolder = "DropKick by Yes"
utility.cacheFile = utility.cacheFolder .. "/cache.json"

utility.noClipConnections = {}
utility.noClipNotificationSent = false
utility.noCollisionConstraints = {}

function utility:CheckValidRigType(h)
	local s, r = pcall(function()
		return h.RigType == Enum.HumanoidRigType.R15
	end)
	return s and r or false
end

function utility:LoadSettings()
	local success, content = pcall(function()
		return readfile(self.cacheFile)
	end)
	if success and content then
		local ok, data = pcall(function()
			return self.HttpService:JSONDecode(content)
		end)
		if ok and data then
			if data.selectedMethod then self.selectedMethod = data.selectedMethod end
			if data.selectedKey and Enum.KeyCode[data.selectedKey] then
				self.selectedKey = Enum.KeyCode[data.selectedKey]
			end
			if data.flingForce then
				self.flingForce = math.clamp(tonumber(data.flingForce) or 5000, 500, 25000)
			end
			if type(data.buttonLocked) == "boolean" then
				self.buttonLocked = data.buttonLocked
			end
		end
	end
end

function utility:SaveSettings()
	local json = self.HttpService:JSONEncode({
		selectedMethod = self.selectedMethod,
		selectedKey = self.selectedKey.Name,
		flingForce = self.flingForce,
		buttonLocked = self.buttonLocked
	})
	pcall(function()
		writefile(self.cacheFile, json)
	end)
end

function utility:Notify(title, text)
	pcall(function()
		self.StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = 10
		})
	end)
end

function utility:CleanupPlayerNoCollision(player)
	local data = self.noCollisionConstraints[player]
	if not data then return end
	for _, connection in pairs(data.connections or {}) do
		pcall(function() connection:Disconnect() end)
	end
	for _, constraint in pairs(data.constraints or {}) do
		pcall(function() constraint:Destroy() end)
	end
	self.noCollisionConstraints[player] = nil
end

function utility:SetupPlayerNoCollision(player)
	if not player or player == self.LocalPlayer then return end
	self:CleanupPlayerNoCollision(player)

	local localCharacter = self.LocalPlayer.Character
	local targetCharacter = player.Character
	if not localCharacter or not targetCharacter then return end

	local data = {constraints = {}, connections = {}}
	self.noCollisionConstraints[player] = data

	local function createConstraint(localPart, targetPart)
		if not localPart:IsA("BasePart") or not targetPart:IsA("BasePart") then return end
		if not localPart.Parent or not targetPart.Parent then return end
		local constraint = Instance.new("NoCollisionConstraint")
		constraint.Part0 = localPart
		constraint.Part1 = targetPart
		constraint.Parent = localCharacter
		table.insert(data.constraints, constraint)
	end

	local localParts = {}
	for _, part in ipairs(localCharacter:GetDescendants()) do
		if part:IsA("BasePart") then
			table.insert(localParts, part)
		end
	end

	local function addTargetPart(targetPart)
		if not targetPart:IsA("BasePart") then return end
		for _, localPart in ipairs(localParts) do
			createConstraint(localPart, targetPart)
		end
	end

	for _, targetPart in ipairs(targetCharacter:GetDescendants()) do
		addTargetPart(targetPart)
	end

	data.connections.targetAdded = targetCharacter.DescendantAdded:Connect(addTargetPart)
	data.connections.localAdded = localCharacter.DescendantAdded:Connect(function(descendant)
		if not descendant:IsA("BasePart") then return end
		for _, targetPart in ipairs(targetCharacter:GetDescendants()) do
			createConstraint(descendant, targetPart)
		end
	end)
end

function utility:SetupGlobalNoClip()
	local function setupPlayer(player)
		if player == self.LocalPlayer then return end
		local function setupCharacter(character)
			task.defer(function()
				if player ~= self.LocalPlayer and character == player.Character then
					self:SetupPlayerNoCollision(player)
				end
			end)
		end
		if player.Character then setupCharacter(player.Character) end

		self.noClipConnections[player] = self.noClipConnections[player] or {}
		if self.noClipConnections[player].characterAdded then
			self.noClipConnections[player].characterAdded:Disconnect()
		end
		self.noClipConnections[player].characterAdded = player.CharacterAdded:Connect(setupCharacter)

		if self.noClipConnections[player].characterRemoving then
			self.noClipConnections[player].characterRemoving:Disconnect()
		end
		self.noClipConnections[player].characterRemoving = player.CharacterRemoving:Connect(function()
			self:CleanupPlayerNoCollision(player)
		end)
	end

	for _, player in ipairs(self.Players:GetPlayers()) do
		setupPlayer(player)
	end

	if self.noClipPlayerAdded then self.noClipPlayerAdded:Disconnect() end
	self.noClipPlayerAdded = self.Players.PlayerAdded:Connect(setupPlayer)

	if self.noClipPlayerRemoving then self.noClipPlayerRemoving:Disconnect() end
	self.noClipPlayerRemoving = self.Players.PlayerRemoving:Connect(function(player)
		self:CleanupPlayerNoCollision(player)
		local connections = self.noClipConnections[player]
		if connections then
			for _, connection in pairs(connections) do
				pcall(function() connection:Disconnect() end)
			end
			self.noClipConnections[player] = nil
		end
	end)

	if self.noClipLocalCharacterAdded then self.noClipLocalCharacterAdded:Disconnect() end
	self.noClipLocalCharacterAdded = self.LocalPlayer.CharacterAdded:Connect(function()
		task.defer(function()
			for _, player in ipairs(self.Players:GetPlayers()) do
				if player ~= self.LocalPlayer and player.Character then
					self:SetupPlayerNoCollision(player)
				end
			end
		end)
	end)
end

function utility:EnableInvincibility(character, humanoid, duration)
	if not character or not humanoid then return end

	local waitTime = tonumber(duration) or self.godDuration or 5.5
	self.godToken += 1
	local currentToken = self.godToken

	if not self.godSnapshot then
		self.godSnapshot = {
			maxHealth = humanoid.MaxHealth,
			health = humanoid.Health,
			breakJoints = humanoid.BreakJointsOnDeath,
			deadEnabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.Dead),
			fallingDownEnabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.FallingDown),
			ragdollEnabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.Ragdoll)
		}
	end

	self.godActive = true

	pcall(function()
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
		humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		humanoid.BreakJointsOnDeath = false
		if humanoid.MaxHealth < math.huge then
			humanoid.Health = humanoid.MaxHealth
		end
	end)

	local ff = character:FindFirstChild("_DropkickGodFF")
	if not ff then
		ff = Instance.new("ForceField")
		ff.Name = "_DropkickGodFF"
		ff.Visible = false
		ff.Parent = character
	end

	if self.conns.godHealth then
		self.conns.godHealth:Disconnect()
		self.conns.godHealth = nil
	end
	self.conns.godHealth = humanoid.HealthChanged:Connect(function(hp)
		if not self.godActive or not humanoid or not humanoid.Parent then return end
		if hp < humanoid.MaxHealth then
			pcall(function()
				humanoid.Health = humanoid.MaxHealth
			end)
		end
	end)

	if self.conns.godState then
		self.conns.godState:Disconnect()
		self.conns.godState = nil
	end
	self.conns.godState = humanoid.StateChanged:Connect(function(_, newState)
		if not self.godActive or not humanoid or not humanoid.Parent then return end
		if newState == Enum.HumanoidStateType.Dead or newState == Enum.HumanoidStateType.FallingDown or newState == Enum.HumanoidStateType.Ragdoll then
			pcall(function()
				humanoid:ChangeState(Enum.HumanoidStateType.Running)
			end)
		end
	end)

	task.delay(waitTime, function()
		if self.godToken == currentToken and self.godActive then
			self:DisableInvincibility()
		end
	end)
end

function utility:DisableInvincibility()
	self.godToken += 1
	self.godActive = false

	if self.conns.godHealth then
		self.conns.godHealth:Disconnect()
		self.conns.godHealth = nil
	end
	if self.conns.godState then
		self.conns.godState:Disconnect()
		self.conns.godState = nil
	end

	local character = self.LocalPlayer and self.LocalPlayer.Character
	if character then
		local ff = character:FindFirstChild("_DropkickGodFF")
		if ff then
			pcall(function() ff:Destroy() end)
		end

		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local snap = self.godSnapshot
		if humanoid and snap then
			pcall(function()
				humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, snap.deadEnabled)
				humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, snap.fallingDownEnabled)
				humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, snap.ragdollEnabled)
				humanoid.BreakJointsOnDeath = snap.breakJoints
				if humanoid.Health > 0 then
					humanoid.Health = math.clamp(snap.health, 1, humanoid.MaxHealth)
				end
			end)
		end
	end

	self.godSnapshot = nil
end

function utility:StartWalkFling(character)
	if self.walkflinging then return end
	local root = character:WaitForChild("HumanoidRootPart")
	local humanoid = character:WaitForChild("Humanoid")
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	humanoid.BreakJointsOnDeath = false
	self.walkflinging = true

	task.spawn(function()
		while self.walkflinging and root and root.Parent do
			self.RunService.Heartbeat:Wait()
			if not self.walkflinging then break end

			local originalVel = root.Velocity
			root.Velocity = originalVel * 1000000000000000000 + Vector3.new(0, 1000000000000000000, 0)

			self.RunService.RenderStepped:Wait()
			if not self.walkflinging then break end

			root.Velocity = originalVel

			self.RunService.Stepped:Wait()
			if not self.walkflinging then break end

			root.Velocity = originalVel + Vector3.new(0, 0.1, 0)
		end
	end)
end

function utility:StopWalkFling()
	self.walkflinging = false
	local character = self.LocalPlayer.Character
	if character and character:FindFirstChild("Humanoid") then
		local humanoid = character.Humanoid
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
		humanoid.BreakJointsOnDeath = true
		local root = character:FindFirstChild("HumanoidRootPart")
		if root then
			root.Velocity = Vector3.zero
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
		humanoid.PlatformStand = false
	end
end

function utility:FlingNearbyPlayers(userRoot, radius)
	local camera = workspace.CurrentCamera
	if not camera then return end
	local userLook = camera.CFrame.LookVector
	userLook = Vector3.new(userLook.X, 0, userLook.Z)
	if userLook.Magnitude < 0.001 then
		userLook = Vector3.new(0, 0, -1)
	else
		userLook = userLook.Unit
	end

	local flingDir = (userLook * 3 + Vector3.new(0, 0.4, 0)).Unit
	local force = self.flingForce
	local upForce = force * 0.0833

	for _, player in ipairs(self.Players:GetPlayers()) do
		if player ~= self.LocalPlayer and player.Character then
			local targetChar = player.Character
			local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
			local targetHum = targetChar:FindFirstChild("Humanoid")
			if targetRoot and targetHum and targetHum.Health > 0 then
				local distance = (targetRoot.Position - userRoot.Position).Magnitude
				if distance <= radius then
					pcall(function()
						targetHum:ChangeState(Enum.HumanoidStateType.Physics)
						targetHum.PlatformStand = true
						for _ = 1, 5 do
							targetRoot:RequestNetworkOwnership()
							task.wait(0.01)
						end
						local finalVel = flingDir * force + Vector3.new(0, upForce, 0)
						for _, part in ipairs(targetChar:GetDescendants()) do
							if part:IsA("BasePart") and part.AssemblyLinearVelocity then
								part.AssemblyLinearVelocity = finalVel
							end
						end
						local bv = Instance.new("BodyVelocity")
						bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
						bv.Velocity = finalVel
						bv.Parent = targetRoot
						self.Debris:AddItem(bv, 0.5)
						targetRoot.AssemblyAngularVelocity = Vector3.new(
							math.random(-20, 20),
							math.random(-20, 20),
							math.random(-20, 20)
						)
					end)
				end
			end
		end
	end
end

function utility:PerformDropkick()
	if self.keyListening or self.recordingKey then return end
	if self.selectedMethod == "None" then return end

	local character = self.LocalPlayer.Character
	if not character then return end
	local humanoid = character:FindFirstChild("Humanoid")
	if not humanoid then return end
	local animator = humanoid:FindFirstChild("Animator")
	if not animator then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	self.actionId += 1
	local thisActionId = self.actionId

	if self.currentTrack then
		pcall(function()
			self.currentTrack:Stop(0)
			self.currentTrack:Destroy()
		end)
		self.currentTrack = nil
	end

	self.actionRunning = true
	self:EnableInvincibility(character, humanoid, self.godDuration)

	local function finishDropkick(track)
		if track then
			pcall(function()
				if track.IsPlaying then track:Stop(0) end
				track:Destroy()
			end)
		end
		if humanoid and humanoid.Parent then
			humanoid.WalkSpeed = self.savedWalkSpeed or humanoid.WalkSpeed
			humanoid.AutoRotate = self.savedAutoRotate
		end
		if root and root.Parent then
			root.AssemblyAngularVelocity = Vector3.zero
		end
		if self.currentTrack == track then self.currentTrack = nil end
		if self.actionId == thisActionId then
			self.actionRunning = false
			self:StopWalkFling()
		end
	end

	local originalWalkSpeed = humanoid.WalkSpeed
	local originalAutoRotate = humanoid.AutoRotate
	self.savedWalkSpeed = originalWalkSpeed
	self.savedAutoRotate = originalAutoRotate
	humanoid.AutoRotate = true
	humanoid.WalkSpeed = originalWalkSpeed

	local track
	local success = pcall(function()
		track = animator:LoadAnimation(self.dropkick)
	end)

	if not success or not track then
		finishDropkick(nil)
		return
	end

	if self.actionId ~= thisActionId then
		finishDropkick(track)
		return
	end

	self.currentTrack = track
	track.Priority = Enum.AnimationPriority.Action
	track:Play(0)
	self:StartWalkFling(character)
	task.wait()

	if self.actionId ~= thisActionId then
		finishDropkick(track)
		return
	end

	local animationLength = track.Length
	if animationLength <= 0 then animationLength = 1 end
	local playTime = math.max(0.05, animationLength - self.AnimationCutTime)
	local startTime = os.clock()

	while track.IsPlaying and os.clock() - startTime < playTime do
		if self.actionId ~= thisActionId then
			finishDropkick(track)
			return
		end
		if not character.Parent or not root.Parent then break end

		if humanoid and humanoid.Parent then
			humanoid.WalkSpeed = originalWalkSpeed
			humanoid.AutoRotate = true
			if self.godActive and humanoid.Health < humanoid.MaxHealth then
				pcall(function() humanoid.Health = humanoid.MaxHealth end)
			end
		end

		self.RunService.Heartbeat:Wait()
		if self.actionId ~= thisActionId then
			finishDropkick(track)
			return
		end

		root.AssemblyAngularVelocity = Vector3.zero
		self:FlingNearbyPlayers(root, 10)
	end

	finishDropkick(track)
end

function utility:MouseDetection()
	local mouse = self.LocalPlayer:GetMouse()
	if self.conns.mouse then self.conns.mouse:Disconnect() end
	self.conns.mouse = mouse.Button1Down:Connect(function()
		if self.selectedMethod ~= "Click" then return end
		if self.keyListening or self.recordingKey then return end
		local position = self.UserInputService:GetMouseLocation()
		local objects = self.LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(position.X, position.Y)
		for _, object in ipairs(objects) do
			if object:IsDescendantOf(self.MainUI) then return end
		end
		self:PerformDropkick()
	end)
end

function utility:StartKeyDetection()
	if self.conns.key then self.conns.key:Disconnect() end
	self.conns.key = self.UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		if self.keyListening or self.recordingKey then return end
		if self.selectedMethod ~= "Key" then return end
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == self.selectedKey then
			self:PerformDropkick()
		end
	end)
end

function utility:SetButtonLocked(locked)
	self.buttonLocked = not not locked
	if not self.ActionButton or not self.LockToggleBtn then return end

	local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

	if self.buttonLocked then
		self.LockToggleBtn.Text = "📌 Khóa chỗ"
		self.LockToggleBtn.TextColor3 = Color3.fromRGB(255, 200, 120)
		if self.ButtonStroke then
			self.TweenService:Create(self.ButtonStroke, tweenInfo, {
				Color = Color3.fromRGB(255, 205, 125),
				Transparency = 0.25
			}):Play()
		end
	else
		self.LockToggleBtn.Text = "🔓 Tự do"
		self.LockToggleBtn.TextColor3 = Color3.fromRGB(165, 240, 200)
		if self.ButtonStroke then
			self.TweenService:Create(self.ButtonStroke, tweenInfo, {
				Color = Color3.fromRGB(255, 255, 255),
				Transparency = 0.55
			}):Play()
		end
	end

	self:SaveSettings()
end

function utility:CreateUI()
	local playerGui = self.LocalPlayer:WaitForChild("PlayerGui")

	local old = playerGui:FindFirstChild("DropkickController")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "DropkickController"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = playerGui
	self.MainUI = gui

	-- Liquid Glass Action Button (gấp 2 lần: 264x88)
	local action = Instance.new("TextButton")
	action.Name = "ActionButton"
	action.AnchorPoint = Vector2.new(0.5, 1)
	action.Size = UDim2.fromOffset(264, 88)
	action.Position = UDim2.new(0.5, 0, 1, -80)
	action.BackgroundColor3 = Color3.fromRGB(215, 230, 255)
	action.BackgroundTransparency = 0.36
	action.BorderSizePixel = 0
	action.Text = "Drop Kick"
	action.TextColor3 = Color3.fromRGB(255, 255, 255)
	action.TextSize = 28
	action.FontFace = CustomFont
	action.AutoButtonColor = false
	action.ClipsDescendants = true
	action.ZIndex = 2
	action.Visible = true
	action.Parent = gui

	Instance.new("UICorner", action).CornerRadius = UDim.new(0, 24)

	local glassGrad = Instance.new("UIGradient")
	glassGrad.Rotation = 135
	glassGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(165, 195, 235)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(95, 125, 175))
	})
	glassGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.15),
		NumberSequenceKeypoint.new(0.5, 0.55),
		NumberSequenceKeypoint.new(1, 0.35)
	})
	glassGrad.Parent = action

	local sheenBar = Instance.new("Frame")
	sheenBar.Name = "GlassSheen"
	sheenBar.Size = UDim2.new(1, -16, 0.45, 0)
	sheenBar.Position = UDim2.fromOffset(8, 4)
	sheenBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sheenBar.BackgroundTransparency = 0.78
	sheenBar.BorderSizePixel = 0
	sheenBar.ZIndex = 3
	sheenBar.Parent = action
	Instance.new("UICorner", sheenBar).CornerRadius = UDim.new(0, 18)

	local sheenGrad = Instance.new("UIGradient")
	sheenGrad.Rotation = 90
	sheenGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.2),
		NumberSequenceKeypoint.new(1, 1)
	})
	sheenGrad.Parent = sheenBar

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Transparency = 0.55
	stroke.Thickness = 2
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = action
	self.ButtonStroke = stroke

	self.ActionButton = action

	-- Lock Panel sitting right above ActionButton
	local lockPanel = Instance.new("Frame")
	lockPanel.Name = "LockPanel"
	lockPanel.AnchorPoint = Vector2.new(0.5, 1)
	lockPanel.Size = UDim2.fromOffset(264, 36)
	lockPanel.Position = UDim2.new(0.5, 0, 1, -174)
	lockPanel.BackgroundColor3 = Color3.fromRGB(25, 32, 48)
	lockPanel.BackgroundTransparency = 0.42
	lockPanel.BorderSizePixel = 0
	lockPanel.ZIndex = 2
	lockPanel.Parent = gui
	self.LockPanel = lockPanel

	Instance.new("UICorner", lockPanel).CornerRadius = UDim.new(0, 12)

	local panelStroke = Instance.new("UIStroke")
	panelStroke.Color = Color3.fromRGB(255, 255, 255)
	panelStroke.Transparency = 0.72
	panelStroke.Thickness = 1
	panelStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	panelStroke.Parent = lockPanel

	local lockBtn = Instance.new("TextButton")
	lockBtn.Name = "LockToggleButton"
	lockBtn.Size = UDim2.fromScale(1, 1)
	lockBtn.BackgroundTransparency = 1
	lockBtn.Text = "🔓 Tự do"
	lockBtn.TextColor3 = Color3.fromRGB(165, 240, 200)
	lockBtn.TextSize = 15
	lockBtn.FontFace = CustomFont
	lockBtn.AutoButtonColor = false
	lockBtn.ZIndex = 3
	lockBtn.Parent = lockPanel
	self.LockToggleBtn = lockBtn

	local function syncLockPanelPosition()
		lockPanel.Position = UDim2.new(
			action.Position.X.Scale,
			action.Position.X.Offset,
			action.Position.Y.Scale,
			action.Position.Y.Offset - action.Size.Y.Offset - 6
		)
	end

	lockBtn.MouseButton1Click:Connect(function()
		self:SetButtonLocked(not self.buttonLocked)
	end)

	action.MouseEnter:Connect(function()
		self.TweenService:Create(action, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.25
		}):Play()
		self.TweenService:Create(stroke, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Transparency = 0.3
		}):Play()
	end)

	action.MouseLeave:Connect(function()
		self.TweenService:Create(action, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.36
		}):Play()
		self.TweenService:Create(stroke, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Transparency = self.buttonLocked and 0.25 or 0.55
		}):Play()
	end)

	local dragging, dragStart, startPosition, dragDistance = false, nil, nil, 0

	action.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragging = not self.buttonLocked
		dragStart = input.Position
		startPosition = action.Position
		dragDistance = 0

		self.TweenService:Create(action, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.18
		}):Play()

		local changed
		changed = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
				if changed then changed:Disconnect() end
				self.TweenService:Create(action, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundTransparency = 0.36
				}):Play()
				if dragDistance < 8 and not self.keyListening and not self.recordingKey then
					self:PerformDropkick()
				end
			end
		end)
	end)

	self.conns.actionMove = self.UserInputService.InputChanged:Connect(function(input)
		if not dragging or self.buttonLocked then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement
			and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local delta = input.Position - dragStart
		dragDistance = math.max(dragDistance, math.abs(delta.X) + math.abs(delta.Y))
		action.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		syncLockPanelPosition()
	end)

	self:SetButtonLocked(self.buttonLocked)
	syncLockPanelPosition()
	self.uiReady = true
end

function utility:BeginDropkickHook(char)
	if not char then return warn("failed to get valid character") end
	local hum = char:WaitForChild("Humanoid", 1)
	if not hum then return warn("Failed to get humanoid") end
	if not self:CheckValidRigType(hum) then
		return self.LocalPlayer:Kick("Change avatar to R15")
	end
	local animator = hum:WaitForChild("Animator", 1)
	if not animator then return warn("failed to get animator") end
	return "success"
end

function utility:Initialize()
	self.LocalPlayer = self.Players.LocalPlayer
	if not self.LocalPlayer then return warn("failed to get localplayer") end

	pcall(makefolder, self.cacheFolder)
	self:LoadSettings()
	self.selectedMethod = "UI Button"

	self.character = self.LocalPlayer.Character or self.LocalPlayer.CharacterAdded:Wait()

	if self:BeginDropkickHook(self.character) ~= "success" then
		return
	end

	self.charadded = self.LocalPlayer.CharacterAdded:Connect(function(character)
		self:DisableInvincibility()
		self:BeginDropkickHook(character)
	end)

	self:CreateUI()
	startAutoFontWatcher()
	self:MouseDetection()
	self:StartKeyDetection()

	task.defer(function()
		self:SetupGlobalNoClip()
	end)

	return warn("success")
end

utility:Initialize()
