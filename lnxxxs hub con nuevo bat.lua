-- ===================== INTRO SEQUENCE =====================
do
        local _TS  = game:GetService("TweenService")
        local _SS  = game:GetService("SoundService")
        local _PL  = game:GetService("Players").LocalPlayer
        local _PG  = _PL:WaitForChild("PlayerGui")
        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "LNXXXS HUB"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.DisplayOrder = 999
        screenGui.Parent = _PG
        local bg = Instance.new("Frame")
        bg.Size = UDim2.new(1,0,1,0)
        bg.BackgroundColor3 = Color3.new(0,0,0)
        bg.BackgroundTransparency = 0.4
        bg.BorderSizePixel = 0
        bg.ClipsDescendants = true
        bg.Parent = screenGui
        local image = Instance.new("ImageLabel")
        image.Size = UDim2.new(1,0,1,0)
        image.BackgroundTransparency = 1
        image.Image = "rbxassetid://9jqQm"
        image.ImageColor3 = Color3.fromRGB(255,255,255)
        image.ImageTransparency = 1
        image.Parent = bg
        local leftText = Instance.new("TextLabel")
        leftText.Size = UDim2.new(0.52,0,0.22,0)
        leftText.Position = UDim2.new(-0.6,0,0.39,0)
        leftText.AnchorPoint = Vector2.new(0,0)
        leftText.BackgroundTransparency = 1
        leftText.Text = "LNXXXS"
        leftText.TextColor3 = Color3.fromRGB(255,255,255)
        leftText.TextTransparency = 0
        leftText.TextScaled = true
        leftText.Font = Enum.Font.GothamBlack
        leftText.TextXAlignment = Enum.TextXAlignment.Right
        leftText.TextStrokeTransparency = 0.4
        leftText.TextStrokeColor3 = Color3.new(0,0,0)
        leftText.Parent = bg
        local rightText = Instance.new("TextLabel")
        rightText.Size = UDim2.new(0.34,0,0.22,0)
        rightText.Position = UDim2.new(1.1,0,0.39,0)
        rightText.AnchorPoint = Vector2.new(0,0)
        rightText.BackgroundTransparency = 1
        rightText.Text = "HUB"
        rightText.TextColor3 = Color3.fromRGB(255,255,255)
        rightText.TextTransparency = 0
        rightText.TextScaled = true
        rightText.Font = Enum.Font.GothamBlack
        rightText.TextXAlignment = Enum.TextXAlignment.Left
        rightText.TextStrokeTransparency = 0.4
        rightText.TextStrokeColor3 = Color3.new(0,0,0)
        rightText.Parent = bg
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://115853391091360"
        sound.Volume = 0.75
        sound.Looped = false
        sound.TimePosition = 1.8  -- salta el inicio silencioso
        sound.Parent = _SS
        sound:Play()
        local LEFT_FINAL  = UDim2.new(0.07,0,0.39,0)
        local RIGHT_FINAL = UDim2.new(0.60,0,0.39,0)
        local slideIn = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local slideInDelay = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        _TS:Create(image, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0}):Play()
        _TS:Create(leftText, slideIn, {Position = LEFT_FINAL}):Play()
        task.delay(0.15, function()
                _TS:Create(rightText, slideInDelay, {Position = RIGHT_FINAL}):Play()
        end)
        task.wait(2.2)
        local blinkInfo = TweenInfo.new(0.10, Enum.EasingStyle.Linear)
        for i = 1, 3 do
                _TS:Create(leftText,  blinkInfo, {TextTransparency = 1}):Play()
                _TS:Create(rightText, blinkInfo, {TextTransparency = 1}):Play()
                task.wait(0.11)
                _TS:Create(leftText,  blinkInfo, {TextTransparency = 0}):Play()
                _TS:Create(rightText, blinkInfo, {TextTransparency = 0}):Play()
                task.wait(0.11)
        end
        local LEFT_OUT  = UDim2.new(-0.6,0,0.39,0)
        local RIGHT_OUT = UDim2.new(1.1,0,0.39,0)
        local slideOut = TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        local fadeOut  = TweenInfo.new(0.7, Enum.EasingStyle.Quint)
        _TS:Create(leftText,  slideOut, {Position = LEFT_OUT}):Play()
        _TS:Create(rightText, slideOut, {Position = RIGHT_OUT}):Play()
        _TS:Create(bg,    fadeOut, {BackgroundTransparency = 1}):Play()
        _TS:Create(image, fadeOut, {ImageTransparency = 1}):Play()
        task.wait(0.8)
        screenGui:Destroy()
        sound:Stop()
        sound:Destroy()
end
-- ===================== END INTRO =====================

local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService  = game:GetService("HttpService")
local Lighting     = game:GetService("Lighting")
local LP = Players.LocalPlayer

local State = {
        normalSpeed = 60, carrySpeed = 30, laggerSpeed = 13, laggerCarrySpeed = 13,
        speedType = "normal",
        laggerActive = false,
        laggerCarryActive = false,
        autoBatToggled = false,
        hittingCooldown = false, infJumpEnabled = false,
        antiRagdollEnabled = false, antiBatEnabled = false, fpsBoostEnabled = false,
        guiVisible = true,
        isStealing = false, stealStartTime = nil, lastStealTick = 0,
        medusaLastUsed = 0, medusaDebounce = false, medusaCounterEnabled = false,
        dropBrainrotActive = false,
        autoTpDownEnabled = false, autoTpDownY = 20,
        autoLeftEnabled = false, autoRightEnabled = false,
        autoLeftPhase = 1, autoRightPhase = 1,
        _tpInProgress = false,
        lastMoveDir = Vector3.new(0,0,0),
        infJumpMode = "manual",
        unwalkEnabled = false,
        dropBrainrotToggled = false,
        tpDownToggled = false,
        -- Keybinds
        keyAutoLeft  = Enum.KeyCode.Unknown,
        keyAutoRight = Enum.KeyCode.Unknown,
        keyDropBR    = Enum.KeyCode.Unknown,
        keyTpDown    = Enum.KeyCode.Unknown,
        keyAutoBat   = Enum.KeyCode.Unknown,
        -- Auto Bat avanzado
        autoBatEquippedThisRun = false,
        _autoBatTarget         = nil,
        _autoBatLastScan       = 0,
        -- Bat Counter
        batCounterEnabled  = false,
        batCounterDebounce = false,
        -- Auto Swing
        autoSwingEnabled = true,
}

-- ===================== BAT AIMBOT =====================
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local batAimbotActive = false
local batAimbotOnTarget = false
local batAimbotChaseConn = nil
local batAimbotAtkLoopRunning = false
local batAimbotLastAtk = 0
local batAimbotOgC0 = nil
local batAimbotOgBreak = nil
local batAimbotOgDead = nil
local batAimbotSmoothPos = nil
local batAimbotSmoothDir = Vector3.new(0,0,-1)
local batAimbotHealthConn = nil
local batAimbotDiedConn = nil
local batAimbotUseItem = nil

-- Find UseItem remote
for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name == "RE/UseItem" then
                batAimbotUseItem = v
                break
        end
end

local function batAimbot_isJumping(r)
        if not r then return false end
        return r.AssemblyLinearVelocity.Y > 5
end

local function batAimbot_leadPos(tr, mr)
        if not tr or not mr then return tr and tr.Position end
        local vel = tr.AssemblyLinearVelocity
        local pos = tr.Position
        local hspd = Vector3.new(vel.X, 0, vel.Z).Magnitude
        if hspd < 1 then return pos end
        local pt = 0.06
        local predicted = pos + vel * pt
        local lead = 15 + math.min(hspd * 0.1, 15)
        if batAimbot_isJumping(tr) then
                lead += 5
                pt += 0.02
                predicted = pos + vel * pt
        end
        local dir = predicted - mr.Position
        dir = dir.Magnitude > 0.1 and dir.Unit or Vector3.zero
        local raw = predicted + dir * lead
        batAimbotSmoothPos = batAimbotSmoothPos and batAimbotSmoothPos:Lerp(raw, 0.15) or raw
        return batAimbotSmoothPos
end

local function batAimbot_getRJ(char)
        if not char then return nil end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp and hrp:FindFirstChild("RootJoint") then return hrp.RootJoint end
        local lt = char:FindFirstChild("LowerTorso")
        if lt and lt:FindFirstChild("Root") then return lt.Root end
end

local function batAimbot_snapC0(char)
        local rj = batAimbot_getRJ(char)
        if rj and not batAimbotOgC0 then batAimbotOgC0 = rj.C0 end
end

local LEAN = -math.rad(42)
local function batAimbot_lean(char)
        local rj = batAimbot_getRJ(char)
        if rj and batAimbotOgC0 then
                rj.C0 = rj.C0:Lerp(batAimbotOgC0 * CFrame.Angles(LEAN, 0, 0), 0.3)
        end
end

local function batAimbot_unlean(char)
        local rj = batAimbot_getRJ(char)
        if rj and batAimbotOgC0 then rj.C0 = batAimbotOgC0 end
end

local function batAimbot_ragdoll(char)
        if not char then return end
        local h = char:FindFirstChildOfClass("Humanoid")
        if h then h.AutoRotate = false end
end

local function batAimbot_unragdoll(char)
        if not char then return end
        local h = char:FindFirstChildOfClass("Humanoid")
        if h then h.AutoRotate = true end
end

local function batAimbot_findBat()
        local char = LP.Character
        if char then
                for _, t in ipairs(char:GetChildren()) do
                        if t:IsA("Tool") then
                                local n = t.Name:lower()
                                if n:find("bat") or n:find("slap") then return t end
                        end
                end
        end
        local bp = LP:FindFirstChild("Backpack")
        if bp then
                for _, t in ipairs(bp:GetChildren()) do
                        if t:IsA("Tool") then
                                local n = t.Name:lower()
                                if n:find("bat") or n:find("slap") then return t end
                        end
                end
        end
end

local function batAimbot_getTarget()
        local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local best, dist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                        local tr = p.Character:FindFirstChild("HumanoidRootPart")
                        local h = p.Character:FindFirstChildOfClass("Humanoid")
                        if tr and h and h.Health > 0 then
                                local d = (tr.Position - root.Position).Magnitude
                                if d < dist then dist = d; best = tr end
                        end
                end
        end
        return best
end

local function batAimbot_attackPos(tc)
        if not tc then return end
        local head = tc:FindFirstChild("Head")
        if not head then return end
        return head.Position
end

local function batAimbot_swingBat()
        local char = LP.Character
        if not char then return end
        local bat = batAimbot_findBat()
        if not bat then return end
        local handle = bat:FindFirstChild("Handle")
        if handle then
                local cd = handle:FindFirstChild("ClickDetector")
                if cd and cd:IsA("ClickDetector") then
                        cd:Click()
                        return
                end
                local remote = handle:FindFirstChildOfClass("RemoteEvent")
                if remote then
                        remote:FireServer(bat)
                        return
                end
        end
        local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
        if remote and remote:IsA("RemoteEvent") then
                pcall(function() remote:FireServer() end)
                task.wait(0.15)
                pcall(function() remote:FireServer() end)
        else
                pcall(function() bat:Activate() end)
                task.wait(0.15)
                pcall(function() bat:Activate() end)
        end
        if batAimbotUseItem then batAimbotUseItem:FireServer(bat) end
end

local ATK_CD = 0.35
local BAT_SPEED = 58.5

local function batAimbot_atkLoop()
        while batAimbotActive do
                if batAimbotOnTarget then
                        local now = tick()
                        if now - batAimbotLastAtk >= ATK_CD then
                                batAimbot_swingBat()
                                batAimbotLastAtk = now
                        end
                end
                task.wait(0.1)
        end
end

local function batAimbot_antiDieOn()
        local char = LP.Character
        if not char then return end
        local h = char:FindFirstChildOfClass("Humanoid")
        if not h then return end
        batAimbotOgBreak = h.BreakJointsOnDeath
        batAimbotOgDead = h:GetStateEnabled(Enum.HumanoidStateType.Dead)
        h.BreakJointsOnDeath = false
        h:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        if batAimbotHealthConn then batAimbotHealthConn:Disconnect() end
        batAimbotHealthConn = h:GetPropertyChangedSignal("Health"):Connect(function()
                if h.Health <= 0 then h.Health = h.MaxHealth end
        end)
        if batAimbotDiedConn then batAimbotDiedConn:Disconnect() end
        batAimbotDiedConn = h.Died:Connect(function()
                task.wait()
                local nh = Instance.new("Humanoid")
                nh.Name = "ReplacedHumanoid"
                nh.Parent = char
                workspace.CurrentCamera.CameraSubject = nh
                h:Destroy()
                local nc = LP.Character
                if nc then
                        local nh2 = nc:FindFirstChildOfClass("Humanoid")
                        if nh2 then
                                nh2.BreakJointsOnDeath = false
                                nh2:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                                batAimbotHealthConn = nh2:GetPropertyChangedSignal("Health"):Connect(function()
                                        if nh2.Health <= 0 then nh2.Health = nh2.MaxHealth end
                                end)
                        end
                end
        end)
end

local function batAimbot_antiDieOff()
        if batAimbotHealthConn then batAimbotHealthConn:Disconnect(); batAimbotHealthConn = nil end
        if batAimbotDiedConn then batAimbotDiedConn:Disconnect(); batAimbotDiedConn = nil end
        local char = LP.Character
        if char then
                local h = char:FindFirstChildOfClass("Humanoid")
                if h then
                        if batAimbotOgBreak ~= nil then h.BreakJointsOnDeath = batAimbotOgBreak end
                        if batAimbotOgDead ~= nil then h:SetStateEnabled(Enum.HumanoidStateType.Dead, batAimbotOgDead) end
                end
        end
end

local function batAimbot_stop()
        if batAimbotChaseConn then batAimbotChaseConn:Disconnect(); batAimbotChaseConn = nil end
        batAimbotActive = false
        batAimbotOnTarget = false
        batAimbotLastAtk = 0
        batAimbot_antiDieOff()
        local char = LP.Character
        if char then
                batAimbot_unragdoll(char)
                batAimbot_unlean(char)
                local r = char:FindFirstChild("HumanoidRootPart")
                local h = char:FindFirstChildOfClass("Humanoid")
                if r then r.AssemblyLinearVelocity = Vector3.zero end
                if h then h.AutoRotate = true end
        end
end

local function batAimbot_start()
        if batAimbotChaseConn then batAimbotChaseConn:Disconnect() end
        batAimbotActive = true
        batAimbotLastAtk = 0
        batAimbot_antiDieOn()
        task.spawn(batAimbot_atkLoop)
        batAimbotChaseConn = RunService.RenderStepped:Connect(function()
                if not batAimbotActive then return end
                local char = LP.Character
                if not char then return end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not root or not hum then return end
                batAimbot_snapC0(char)
                if not char:FindFirstChildOfClass("Tool") then
                        local bat = batAimbot_findBat()
                        if bat then
                                pcall(function() hum:EquipTool(bat) end)
                                task.wait(0.05)
                        end
                end
                local tr = batAimbot_getTarget()
                if not tr then
                        if batAimbotOnTarget then batAimbotOnTarget = false; batAimbot_unragdoll(char) end
                        hum.AutoRotate = true
                        batAimbot_unlean(char)
                        root.AssemblyLinearVelocity = Vector3.zero
                        return
                end
                local tc = tr.Parent
                if not tc then return end
                local dest = batAimbot_attackPos(tc)
                if dest then
                        local d = (root.Position - dest).Magnitude
                        if d <= 4 then
                                if not batAimbotOnTarget then batAimbotOnTarget = true; batAimbot_ragdoll(char) end
                                root.CFrame = root.CFrame:Lerp(CFrame.new(dest), 0.6)
                                root.AssemblyLinearVelocity = Vector3.zero
                                batAimbot_lean(char)
                        else
                                if batAimbotOnTarget then batAimbotOnTarget = false; batAimbot_unragdoll(char) end
                                root.AssemblyLinearVelocity = (dest - root.Position).Unit * BAT_SPEED
                                batAimbot_lean(char)
                        end
                        return
                end
                if batAimbotOnTarget then batAimbotOnTarget = false; batAimbot_unragdoll(char) end
                local lp2 = batAimbot_leadPos(tr, root)
                local dir = lp2 - root.Position
                if dir.Magnitude > 0.1 then
                        local nd = dir.Unit
                        batAimbotSmoothDir = batAimbotSmoothDir:Lerp(nd, 0.15)
                        if batAimbotSmoothDir.Magnitude > 0.05 then
                                root.AssemblyLinearVelocity = batAimbotSmoothDir * BAT_SPEED
                        else
                                root.AssemblyLinearVelocity = Vector3.zero
                        end
                else
                        root.AssemblyLinearVelocity = Vector3.zero
                end
                batAimbot_lean(char)
        end)
end

local function startBatAimbot() batAimbot_start() end
local function stopBatAimbot()  batAimbot_stop()  end
-- ===================== END BAT AIMBOT =====================


-- ========== AUTO-STEAL ==========
local AutoSteal = {
        Enabled = false,
        Radius = 61,
        Duration = 1.35,
        IsStealing = false,
        Data = {},
        ProgressFill = nil,
        ProgressText = nil,
}
local function isMyPlotByName(plotName)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return false end
        local plot = plots:FindFirstChild(plotName)
        if not plot then return false end
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
                local yb = sign:FindFirstChild("YourBase")
                if yb and yb:IsA("BillboardGui") then return yb.Enabled == true end
        end
        return false
end
local function findNearestPrompt()
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local plots = workspace:FindFirstChild("Plots")
        if not plots then return nil end
        local bestPrompt, bestDist, bestName = nil, math.huge, nil
        for _, plot in ipairs(plots:GetChildren()) do
                if isMyPlotByName(plot.Name) then continue end
                local podiums = plot:FindFirstChild("AnimalPodiums")
                if not podiums then continue end
                for _, pod in ipairs(podiums:GetChildren()) do
                        pcall(function()
                                local base = pod:FindFirstChild("Base")
                                local spawn = base and base:FindFirstChild("Spawn")
                                if spawn then
                                        local dist = (spawn.Position - root.Position).Magnitude
                                        if dist < bestDist and dist <= AutoSteal.Radius then
                                                local att = spawn:FindFirstChild("PromptAttachment")
                                                if att then
                                                        for _, child in ipairs(att:GetChildren()) do
                                                                if child:IsA("ProximityPrompt") then
                                                                        bestPrompt, bestDist, bestName = child, dist, pod.Name
                                                                        break
                                                                end
                                                        end
                                                end
                                        end
                                end
                        end)
                end
        end
        return bestPrompt, bestDist, bestName
end
local function executeSteal(prompt, animalName)
        if AutoSteal.IsStealing then return end
        if not AutoSteal.Data[prompt] then
                AutoSteal.Data[prompt] = {hold = {}, trigger = {}, ready = true}
                pcall(function()
                        if getconnections then
                                for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                                        if c.Function then table.insert(AutoSteal.Data[prompt].hold, c.Function) end
                                end
                                for _, c in ipairs(getconnections(prompt.Triggered)) do
                                        if c.Function then table.insert(AutoSteal.Data[prompt].trigger, c.Function) end
                                end
                        end
                end)
        end
        local data = AutoSteal.Data[prompt]
        if not data.ready then return end
        data.ready = false
        AutoSteal.IsStealing = true
        local startTime = tick()
        local conn
        conn = RunService.Heartbeat:Connect(function()
                if not AutoSteal.IsStealing then
                        conn:Disconnect()
                        return
                end
                local prog = math.clamp((tick() - startTime) / AutoSteal.Duration, 0, 1)
                if AutoSteal.ProgressFill then
                        AutoSteal.ProgressFill.Size = UDim2.new(prog, 0, 1, 0)
                end
                if AutoSteal.ProgressText then
                        AutoSteal.ProgressText.Text = math.floor(prog * 100).."%"
                end
        end)
        task.spawn(function()
                for _, f in ipairs(data.hold) do task.spawn(f) end
                task.wait(AutoSteal.Duration)
                for _, f in ipairs(data.trigger) do task.spawn(f) end
                AutoSteal.IsStealing = false
                data.ready = true
                task.wait(0.6)
                if not AutoSteal.IsStealing and AutoSteal.ProgressFill then
                        TweenService:Create(AutoSteal.ProgressFill, TweenInfo.new(0.4), {Size = UDim2.new(0,0,1,0)}):Play()
                end
                if AutoSteal.ProgressText then
                        AutoSteal.ProgressText.Text = "0%"
                end
        end)
end
local autoStealConnection = nil
local function startAutoSteal()
        if autoStealConnection then return end
        autoStealConnection = RunService.Heartbeat:Connect(function()
                if AutoSteal.Enabled and not AutoSteal.IsStealing then
                        local p, _, name = findNearestPrompt()
                        if p then executeSteal(p, name) end
                end
        end)
end
local function stopAutoSteal()
        if autoStealConnection then
                autoStealConnection:Disconnect()
                autoStealConnection = nil
        end
        AutoSteal.IsStealing = false
        for k, v in pairs(AutoSteal.Data) do
                if v.ready ~= nil then v.ready = true end
        end
end
-- ========== FIN AUTO-STEAL ==========

local MOVE_KEYS = {
        [Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,
        [Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
        [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,
        [Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true,
}

local POS = {
        L1 = Vector3.new(-476.48,-6.28,92.73), L2 = Vector3.new(-483.12,-4.95,94.80),
        R1 = Vector3.new(-476.16,-6.52,25.62), R2 = Vector3.new(-483.04,-5.09,23.14),
}
local Conns = {
        autoSteal = nil, antiRag = nil, antiBat = nil,
        autoLeft = nil, autoRight = nil,
        anchor = {}, progress = nil,
}
local h, hrp, speedLbl
local setAutoLeft, setAutoRight
local setInstaGrab, setAutoBat, setInfJump, setAntiRag, setAntiBat, setFps, setMedusaCounter, setAutoTpDown
local setBatCounter, setAutoSwing
local setUnwalkToggle
local setupMedusaCounter, stopMedusaCounter, startAntiRagdoll, stopAntiRagdoll, startAntiBat, stopAntiBat
local applyFPSBoost
local modeValLbl, normalBox, carryBox, laggerBox, carryLaggerBox
local setSpeedToggleUI, setLaggerToggleUI
local progressRadLbl
local setMenuDropBR, setMenuTpDown

-- ================= AUTO-SAVE =================
local saveDebounce = false
local function autoSaveConfig()
        if saveDebounce then return end
        saveDebounce = true
        task.delay(0.5, function()
                local ok, err = pcall(function()
                        local cfg = {
                                normalSpeed       = State.normalSpeed,
                                carrySpeed        = State.carrySpeed,
                                laggerSpeed       = State.laggerSpeed,
                                laggerCarrySpeed  = State.laggerCarrySpeed,
                                speedType         = State.speedType,
                                laggerActive      = State.laggerActive,
                                laggerCarryActive = State.laggerCarryActive,
                                autoBatToggled    = State.autoBatToggled,
                                autoLeftEnabled   = State.autoLeftEnabled,
                                autoRightEnabled  = State.autoRightEnabled,
                                autoStealEnabled  = AutoSteal.Enabled,
                                grabRadius        = AutoSteal.Radius,
                                infJump           = State.infJumpEnabled,
                                infJumpMode       = State.infJumpMode,
                                antiRagdoll       = State.antiRagdollEnabled,
                                antiBat           = State.antiBatEnabled,
                                fpsBoost          = State.fpsBoostEnabled,
                                medusaCounter     = State.medusaCounterEnabled,
                                unwalkEnabled     = State.unwalkEnabled,
                                autoTpDown        = State.autoTpDownEnabled,
                                autoTpDownY       = State.autoTpDownY,
                                keyAutoLeft       = State.keyAutoLeft  and State.keyAutoLeft.Name  or "Unknown",
                                keyAutoRight      = State.keyAutoRight and State.keyAutoRight.Name or "Unknown",
                                keyDropBR         = State.keyDropBR   and State.keyDropBR.Name    or "Unknown",
                                keyTpDown         = State.keyTpDown   and State.keyTpDown.Name    or "Unknown",
                                keyAutoBat        = State.keyAutoBat  and State.keyAutoBat.Name   or "Unknown",
                                batCounterEnabled = State.batCounterEnabled,
                                autoSwingEnabled  = State.autoSwingEnabled,
                                -- Auto grab / steal siempre activo
                                autoGrabAlways    = AutoSteal.Enabled,
                        }
                        writefile("VexulHubConfig.json", HttpService:JSONEncode(cfg))
                end)
                if not ok then warn("[AutoSave] Error: " .. tostring(err)) end
                saveDebounce = false
        end)
end

-- ================= INSTANT RESET =================
local resetPos = Vector3.new(0.076, 99997.35, -0.517)
local activeResetClone = nil
local function cleanupReset()
        if activeResetClone then activeResetClone:Destroy(); activeResetClone = nil end
        workspace.CurrentCamera.CameraSubject = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        pcall(function()
                local hGui = LP.PlayerGui:FindFirstChild("Health")
                if hGui then hGui.Enabled = true end
        end)
end
local function doInstantReset()
        local char = LP.Character
        local hrp2 = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp2 or not hum then return end
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        cleanupReset()
        pcall(function()
                local hGui = LP.PlayerGui:FindFirstChild("Health")
                if hGui then hGui.Enabled = false end
                local head = char:FindFirstChild("Head")
                if head then local died = head:FindFirstChild("Died"); if died then died.Volume = 0 end end
        end)
        char.Archivable = true
        local clone = char:Clone()
        clone.Name = "FakePlayer"
        clone.Parent = workspace
        activeResetClone = clone
        for _, v in ipairs(clone:GetDescendants()) do
                if v:IsA("LuaSourceContainer") then v:Destroy()
                elseif v:IsA("BasePart") then v.Anchored = true; v.CanCollide = false end
        end
        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
        local oldCamCF = workspace.CurrentCamera.CFrame
        local carpet = LP.Backpack:FindFirstChild("Flying Carpet")
        if carpet then carpet.Parent = char end
        task.spawn(function()
                for i = 1, 10 do
                        if hrp2 and hrp2.Parent then
                                hrp2.CFrame = CFrame.new(resetPos)
                                hrp2.AssemblyLinearVelocity = Vector3.zero
                        end
                        RunService.PreSimulation:Wait()
                end
                hum.Health = 0
        end)
        task.spawn(function()
                while activeResetClone and LP.Character == char do
                        workspace.CurrentCamera.CFrame = oldCamCF
                        RunService.RenderStepped:Wait()
                end
                cleanupReset()
        end)
end
LP.CharacterAdded:Connect(function()
        task.wait(0.5)
        cleanupReset()
end)

-- ================= MOBILE BUTTONS =================
local MobileButtons = {
        Visible = true,
        Locked = true,
        Frame = nil,
        Containers = {},
        Buttons = {}
}
local function refreshUIToggles()
        if setSpeedToggleUI then setSpeedToggleUI(State.speedType == "carry") end
        if setLaggerToggleUI then setLaggerToggleUI(State.laggerActive) end
        if State.laggerCarryActive then
                modeValLbl.Text = "Lagger Carry"
        elseif State.laggerActive then
                modeValLbl.Text = "Lagger Normal"
        else
                modeValLbl.Text = (State.speedType == "normal") and "Normal" or "Carry"
        end
end
local _autoGrabManualOn = false  -- rastrea si Auto Grab fue activado manualmente

local function deactivateAllSpeedModes()
        if State.speedType == "carry" then
                State.speedType = "normal"
                if MobileButtons.Buttons.carrySpeed then MobileButtons.Buttons.carrySpeed(false) end
        end
        if State.laggerActive then
                State.laggerActive = false
                if not _autoGrabManualOn then
                        AutoSteal.Enabled = false
                        if setInstaGrab then setInstaGrab(false) end
                        stopAutoSteal()
                end
                if MobileButtons.Buttons.lagger then MobileButtons.Buttons.lagger(false) end
        end
        if State.laggerCarryActive then
                State.laggerCarryActive = false
                if not _autoGrabManualOn then
                        AutoSteal.Enabled = false
                        if setInstaGrab then setInstaGrab(false) end
                        stopAutoSteal()
                end
                if MobileButtons.Buttons.laggerCarry then MobileButtons.Buttons.laggerCarry(false) end
        end
end
local function toggleSpeedType()
        if State.speedType == "carry" then
                State.speedType = "normal"
                refreshUIToggles(); autoSaveConfig()
                if MobileButtons.Buttons.carrySpeed then MobileButtons.Buttons.carrySpeed(false) end
                return
        end
        deactivateAllSpeedModes()
        State.speedType = "carry"
        refreshUIToggles(); autoSaveConfig()
        if MobileButtons.Buttons.carrySpeed then MobileButtons.Buttons.carrySpeed(true) end
end
local function toggleLagger()
        if State.laggerActive then
                State.laggerActive = false
                if not _autoGrabManualOn then
                        AutoSteal.Enabled = false
                        if setInstaGrab then setInstaGrab(false) end
                        stopAutoSteal()
                end
                refreshUIToggles(); autoSaveConfig()
                if MobileButtons.Buttons.lagger then MobileButtons.Buttons.lagger(false) end
                return
        end
        deactivateAllSpeedModes()
        State.laggerActive = true; AutoSteal.Enabled = true
        if setInstaGrab then setInstaGrab(true) end
        startAutoSteal(); refreshUIToggles(); autoSaveConfig()
        if MobileButtons.Buttons.lagger then MobileButtons.Buttons.lagger(true) end
end
local function toggleLaggerCarry()
        if State.laggerCarryActive then
                State.laggerCarryActive = false
                if not _autoGrabManualOn then
                        AutoSteal.Enabled = false
                        if setInstaGrab then setInstaGrab(false) end
                        stopAutoSteal()
                end
                refreshUIToggles(); autoSaveConfig()
                if MobileButtons.Buttons.laggerCarry then MobileButtons.Buttons.laggerCarry(false) end
                return
        end
        deactivateAllSpeedModes()
        State.laggerCarryActive = true; AutoSteal.Enabled = true
        if setInstaGrab then setInstaGrab(true) end
        startAutoSteal(); refreshUIToggles(); autoSaveConfig()
        if MobileButtons.Buttons.laggerCarry then MobileButtons.Buttons.laggerCarry(true) end
end
local function getCurrentSpeed()
        if State.laggerCarryActive then return State.laggerCarrySpeed
        elseif State.laggerActive  then return State.laggerSpeed
        else return State.speedType == "normal" and State.normalSpeed or State.carrySpeed end
end
local function getAutoMoveSpeed()
        if State.laggerCarryActive then return State.normalSpeed
        elseif State.laggerActive  then return State.laggerSpeed
        else return State.normalSpeed end
end
local function tpToGround()
        local char = LP.Character; if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart"); if not root then return end
        local rot  = root.CFrame.Rotation
        local rp   = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = {char}
        local rr = workspace:Raycast(root.Position, Vector3.new(0, -500, 0), rp)
        if rr then root.CFrame = CFrame.new(rr.Position + Vector3.new(0,3,0)) * rot
        else        root.CFrame = CFrame.new(root.Position + Vector3.new(0,-20,0)) * rot end
end
local DROP_AUTO_OFF_DELAY = 0.15
local function runDropBrainrot()
        if State.dropBrainrotActive then return end
        State.dropBrainrotActive = true
        task.spawn(function()
                local colConn = RunService.Stepped:Connect(function()
                        if not State.dropBrainrotActive then return end
                        for _, p in ipairs(Players:GetPlayers()) do
                                if p ~= LP and p.Character then
                                        for _, part in ipairs(p.Character:GetChildren()) do
                                                if part:IsA("BasePart") then part.CanCollide = false end
                                        end
                                end
                        end
                end)
                task.spawn(function()
                        while State.dropBrainrotActive do
                                RunService.Heartbeat:Wait()
                                local c = LP.Character
                                local root = c and c:FindFirstChild("HumanoidRootPart")
                                if not root then continue end
                                local vel = root.AssemblyLinearVelocity
                                root.AssemblyLinearVelocity = vel * 10000 + Vector3.new(0, 10000, 0)
                                RunService.RenderStepped:Wait()
                                if root and root.Parent then root.AssemblyLinearVelocity = vel end
                                RunService.Stepped:Wait()
                                if root and root.Parent then root.AssemblyLinearVelocity = vel + Vector3.new(0, 0.1, 0) end
                        end
                end)
                task.wait(DROP_AUTO_OFF_DELAY)
                State.dropBrainrotActive = false
                colConn:Disconnect()
        end)
end

-- ================= MOBILE PANEL =================
local function createMobilePanel()
        local panel = Instance.new("ScreenGui")
        panel.Name = "LnxxxshubButtons"
        panel.Parent = LP:WaitForChild("PlayerGui")
        panel.ResetOnSpawn = false
        panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local BTN_W = 58; local BTN_H = 58; local CORNER = 14; local GAP = 12
        local COL1_X = -(BTN_W + GAP + BTN_W + 10)
        local COL2_X = -(BTN_W + 10)
        local BASE_Y = 0.30
        local ROW_Y = {
                -((BTN_H*4+GAP*3)/2),
                -((BTN_H*4+GAP*3)/2)+(BTN_H+GAP),
                -((BTN_H*4+GAP*3)/2)+(BTN_H+GAP)*2,
                -((BTN_H*4+GAP*3)/2)+(BTN_H+GAP)*3
        }
        local GROUP_OFFSET_KEY = "LnxxxsGroupOffset.txt"
        local groupOffsetX = 0; local groupOffsetY = 0
        local btnBasePositions = {}
        local function applyGroupOffset(ox, oy)
                groupOffsetX = ox; groupOffsetY = oy
                for _, c in ipairs(MobileButtons.Containers) do
                        local base = btnBasePositions[c]
                        if base then
                                c.Position = UDim2.new(base.X.Scale, base.X.Offset+ox, base.Y.Scale, base.Y.Offset+oy)
                        end
                end
        end
        local function saveGroupOffset()
                -- posición no guardada
        end
        local function loadGroupOffset()
                -- posición no cargada
        end
        local groupDragging = false; local groupDragStart = nil
        local groupStartOX, groupStartOY = 0, 0
        local dragOverlay = Instance.new("Frame")
        dragOverlay.Name = "DragOverlay"; dragOverlay.Parent = panel
        dragOverlay.BackgroundTransparency = 1; dragOverlay.BorderSizePixel = 0
        dragOverlay.Size = UDim2.new(1,0,1,0); dragOverlay.Position = UDim2.new(0,0,0,0)
        dragOverlay.ZIndex = 50; dragOverlay.Active = false
        dragOverlay.InputBegan:Connect(function(input)
                if MobileButtons.Locked then return end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        groupDragging = true; groupDragStart = input.Position
                        groupStartOX = groupOffsetX; groupStartOY = groupOffsetY
                        input.Changed:Connect(function()
                                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancelled then
                                        groupDragging = false; saveGroupOffset()
                                end
                        end)
                end
        end)
        UIS.InputChanged:Connect(function(input)
                if not groupDragging then return end
                if MobileButtons.Locked then groupDragging = false; return end
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        local delta = input.Position - groupDragStart
                        applyGroupOffset(groupStartOX + delta.X, groupStartOY + delta.Y)
                end
        end)
        MobileButtons.SetGroupDrag = function(locked) dragOverlay.Active = not locked end
        MobileButtons.RegisterBase = function(c, pos) btnBasePositions[c] = pos end
        MobileButtons.LoadGroupOffset = loadGroupOffset
        local function makeSeparateBtn(name, text, defaultPos, saveKey, callback, isToggle)
                local container = Instance.new("Frame")
                container.Name = name; container.Parent = panel
                container.BackgroundColor3 = Color3.fromRGB(0,0,0)
                container.BackgroundTransparency = 0; container.BorderSizePixel = 0
                container.Size = UDim2.new(0,BTN_W,0,BTN_H)
                container.Position = defaultPos
                container:SetAttribute("SaveKey", saveKey)
                Instance.new("UICorner", container).CornerRadius = UDim.new(0, CORNER)
                local btn = Instance.new("TextButton", container)
                btn.Size = UDim2.new(1,0,1,0); btn.BackgroundTransparency = 1
                btn.BorderSizePixel = 0; btn.Font = Enum.Font.GothamBlack
                btn.Text = text; btn.TextColor3 = Color3.fromRGB(255,255,255)
                btn.TextSize = 12; btn.TextWrapped = true; btn.AutoButtonColor = false
                local active = false
                local function setActive(state)
                        active = state
                        if active then container.BackgroundColor3 = Color3.fromRGB(255,255,255); btn.TextColor3 = Color3.fromRGB(0,0,0)
                        else           container.BackgroundColor3 = Color3.fromRGB(0,0,0);       btn.TextColor3 = Color3.fromRGB(255,255,255) end
                end
                btn.MouseButton1Down:Connect(function()
                        if not isToggle then container.BackgroundColor3 = Color3.fromRGB(255,255,255); btn.TextColor3 = Color3.fromRGB(0,0,0) end
                end)
                btn.MouseButton1Up:Connect(function()
                        if not isToggle then container.BackgroundColor3 = Color3.fromRGB(0,0,0); btn.TextColor3 = Color3.fromRGB(255,255,255) end
                end)
                btn.MouseButton1Click:Connect(function()
                        if not MobileButtons.Locked then return end
                        if isToggle then setActive(not active) end
                        if callback then callback(setActive, active) end
                end)
                MobileButtons.RegisterBase(container, defaultPos)
                container.Visible = MobileButtons.Visible
                table.insert(MobileButtons.Containers, container)
                return setActive
        end
        local dropBRSetActive = makeSeparateBtn("BtnDropBR","DROP\nBR",
                UDim2.new(1,COL1_X,BASE_Y,ROW_Y[1]),"VexulBtn_dropbr.txt",
                function(setActive)
                        runDropBrainrot()
                        if setMenuDropBR then setMenuDropBR(true) end
                        task.delay(0.5, function() if setMenuDropBR then setMenuDropBR(false) end; setActive(false) end)
                end, true)
        local autoLeftSetActive = makeSeparateBtn("BtnAutoLeft","AUTO\nLEFT",
                UDim2.new(1,COL2_X,BASE_Y,ROW_Y[1]),"VexulBtn_autoleft.txt",
                function(setActive)
                        State.autoLeftEnabled = not State.autoLeftEnabled
                        if setAutoLeft then setAutoLeft(State.autoLeftEnabled) end
                        if State.autoLeftEnabled then startAutoLeft(); setActive(true)
                        else stopAutoLeft(); setActive(false) end
                        autoSaveConfig()
                end, true)
        local autoBatSetActive = makeSeparateBtn("BtnAutoBat","BAT\nAIMBOT",
                UDim2.new(1,COL1_X,BASE_Y,ROW_Y[2]),"VexulBtn_autobat.txt",
                function(setActive)
                        State.autoBatToggled = not State.autoBatToggled
                        if State.autoBatToggled then
                                startBatAimbot()
                        else
                                stopBatAimbot()
                        end
                        setActive(State.autoBatToggled)
                        if setAutoBat then setAutoBat(State.autoBatToggled) end
                        autoSaveConfig()
                end, true)
        local autoRightSetActive = makeSeparateBtn("BtnAutoRight","AUTO\nRIGHT",
                UDim2.new(1,COL2_X,BASE_Y,ROW_Y[2]),"VexulBtn_autoright.txt",
                function(setActive)
                        State.autoRightEnabled = not State.autoRightEnabled
                        if setAutoRight then setAutoRight(State.autoRightEnabled) end
                        if State.autoRightEnabled then startAutoRight(); setActive(true)
                        else stopAutoRight(); setActive(false) end
                        autoSaveConfig()
                end, true)
        local tpDownSetActive = makeSeparateBtn("BtnTpDown","TP\nDOWN",
                UDim2.new(1,COL1_X,BASE_Y,ROW_Y[3]),"VexulBtn_tpdown.txt",
                function(setActive)
                        tpToGround()
                        if setMenuTpDown then setMenuTpDown(true) end
                        task.delay(0.5, function()
                                if setMenuTpDown then setMenuTpDown(false) end
                                setActive(false)
                        end)
                end, true)

        local carrySpeedSetActive = makeSeparateBtn("BtnCarrySpd", "CARRY\nSPD",
                UDim2.new(1, COL2_X, BASE_Y, ROW_Y[3]), "VexulBtn_carryspd.txt",
                function(setActive)
                        toggleSpeedType()
                        setActive(State.speedType == "carry")
                end, true)

        local laggerCarrySetActive = makeSeparateBtn("BtnLaggerCarry", "LAGGER\nCARRY",
                UDim2.new(1, COL1_X, BASE_Y, ROW_Y[4]), "VexulBtn_laggercarry.txt",
                function(setActive)
                        toggleLaggerCarry()
                        setActive(State.laggerCarryActive)
                end, true)

        local laggerSetActive = makeSeparateBtn("BtnLaggerMode", "LAGGER\nMODE",
                UDim2.new(1, COL2_X, BASE_Y, ROW_Y[4]), "VexulBtn_laggermode.txt",
                function(setActive)
                        toggleLagger()
                        setActive(State.laggerActive)
                end, true)

        MobileButtons.Buttons = {
                autoLeft = autoLeftSetActive,
                autoRight = autoRightSetActive,
                autoBat = autoBatSetActive,
                carrySpeed = carrySpeedSetActive,
                lagger = laggerSetActive,
                dropBR = dropBRSetActive,
                tpDown = tpDownSetActive,
                laggerCarry = laggerCarrySetActive,
        }

        task.spawn(function()
                task.wait(0.1)
                -- Cargar offset guardado del grupo (mueve todos juntos)
                if MobileButtons.LoadGroupOffset then MobileButtons.LoadGroupOffset() end
                if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(State.autoLeftEnabled) end
                if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(State.autoRightEnabled) end
                if MobileButtons.Buttons.autoBat then MobileButtons.Buttons.autoBat(State.autoBatToggled) end
                if MobileButtons.Buttons.carrySpeed then MobileButtons.Buttons.carrySpeed(State.speedType == "carry") end
                if MobileButtons.Buttons.lagger then MobileButtons.Buttons.lagger(State.laggerActive) end
                if MobileButtons.Buttons.laggerCarry then MobileButtons.Buttons.laggerCarry(State.laggerCarryActive) end
        end)

        return panel
end

-- ================= INTERFACE GRAPHIQUE =================
local C_BG      = Color3.fromRGB(10,10,10)
local C_PANEL   = Color3.fromRGB(18,18,18)
local C_ROW     = Color3.fromRGB(24,24,24)
local C_ROW_HOV = Color3.fromRGB(32,32,32)
local C_BORDER  = Color3.fromRGB(45,45,45)
local C_BORDER2 = Color3.fromRGB(60,60,60)
local C_HEADER  = Color3.fromRGB(14,14,14)
local C_ACCENT  = Color3.fromRGB(220,220,220)
local C_ACCENT2 = Color3.fromRGB(160,160,160)
local C_DIM     = Color3.fromRGB(90,90,90)
local C_WHITE   = Color3.fromRGB(255,255,255)
local C_ON_BG   = Color3.fromRGB(55,55,55)
local C_OFF_BG  = Color3.fromRGB(22,22,22)
local C_KEY_BG  = Color3.fromRGB(0,0,0)


for _, name in pairs({"JispiHubGUI","VexulHubGUI"}) do
        local old = game:GetService("CoreGui"):FindFirstChild(name)
        if old then old:Destroy() end
        local old2 = LP:FindFirstChild("PlayerGui") and LP.PlayerGui:FindFirstChild(name)
        if old2 then old2:Destroy() end
end

local closeBtnRef = nil
local miniButtonRef = nil
local miniBtn = nil

local function makeMainDraggable(frame)
        local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
        local startCloseBtnPos
        
        frame.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        dragStart = inp.Position
                        startPos = frame.Position
                        if closeBtnRef then startCloseBtnPos = closeBtnRef.Position end
                        inp.Changed:Connect(function()
                                if inp.UserInputState == Enum.UserInputState.End or inp.UserInputState == Enum.UserInputState.Cancelled then
                                        dragging = false
                                end
                        end)
                end
        end)
        
        frame.InputChanged:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
                        dragInput = inp
                end
        end)
        
        UIS.InputChanged:Connect(function(inp)
                if inp == dragInput and dragging then
                        local dx = inp.Position.X - dragStart.X
                        local dy = inp.Position.Y - dragStart.Y
                        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dx, startPos.Y.Scale, startPos.Y.Offset + dy)
                        if closeBtnRef and startCloseBtnPos then
                                closeBtnRef.Position = UDim2.new(startCloseBtnPos.X.Scale, startCloseBtnPos.X.Offset + dx, startCloseBtnPos.Y.Scale, startCloseBtnPos.Y.Offset + dy)
                        end
                end
        end)
end

local function makeMiniDraggable(frame)
        local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
        
        frame.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        dragStart = inp.Position
                        startPos = frame.Position
                        inp.Changed:Connect(function()
                                if inp.UserInputState == Enum.UserInputState.End or inp.UserInputState == Enum.UserInputState.Cancelled then
                                        dragging = false
                                end
                        end)
                end
        end)
        
        frame.InputChanged:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
                        dragInput = inp
                end
        end)
        
        UIS.InputChanged:Connect(function(inp)
                if inp == dragInput and dragging then
                        local dx = inp.Position.X - dragStart.X
                        local dy = inp.Position.Y - dragStart.Y
                        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dx, startPos.Y.Scale, startPos.Y.Offset + dy)
                end
        end)
end

local gui = Instance.new("ScreenGui")
gui.Name="LnxxxsHubGUI"; gui.ResetOnSpawn=false; gui.DisplayOrder=9999
gui.IgnoreGuiInset=true; gui.Parent=LP:WaitForChild("PlayerGui")

-- ========================================================================
-- AUTO STEAL UI — Banner (Ping/FPS) + barra verde sobre fondo negro
-- ========================================================================
local stealProgressBar  -- referencia al container principal (para drag/save)
local autoStealContainer = nil
local autoStealBannerFrame = nil
local autoStealInfoLabel = nil
local autoStealProgressBarBg = nil
local autoStealProgressFill = nil
local autoStealPercentLabel = nil

do
        autoStealContainer = Instance.new("Frame", gui)
        autoStealContainer.Size = UDim2.new(0, 260, 0, 70)
        autoStealContainer.Position = UDim2.new(0.5, -130, 0, 10)
        autoStealContainer.AnchorPoint = Vector2.new(0, 0)
        autoStealContainer.BackgroundTransparency = 1
        autoStealContainer.BorderSizePixel = 0
        autoStealContainer.ZIndex = 9000

        stealProgressBar = autoStealContainer  -- alias para save/load (drag desactivado)

        -- Banner superior negro con texto Ping + FPS
        autoStealBannerFrame = Instance.new("Frame", autoStealContainer)
        autoStealBannerFrame.Size = UDim2.new(1, 0, 0, 30)
        autoStealBannerFrame.Position = UDim2.new(0, 0, 0, 0)
        autoStealBannerFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        autoStealBannerFrame.BackgroundTransparency = 0.15
        autoStealBannerFrame.BorderSizePixel = 0
        autoStealBannerFrame.ZIndex = 9001
        Instance.new("UICorner", autoStealBannerFrame).CornerRadius = UDim.new(0, 8)

        autoStealInfoLabel = Instance.new("TextLabel", autoStealBannerFrame)
        autoStealInfoLabel.Size = UDim2.new(1, 0, 1, 0)
        autoStealInfoLabel.BackgroundTransparency = 1
        autoStealInfoLabel.Font = Enum.Font.GothamBold
        autoStealInfoLabel.TextSize = 13
        autoStealInfoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        autoStealInfoLabel.Text = "LNXXXS HUB | Ping: 0ms | FPS: 0"
        autoStealInfoLabel.TextXAlignment = Enum.TextXAlignment.Center
        autoStealInfoLabel.ZIndex = 9002

        -- Actualizar Ping y FPS en tiempo real
        task.spawn(function()
                while true do
                        task.wait(1)
                        pcall(function()
                                local ping = math.floor(LP:GetNetworkPing() * 1000)
                                local fps  = math.floor(1 / RunService.RenderStepped:Wait())
                                if autoStealInfoLabel and autoStealInfoLabel.Parent then
                                        autoStealInfoLabel.Text = "LNXXXS HUB | Ping: "..ping.."ms | FPS: "..fps
                                end
                        end)
                end
        end)

        -- Barra de progreso (fondo negro)
        autoStealProgressBarBg = Instance.new("Frame", autoStealContainer)
        autoStealProgressBarBg.Size = UDim2.new(1, 0, 0, 14)
        autoStealProgressBarBg.Position = UDim2.new(0, 0, 0, 34)
        autoStealProgressBarBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        autoStealProgressBarBg.BackgroundTransparency = 0.25
        autoStealProgressBarBg.BorderSizePixel = 0
        autoStealProgressBarBg.ZIndex = 9001
        Instance.new("UICorner", autoStealProgressBarBg).CornerRadius = UDim.new(0, 10)

        -- Fill verde
        autoStealProgressFill = Instance.new("Frame", autoStealProgressBarBg)
        autoStealProgressFill.Size = UDim2.new(0, 0, 1, 0)
        autoStealProgressFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        autoStealProgressFill.BorderSizePixel = 0
        autoStealProgressFill.ZIndex = 9002
        Instance.new("UICorner", autoStealProgressFill).CornerRadius = UDim.new(0, 10)

        -- Label % centrado
        autoStealPercentLabel = Instance.new("TextLabel", autoStealProgressBarBg)
        autoStealPercentLabel.Size = UDim2.new(1, 0, 1, 0)
        autoStealPercentLabel.BackgroundTransparency = 1
        autoStealPercentLabel.Font = Enum.Font.GothamBold
        autoStealPercentLabel.TextSize = 11
        autoStealPercentLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
        autoStealPercentLabel.Text = "0%"
        autoStealPercentLabel.ZIndex = 9003

        -- Steal Radius label debajo de la barra
        progressRadLbl = Instance.new("TextLabel", autoStealContainer)
        progressRadLbl.Size = UDim2.new(1, 0, 0, 14)
        progressRadLbl.Position = UDim2.new(0, 0, 0, 52)
        progressRadLbl.BackgroundTransparency = 1
        progressRadLbl.Text = "Steal Radius: "..AutoSteal.Radius
        progressRadLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
        progressRadLbl.Font = Enum.Font.GothamBold
        progressRadLbl.TextSize = 10
        progressRadLbl.TextXAlignment = Enum.TextXAlignment.Center
        progressRadLbl.ZIndex = 9001

        -- Conectar referencias de AutoSteal
        AutoSteal.ProgressFill = autoStealProgressFill
        AutoSteal.ProgressText = autoStealPercentLabel
end

-- Barra fija, sin drag ni save/load de posición
local function loadStealBarPosition() end
local function saveStealBarPosition() end
-- ========================================================================

-- ================================================================
-- MAIN FRAME  (Envy Hub style — 490x460)
-- ================================================================
local main = Instance.new("Frame", gui)
main.Name = "Main"
main.Size = UDim2.new(0, 420, 0, 400)
main.Position = UDim2.new(0, 20, 0, 20)
main.BackgroundColor3 = Color3.new(0, 0, 0)
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", main).Color = Color3.fromRGB(28, 28, 28)


local function saveMainPosition()
        -- posición no guardada
end

local function saveMiniPosition()
        -- posición no guardada
end

local function loadMainPosition()
        -- posición no cargada
end

local function loadMiniPosition()
        -- posición no cargada
end

-- ================================================================
-- TOP BAR  (44px, draggable)
-- ================================================================
local TopBar = Instance.new("Frame", main)
TopBar.Size = UDim2.new(1, 0, 0, 44)
TopBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 10
-- bottom border strip
local tbBorder = Instance.new("Frame", TopBar)
tbBorder.Size = UDim2.new(1, 0, 0, 1)
tbBorder.Position = UDim2.new(0, 0, 1, -1)
tbBorder.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
tbBorder.BorderSizePixel = 0
tbBorder.ZIndex = 11

local titleLbl = Instance.new("TextLabel", TopBar)
titleLbl.Size = UDim2.new(0, 200, 1, 0)
titleLbl.Position = UDim2.new(0, 14, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "LNXXXS HUB"
titleLbl.TextColor3 = Color3.new(1, 1, 1)
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 13
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 12

-- Minimize button
local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -38, 0.5, -14)
MinBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MinBtn.BorderSizePixel = 0
MinBtn.Text = "–"
MinBtn.TextColor3 = Color3.new(1, 1, 1)
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 16
MinBtn.AutoButtonColor = false
MinBtn.ZIndex = 13
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 7)
Instance.new("UIStroke", MinBtn).Color = Color3.fromRGB(40, 40, 40)
MinBtn.MouseEnter:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(35,35,35)}):Play() end)
MinBtn.MouseLeave:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(18,18,18)}):Play() end)

-- Drag main via TopBar
do
        local _drag, _input, _start, _startPos = false, nil, nil, nil
        TopBar.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                        _drag = true; _start = inp.Position; _startPos = main.Position
                        inp.Changed:Connect(function()
                                if inp.UserInputState == Enum.UserInputState.End then _drag = false end
                        end)
                end
        end)
        TopBar.InputChanged:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then _input = inp end
        end)
        UIS.InputChanged:Connect(function(inp)
                if inp == _input and _drag then
                        local d = inp.Position - _start
                        main.Position = UDim2.new(_startPos.X.Scale, _startPos.X.Offset + d.X, _startPos.Y.Scale, _startPos.Y.Offset + d.Y)
                        local t = tick()
                        if t - (main:GetAttribute("_lastSave") or 0) > 0.5 then
                                main:SetAttribute("_lastSave", t)
                                saveMainPosition()
                        end
                end
        end)
end

-- ================================================================
-- SIDEBAR  (160px wide)
-- ================================================================
local Sidebar = Instance.new("Frame", main)
Sidebar.Size = UDim2.new(0, 160, 1, -44)
Sidebar.Position = UDim2.new(0, 0, 0, 44)
Sidebar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Sidebar.BorderSizePixel = 0
Sidebar.ClipsDescendants = true
Sidebar.ZIndex = 3

-- Sidebar logo: "L" estilizada con texto (sin necesidad de subir imagen)
local SideImg = Instance.new("Frame", Sidebar)
SideImg.Size = UDim2.new(0.80, 0, 0.50, 0)
SideImg.Position = UDim2.new(0.10, 0, 0.02, 0)
SideImg.BackgroundTransparency = 1
SideImg.ZIndex = 4

local SideLLbl = Instance.new("TextLabel", SideImg)
SideLLbl.Size = UDim2.new(1, 0, 0.60, 0)
SideLLbl.Position = UDim2.new(0, 0, 0, 0)
SideLLbl.BackgroundTransparency = 1
SideLLbl.Text = "L"
SideLLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
SideLLbl.Font = Enum.Font.GothamBlack
SideLLbl.TextScaled = true
SideLLbl.TextXAlignment = Enum.TextXAlignment.Center
SideLLbl.TextYAlignment = Enum.TextYAlignment.Center
SideLLbl.TextStrokeTransparency = 0.6
SideLLbl.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
SideLLbl.ZIndex = 5

-- nxxxs hub label debajo de la L
local SideSubLbl = Instance.new("TextLabel", SideImg)
SideSubLbl.Size = UDim2.new(1, 0, 0, 16)
SideSubLbl.Position = UDim2.new(0, 0, 0.62, 0)
SideSubLbl.BackgroundTransparency = 1
SideSubLbl.Text = "nxxxs hub"
SideSubLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
SideSubLbl.Font = Enum.Font.GothamBold
SideSubLbl.TextSize = 11
SideSubLbl.TextXAlignment = Enum.TextXAlignment.Center
SideSubLbl.ZIndex = 5

-- Raya blanca
local SideWhiteLine = Instance.new("Frame", SideImg)
SideWhiteLine.Size = UDim2.new(0.70, 0, 0, 1)
SideWhiteLine.Position = UDim2.new(0.15, 0, 0.80, 0)
SideWhiteLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SideWhiteLine.BackgroundTransparency = 0.3
SideWhiteLine.BorderSizePixel = 0
SideWhiteLine.ZIndex = 5

-- Mobile edition label
local SideMobileLbl = Instance.new("TextLabel", SideImg)
SideMobileLbl.Size = UDim2.new(1, 0, 0, 14)
SideMobileLbl.Position = UDim2.new(0, 0, 0.88, 0)
SideMobileLbl.BackgroundTransparency = 1
SideMobileLbl.Text = "mobile edition"
SideMobileLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
SideMobileLbl.Font = Enum.Font.Gotham
SideMobileLbl.TextSize = 9
SideMobileLbl.TextXAlignment = Enum.TextXAlignment.Center
SideMobileLbl.ZIndex = 5

-- Gradient fade: transparent-at-top → opaque-at-bottom (covers lower part of image)
local gradFrame = Instance.new("Frame", Sidebar)
gradFrame.Size = UDim2.new(1, 0, 0.28, 0)
gradFrame.Position = UDim2.new(0, 0, 0.3, 0)
gradFrame.BackgroundTransparency = 1
gradFrame.ZIndex = 5
local ug = Instance.new("UIGradient", gradFrame)
ug.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
})
ug.Rotation = 90

-- Display name
local NameLbl = Instance.new("TextLabel", Sidebar)
NameLbl.Size = UDim2.new(1, -10, 0, 22)
NameLbl.Position = UDim2.new(0, 8, 1, -52)
NameLbl.BackgroundTransparency = 1
NameLbl.Text = LP.DisplayName
NameLbl.TextColor3 = Color3.new(1, 1, 1)
NameLbl.Font = Enum.Font.GothamBold
NameLbl.TextSize = 12
NameLbl.TextXAlignment = Enum.TextXAlignment.Left
NameLbl.ZIndex = 7

-- Separator line
local SbLine = Instance.new("Frame", Sidebar)
SbLine.Size = UDim2.new(0.72, 0, 0, 1)
SbLine.Position = UDim2.new(0, 8, 1, -30)
SbLine.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SbLine.BorderSizePixel = 0
SbLine.ZIndex = 7

-- Hub sub-label
local HubLbl = Instance.new("TextLabel", Sidebar)
HubLbl.Size = UDim2.new(1, -10, 0, 16)
HubLbl.Position = UDim2.new(0, 8, 1, -26)
HubLbl.BackgroundTransparency = 1
HubLbl.Text = "LNXXXS HUB"
HubLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
HubLbl.Font = Enum.Font.Gotham
HubLbl.TextSize = 9
HubLbl.TextXAlignment = Enum.TextXAlignment.Left
HubLbl.ZIndex = 7

-- Sidebar divider
local SBDiv = Instance.new("Frame", main)
SBDiv.Size = UDim2.new(0, 1, 1, -44)
SBDiv.Position = UDim2.new(0, 160, 0, 44)
SBDiv.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SBDiv.BorderSizePixel = 0
SBDiv.ZIndex = 5

-- ================================================================
-- TAB STRIP  (90px wide, vertical pills)
-- ================================================================
local TabStrip = Instance.new("Frame", main)
TabStrip.Size = UDim2.new(0, 90, 1, -44)
TabStrip.Position = UDim2.new(0, 161, 0, 44)
TabStrip.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TabStrip.BorderSizePixel = 0
TabStrip.ClipsDescendants = true
TabStrip.ZIndex = 3

local TSInner = Instance.new("Frame", TabStrip)
TSInner.Size = UDim2.new(1, 0, 1, 0)
TSInner.BackgroundTransparency = 1
TSInner.ZIndex = 4
do
        local l = Instance.new("UIListLayout", TSInner)
        l.SortOrder = Enum.SortOrder.LayoutOrder
        l.Padding = UDim.new(0, 3)
        local p = Instance.new("UIPadding", TSInner)
        p.PaddingTop = UDim.new(0, 10)
        p.PaddingLeft = UDim.new(0, 5)
        p.PaddingRight = UDim.new(0, 5)
end

-- TabStrip right border
local TSDiv = Instance.new("Frame", TabStrip)
TSDiv.Size = UDim2.new(0, 1, 1, 0)
TSDiv.Position = UDim2.new(1, -1, 0, 0)
TSDiv.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TSDiv.BorderSizePixel = 0
TSDiv.ZIndex = 5

-- ================================================================
-- CONTENT AREA  (fills remaining width)
-- ================================================================
local ContentArea = Instance.new("Frame", main)
ContentArea.Size = UDim2.new(1, -252, 1, -44)
ContentArea.Position = UDim2.new(0, 252, 0, 44)
ContentArea.BackgroundColor3 = Color3.new(0, 0, 0)
ContentArea.BorderSizePixel = 0
ContentArea.ZIndex = 2

-- ================================================================
-- BUILD TAB BUTTONS + SCROLLFRAMES
-- ================================================================
local TAB_NAMES = {"Speed","Mecánicas","Movimiento","Ajustes"}
local tabBtns = {}
local tabSFs  = {}
local _activeTab = nil

local function setTab(name)
        _activeTab = name
        for n, b in pairs(tabBtns) do
                b.BackgroundColor3 = (n == name) and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
                b.TextColor3 = (n == name) and Color3.new(1, 1, 1) or Color3.fromRGB(255, 255, 255)
        end
        for n, s in pairs(tabSFs) do
                s.Visible = (n == name)
        end
end

for i, name in ipairs(TAB_NAMES) do
        local btn = Instance.new("TextButton", TSInner)
        btn.Size = UDim2.new(1, 0, 0, 36)
        btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        btn.BorderSizePixel = 0
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 8
        btn.TextWrapped = true
        btn.AutoButtonColor = false
        btn.ZIndex = 8
        btn.LayoutOrder = i
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

        tabBtns[name] = btn

        local sf = Instance.new("ScrollingFrame", ContentArea)
        sf.Size = UDim2.new(1, 0, 1, 0)
        sf.BackgroundColor3 = Color3.new(0, 0, 0)
        sf.BackgroundTransparency = 0
        sf.BorderSizePixel = 0
        sf.ScrollBarThickness = 2
        sf.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60)
        sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
        sf.CanvasSize = UDim2.new(0, 0, 0, 0)
        sf.Visible = false
        sf.ZIndex = 3
        do
                local l = Instance.new("UIListLayout", sf)
                l.SortOrder = Enum.SortOrder.LayoutOrder
                l.Padding = UDim.new(0, 4)
                local p = Instance.new("UIPadding", sf)
                p.PaddingLeft  = UDim.new(0, 8)
                p.PaddingRight = UDim.new(0, 8)
                p.PaddingTop   = UDim.new(0, 8)
                p.PaddingBottom = UDim.new(0, 10)
        end
        tabSFs[name] = sf

        btn.MouseButton1Click:Connect(function() setTab(name) end)
        btn.MouseEnter:Connect(function()
                if _activeTab ~= name then btn.BackgroundColor3 = Color3.fromRGB(18, 18, 18) end
        end)
        btn.MouseLeave:Connect(function()
                if _activeTab ~= name then btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0) end
        end)
end

-- ================================================================
-- MINI BUTTON  (shown when main is hidden)
-- ================================================================
miniBtn = Instance.new("TextButton", gui)
miniBtn.Name   = "lnxxxsMiniButton"
miniBtn.Size   = UDim2.new(0, 150, 0, 30)
miniBtn.Position = UDim2.new(0, 8, 0, 66)
miniBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
miniBtn.BorderSizePixel  = 0
miniBtn.Text   = "LNXXXS HUB"
miniBtn.TextColor3 = Color3.new(1, 1, 1)
miniBtn.Font   = Enum.Font.GothamBlack
miniBtn.TextSize = 11
miniBtn.AutoButtonColor = false
miniBtn.Visible = false
miniBtn.ZIndex  = 50
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", miniBtn).Color = Color3.fromRGB(40, 40, 40)

do  -- mini button drag
        local _md, _mi, _ms, _mp = false, nil, nil, nil
        miniBtn.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                        _md = true; _ms = inp.Position; _mp = miniBtn.Position
                        inp.Changed:Connect(function()
                                if inp.UserInputState == Enum.UserInputState.End then _md = false end
                        end)
                end
        end)
        miniBtn.InputChanged:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then _mi = inp end
        end)
        UIS.InputChanged:Connect(function(inp)
                if inp == _mi and _md then
                        local d = inp.Position - _ms
                        miniBtn.Position = UDim2.new(_mp.X.Scale, _mp.X.Offset + d.X, _mp.Y.Scale, _mp.Y.Offset + d.Y)
                        local t = tick()
                        if t - (miniBtn:GetAttribute("_lastSave") or 0) > 0.5 then
                                miniBtn:SetAttribute("_lastSave", t)
                                saveMiniPosition()
                        end
                end
        end)
end
miniBtn.MouseEnter:Connect(function() TweenService:Create(miniBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(20,20,20)}):Play() end)
miniBtn.MouseLeave:Connect(function() TweenService:Create(miniBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(8,8,8)}):Play() end)

MinBtn.MouseButton1Click:Connect(function()
        main.Visible = false
        miniBtn.Visible = true
end)
miniBtn.MouseButton1Click:Connect(function()
        main.Visible = true
        miniBtn.Visible = false
end)

local closeBtn = MinBtn
closeBtnRef    = closeBtn
miniButtonRef  = miniBtn

-- ================================================================
-- HELPER FUNCTIONS  (write into `scroll`, reassigned per tab)
-- ================================================================
local lo = 0
local function LO() lo = lo + 1; return lo end
local scroll -- pointer to the active tab ScrollingFrame

local function makeGap(px)
        local f = Instance.new("Frame", scroll)
        f.Size = UDim2.new(1, 0, 0, px or 4)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.LayoutOrder = LO()
end

local function makeSectionLabel(text)
        local row = Instance.new("Frame", scroll)
        row.Size = UDim2.new(1, 0, 0, 20)
        row.BackgroundTransparency = 1
        row.BorderSizePixel = 0
        row.LayoutOrder = LO()
        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text:upper()
        lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 9
        lbl.TextXAlignment = Enum.TextXAlignment.Left
end

local function makeInputRow(label, default, onChange)
        local row = Instance.new("Frame", scroll)
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        row.BorderSizePixel = 0
        row.LayoutOrder = LO()
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(1, -80, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = label
        lbl.TextColor3 = Color3.new(1, 1, 1)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 4
        local box = Instance.new("TextBox", row)
        box.Size = UDim2.new(0, 62, 0, 24)
        box.Position = UDim2.new(1, -72, 0.5, -12)
        box.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
        box.BorderSizePixel = 0
        box.Text = tostring(default)
        box.TextColor3 = Color3.new(1, 1, 1)
        box.Font = Enum.Font.GothamBold
        box.TextSize = 12
        box.ClearTextOnFocus = false
        box.ZIndex = 5
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 5)
        local bs = Instance.new("UIStroke", box); bs.Color = Color3.fromRGB(40, 40, 40)
        box.InputBegan:Connect(function(inp) inp:StopPropagation() end)
        box.Focused:Connect(function()
                TweenService:Create(bs, TweenInfo.new(0.15), {Color = Color3.fromRGB(120, 120, 120)}):Play()
        end)
        box.FocusLost:Connect(function()
                TweenService:Create(bs, TweenInfo.new(0.15), {Color = Color3.fromRGB(40, 40, 40)}):Play()
                local n = tonumber(box.Text)
                if n ~= nil then
                        local final = math.floor(math.clamp(n, 0, 500))
                        box.Text = tostring(final)
                        if onChange then onChange(tostring(final)) end
                        autoSaveConfig()
                else
                        box.Text = tostring(default)
                end
        end)
        row.MouseEnter:Connect(function() TweenService:Create(row, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(20,20,20)}):Play() end)
        row.MouseLeave:Connect(function() TweenService:Create(row, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(14,14,14)}):Play() end)
        return box
end

local function makeStatusRow(label, valTxt)
        local row = Instance.new("Frame", scroll)
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        row.BorderSizePixel = 0
        row.LayoutOrder = LO()
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(0.5, 0, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = label
        lbl.TextColor3 = Color3.new(1, 1, 1)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 4
        local val = Instance.new("TextLabel", row)
        val.Size = UDim2.new(0.45, -10, 1, 0)
        val.Position = UDim2.new(0.52, 0, 0, 0)
        val.BackgroundTransparency = 1
        val.Text = valTxt
        val.TextColor3 = Color3.fromRGB(150, 150, 150)
        val.Font = Enum.Font.GothamBold
        val.TextSize = 11
        val.TextXAlignment = Enum.TextXAlignment.Right
        val.ZIndex = 4
        return val
end

local function makeActionBtn(label, onClick)
        local btn = Instance.new("TextButton", scroll)
        btn.Size = UDim2.new(1, 0, 0, 30)
        btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        btn.BorderSizePixel = 0
        btn.LayoutOrder = LO()
        btn.Text = label
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
        Instance.new("UIStroke", btn).Color = Color3.fromRGB(40, 40, 40)
        btn.MouseButton1Click:Connect(function()
                TweenService:Create(btn, TweenInfo.new(0.08), {BackgroundColor3 = Color3.fromRGB(40,40,40)}):Play()
                task.delay(0.16, function() TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(14,14,14)}):Play() end)
                if onClick then pcall(onClick) end
        end)
        btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(20,20,20)}):Play() end)
        btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(14,14,14)}):Play() end)
        return btn
end

local function makeToggleRow(label, _legacyKey, defaultOn, onToggle, _legacyKeyCb, keybindStateKey)
        local row = Instance.new("Frame", scroll)
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        row.BorderSizePixel = 0
        row.LayoutOrder = LO()
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

        -- Keybind button (new system)
        local newKeyBtn = nil
        if keybindStateKey then
                local curKey = State[keybindStateKey]
                local dispName = (curKey and curKey ~= Enum.KeyCode.Unknown) and curKey.Name or "-"
                newKeyBtn = Instance.new("TextButton", row)
                newKeyBtn.Size = UDim2.new(0, 44, 0, 20)
                newKeyBtn.Position = UDim2.new(1, -96, 0.5, -10)
                newKeyBtn.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
                newKeyBtn.BorderSizePixel = 0
                newKeyBtn.Text = dispName
                newKeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                newKeyBtn.Font = Enum.Font.GothamBold
                newKeyBtn.TextSize = 8
                newKeyBtn.AutoButtonColor = false
                newKeyBtn.ZIndex = 7
                Instance.new("UICorner", newKeyBtn).CornerRadius = UDim.new(0, 4)
                local nks = Instance.new("UIStroke", newKeyBtn); nks.Color = Color3.fromRGB(40,40,40)
                local nkL, nkConn = false, nil
                local function nkStop(key)
                        nkL = false
                        if nkConn then nkConn:Disconnect(); nkConn = nil end
                        TweenService:Create(nks, TweenInfo.new(0.12), {Color = Color3.fromRGB(40,40,40)}):Play()
                        newKeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                        if key then
                                State[keybindStateKey] = key
                                newKeyBtn.Text = key.Name
                                autoSaveConfig()
                        end
                end
                newKeyBtn.MouseButton1Click:Connect(function()
                        if nkL then nkStop(nil); return end
                        nkL = true; newKeyBtn.Text = "..."; newKeyBtn.TextColor3 = Color3.new(1,1,1)
                        TweenService:Create(nks, TweenInfo.new(0.12), {Color = Color3.fromRGB(140,140,140)}):Play()
                        nkConn = UIS.InputBegan:Connect(function(inp, _gp)
                                if not nkL then return end
                                if inp.UserInputType == Enum.UserInputType.Keyboard then
                                        if inp.KeyCode == Enum.KeyCode.Escape then nkStop(nil); return end
                                        nkStop(inp.KeyCode)
                                elseif inp.UserInputType == Enum.UserInputType.Gamepad1 then
                                        nkStop(inp.KeyCode)
                                end
                        end)
                end)
        end

        -- Label
        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(1, -(keybindStateKey and 108 or 62), 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = label
        lbl.TextColor3 = Color3.new(1, 1, 1)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 4

        -- Toggle pill
        local bg = Instance.new("Frame", row)
        bg.Size = UDim2.new(0, 36, 0, 19)
        bg.Position = UDim2.new(1, -46, 0.5, -9)
        bg.BackgroundColor3 = defaultOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(16, 16, 16)
        bg.BorderSizePixel = 0
        bg.ZIndex = 8
        Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
        Instance.new("UIStroke", bg).Color = Color3.fromRGB(40, 40, 40)

        local dot = Instance.new("Frame", bg)
        dot.Size = UDim2.new(0, 13, 0, 13)
        dot.Position = defaultOn and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,2,0.5,-6)
        dot.BackgroundColor3 = defaultOn and Color3.new(0,0,0) or Color3.fromRGB(45,45,45)
        dot.BorderSizePixel = 0
        dot.ZIndex = 9
        Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 4)

        local isOn = defaultOn or false
        local function setV(on)
                isOn = on
                TweenService:Create(bg, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
                        BackgroundColor3 = on and Color3.fromRGB(255,255,255) or Color3.fromRGB(16,16,16)
                }):Play()
                TweenService:Create(dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
                        Position = on and UDim2.new(1,-15,0.5,-6) or UDim2.new(0,2,0.5,-6),
                        BackgroundColor3 = on and Color3.new(0,0,0) or Color3.fromRGB(45,45,45)
                }):Play()
        end

        -- Click area over the row
        local clk = Instance.new("TextButton", row)
        clk.Size = UDim2.new(1, -46, 1, 0)
        clk.BackgroundTransparency = 1
        clk.Text = ""; clk.ZIndex = 5
        clk.MouseButton1Click:Connect(function()
                isOn = not isOn; setV(isOn)
                if onToggle then pcall(onToggle, isOn) end
                autoSaveConfig()
        end)
        -- Also click area on the pill itself
        local pClk = Instance.new("TextButton", bg)
        pClk.Size = UDim2.new(1,0,1,0); pClk.BackgroundTransparency = 1
        pClk.Text = ""; pClk.ZIndex = 11
        pClk.MouseButton1Click:Connect(function()
                isOn = not isOn; setV(isOn)
                if onToggle then pcall(onToggle, isOn) end
                autoSaveConfig()
        end)

        if newKeyBtn then newKeyBtn.ZIndex = 10 end
        row.MouseEnter:Connect(function() TweenService:Create(row, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(20,20,20)}):Play() end)
        row.MouseLeave:Connect(function() TweenService:Create(row, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(14,14,14)}):Play() end)
        return setV, newKeyBtn
end

-- ================================================================
-- *** TAB: SPEED ***
-- ================================================================
scroll = tabSFs["Speed"]
lo = 0
makeSectionLabel("Speed Config")
normalBox    = makeInputRow("Normal Speed",  State.normalSpeed,      function(v) local n=tonumber(v); if n and n>0 then State.normalSpeed=n end end)
carryBox     = makeInputRow("Carry Speed",   State.carrySpeed,       function(v) local n=tonumber(v); if n and n>0 then State.carrySpeed=n  end end)
laggerBox    = makeInputRow("Lagger Normal", State.laggerSpeed,      function(v) local n=tonumber(v); if n and n>0 then State.laggerSpeed=n end end)
carryLaggerBox = makeInputRow("Lagger Steal",State.laggerCarrySpeed, function(v) local n=tonumber(v); if n and n>0 then State.laggerCarrySpeed=n end end)
modeValLbl   = makeStatusRow("Mode", "Normal")
makeGap(6)

makeSectionLabel("Quick Toggle")
setSpeedToggleUI = makeToggleRow("Carry Speed", nil, false, function(on)
        if on then deactivateAllSpeedModes(); State.speedType="carry"
        else State.speedType="normal" end
        refreshUIToggles(); autoSaveConfig()
        if MobileButtons.Buttons.carrySpeed then MobileButtons.Buttons.carrySpeed(on) end
end)
setLaggerToggleUI = makeToggleRow("Lagger", nil, false, function(on)
        if on then toggleLagger() else toggleLagger() end
end)

-- ================================================================
-- *** TAB: MECÁNICAS ***
-- ================================================================
scroll = tabSFs["Mecánicas"]
lo = 0
makeSectionLabel("Combat")
setAutoBat = makeToggleRow("Auto Bat", nil, false,
        function(on)
                State.autoBatToggled = on
                if on then startBatAimbot() else stopBatAimbot() end
                if MobileButtons.Buttons.autoBat then MobileButtons.Buttons.autoBat(on) end
        end,
        nil, "keyAutoBat")
makeGap(4)

makeSectionLabel("Steal / Grab")
local radiusBox = makeInputRow("Grab Radius", AutoSteal.Radius, function(v)
        local n = tonumber(v)
        if n and n >= 5 and n <= 300 then
                AutoSteal.Radius = math.floor(n)
                if progressRadLbl then progressRadLbl.Text = "Steal Radius: "..AutoSteal.Radius end
        end
end)
setInstaGrab = makeToggleRow("Auto Grab", nil, false, function(on)
        _autoGrabManualOn = on
        AutoSteal.Enabled = on
        if on then startAutoSteal() else stopAutoSteal() end
end)
makeStatusRow("Steal Radius:", tostring(AutoSteal.Radius))
makeGap(4)

makeSectionLabel("Mechanics")
setInfJump = makeToggleRow("Infinite Jump", nil, false, function(on) State.infJumpEnabled=on end)

-- Jump mode buttons (Manual / Hold)
do
        local jContainer = Instance.new("Frame", scroll)
        jContainer.Size = UDim2.new(1, 0, 0, 32)
        jContainer.BackgroundTransparency = 1
        jContainer.BorderSizePixel = 0
        jContainer.LayoutOrder = LO()

        local manualBtn = Instance.new("TextButton", jContainer)
        manualBtn.Size = UDim2.new(0.5, -3, 1, 0)
        manualBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        manualBtn.BorderSizePixel = 0
        manualBtn.Text = "Manual"
        manualBtn.TextColor3 = Color3.new(1,1,1)
        manualBtn.Font = Enum.Font.GothamBold
        manualBtn.TextSize = 11
        manualBtn.AutoButtonColor = false
        manualBtn.ZIndex = 5
        Instance.new("UICorner", manualBtn).CornerRadius = UDim.new(0, 7)

        local holdBtn = Instance.new("TextButton", jContainer)
        holdBtn.Size = UDim2.new(0.5, -3, 1, 0)
        holdBtn.Position = UDim2.new(0.5, 3, 0, 0)
        holdBtn.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
        holdBtn.BorderSizePixel = 0
        holdBtn.Text = "Hold"
        holdBtn.TextColor3 = Color3.fromRGB(100,100,100)
        holdBtn.Font = Enum.Font.GothamBold
        holdBtn.TextSize = 11
        holdBtn.AutoButtonColor = false
        holdBtn.ZIndex = 5
        Instance.new("UICorner", holdBtn).CornerRadius = UDim.new(0, 7)

        local function updateJumpModeUI()
                if State.infJumpMode == "manual" then
                        manualBtn.BackgroundColor3 = Color3.fromRGB(30,30,30); manualBtn.TextColor3 = Color3.new(1,1,1)
                        holdBtn.BackgroundColor3   = Color3.fromRGB(8,8,8);    holdBtn.TextColor3   = Color3.fromRGB(100,100,100)
                else
                        manualBtn.BackgroundColor3 = Color3.fromRGB(8,8,8);    manualBtn.TextColor3 = Color3.fromRGB(100,100,100)
                        holdBtn.BackgroundColor3   = Color3.fromRGB(30,30,30); holdBtn.TextColor3   = Color3.new(1,1,1)
                end
        end
        manualBtn.MouseButton1Click:Connect(function() State.infJumpMode = "manual"; updateJumpModeUI(); autoSaveConfig() end)
        holdBtn.MouseButton1Click:Connect(function()   State.infJumpMode = "hold";   updateJumpModeUI(); autoSaveConfig() end)
end

setAutoTpDown = makeToggleRow("Auto Tp Down", nil, false, function(on)
        State.autoTpDownEnabled = on; autoSaveConfig()
end)
makeInputRow("Y Trigger", State.autoTpDownY, function(v)
        local n = tonumber(v); if n then State.autoTpDownY = n; autoSaveConfig() end
end)
setAntiRag = makeToggleRow("Anti Ragdoll", nil, false, function(on)
        State.antiRagdollEnabled=on; if on then startAntiRagdoll() else stopAntiRagdoll() end
end)

setFps = makeToggleRow("FPS Boost", nil, false, function(on)
        State.fpsBoostEnabled=on; if on then pcall(applyFPSBoost) end
end)
setMedusaCounter = makeToggleRow("Medusa Counter", nil, false, function(on)
        State.medusaCounterEnabled=on
        if on then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
end)
setUnwalkToggle = makeToggleRow("Unwalk", nil, false, function(on)
        if on then startUnwalk() else stopUnwalk() end
end)

-- ================================================================
-- *** TAB: MOVIMIENTO ***
-- ================================================================
scroll = tabSFs["Movimiento"]
lo = 0
makeSectionLabel("Teleport / Actions")
setMenuDropBR = makeToggleRow("Drop Brainrot", nil, false, function(on)
        if on then
                runDropBrainrot()
                task.delay(0.5, function()
                        if setMenuDropBR then setMenuDropBR(false) end
                        if MobileButtons.Buttons and MobileButtons.Buttons.dropBR then MobileButtons.Buttons.dropBR(false) end
                end)
        end
end, nil, "keyDropBR")

setMenuTpDown = makeToggleRow("Tp Down", nil, false, function(on)
        if on then
                tpToGround()
                task.delay(0.5, function()
                        if setMenuTpDown then setMenuTpDown(false) end
                        if MobileButtons.Buttons and MobileButtons.Buttons.tpDown then MobileButtons.Buttons.tpDown(false) end
                end)
        end
end, nil, "keyTpDown")
makeGap(4)

makeSectionLabel("Auto Movement")
setAutoLeft = makeToggleRow("Auto Left", nil, false,
        function(on)
                State.autoLeftEnabled = on
                if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(on) end
                if on then startAutoLeft() else stopAutoLeft() end
        end, nil, "keyAutoLeft")

setAutoRight = makeToggleRow("Auto Right", nil, false,
        function(on)
                State.autoRightEnabled = on
                if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(on) end
                if on then startAutoRight() else stopAutoRight() end
        end, nil, "keyAutoRight")
-- ================================================================
-- *** TAB: AJUSTES ***
-- ================================================================
scroll = tabSFs["Ajustes"]
lo = 0
makeSectionLabel("Mobile Buttons")
local setLockToggle = makeToggleRow("Lock Cubes", nil, true, function(on)
        MobileButtons.Locked = on
        if MobileButtons.SetGroupDrag then MobileButtons.SetGroupDrag(on) end
        autoSaveConfig()
end)
local updateLockBtnUI = function(locked)
        if setLockToggle then setLockToggle(locked) end
end

makeGap(6)
local autoSaveLbl = Instance.new("TextLabel", scroll)
autoSaveLbl.Size = UDim2.new(1, 0, 0, 18)
autoSaveLbl.BackgroundTransparency = 1
autoSaveLbl.Text = "Config Auto Save: ON"
autoSaveLbl.TextColor3 = Color3.fromRGB(100, 200, 100)
autoSaveLbl.Font = Enum.Font.GothamBold
autoSaveLbl.TextSize = 10
autoSaveLbl.TextXAlignment = Enum.TextXAlignment.Center
autoSaveLbl.LayoutOrder = LO()

makeGap(2)
local footerLbl = Instance.new("TextLabel", scroll)
footerLbl.Size = UDim2.new(1, 0, 0, 18)
footerLbl.BackgroundTransparency = 1
footerLbl.LayoutOrder = LO()
footerLbl.Text = "LNXXXS HUB"
footerLbl.TextColor3 = Color3.fromRGB(50, 50, 50)
footerLbl.Font = Enum.Font.Gotham
footerLbl.TextSize = 10
footerLbl.TextXAlignment = Enum.TextXAlignment.Center

-- Activate default tab
setTab("Speed")

-- ================================================================
-- GUI VISIBILITY
-- ================================================================
local function resetProgressBar() end
local function toggleGuiVis()
        State.guiVisible = not State.guiVisible
        main.Visible = State.guiVisible
        if not State.guiVisible then
                miniBtn.Visible = true
        else
                miniBtn.Visible = false
        end
end

-- ========================================================
-- Position-save listeners (new Envy-style buttons)
-- ========================================================

-- ========== KEYBIND LISTENER (global) ==========
UIS.InputBegan:Connect(function(inp, gp)
        if gp then return end
        local kc = inp.KeyCode
        -- Auto Left
        if State.keyAutoLeft ~= Enum.KeyCode.Unknown and kc == State.keyAutoLeft then
                State.autoLeftEnabled = not State.autoLeftEnabled
                if setAutoLeft then setAutoLeft(State.autoLeftEnabled) end
                if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(State.autoLeftEnabled) end
                if State.autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
                autoSaveConfig()
        end
        -- Auto Right
        if State.keyAutoRight ~= Enum.KeyCode.Unknown and kc == State.keyAutoRight then
                State.autoRightEnabled = not State.autoRightEnabled
                if setAutoRight then setAutoRight(State.autoRightEnabled) end
                if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(State.autoRightEnabled) end
                if State.autoRightEnabled then startAutoRight() else stopAutoRight() end
                autoSaveConfig()
        end
        -- Drop BR
        if State.keyDropBR ~= Enum.KeyCode.Unknown and kc == State.keyDropBR then
                runDropBrainrot()
                if setMenuDropBR then setMenuDropBR(true) end
                if MobileButtons.Buttons.dropBR then MobileButtons.Buttons.dropBR(true) end
                task.delay(0.5, function()
                        if setMenuDropBR then setMenuDropBR(false) end
                        if MobileButtons.Buttons.dropBR then MobileButtons.Buttons.dropBR(false) end
                end)
        end
        -- Tp Down
        if State.keyTpDown ~= Enum.KeyCode.Unknown and kc == State.keyTpDown then
                tpToGround()
                if setMenuTpDown then setMenuTpDown(true) end
                if MobileButtons.Buttons.tpDown then MobileButtons.Buttons.tpDown(true) end
                task.delay(0.5, function()
                        if setMenuTpDown then setMenuTpDown(false) end
                        if MobileButtons.Buttons.tpDown then MobileButtons.Buttons.tpDown(false) end
                end)
        end
        -- Auto Bat
        if State.keyAutoBat ~= Enum.KeyCode.Unknown and kc == State.keyAutoBat then
                State.autoBatToggled = not State.autoBatToggled
                if setAutoBat then setAutoBat(State.autoBatToggled) end
                if MobileButtons.Buttons.autoBat then MobileButtons.Buttons.autoBat(State.autoBatToggled) end
                autoSaveConfig()
        end
end)

-- Controller (Gamepad) keybind listener
UIS.InputBegan:Connect(function(inp, gp)
        if inp.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
        local kc = inp.KeyCode
        if State.keyAutoLeft ~= Enum.KeyCode.Unknown and kc == State.keyAutoLeft then
                State.autoLeftEnabled = not State.autoLeftEnabled
                if setAutoLeft then setAutoLeft(State.autoLeftEnabled) end
                if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(State.autoLeftEnabled) end
                if State.autoLeftEnabled then startAutoLeft() else stopAutoLeft() end
        end
        if State.keyAutoRight ~= Enum.KeyCode.Unknown and kc == State.keyAutoRight then
                State.autoRightEnabled = not State.autoRightEnabled
                if setAutoRight then setAutoRight(State.autoRightEnabled) end
                if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(State.autoRightEnabled) end
                if State.autoRightEnabled then startAutoRight() else stopAutoRight() end
        end
        if State.keyDropBR ~= Enum.KeyCode.Unknown and kc == State.keyDropBR then
                runDropBrainrot()
        end
        if State.keyTpDown ~= Enum.KeyCode.Unknown and kc == State.keyTpDown then
                tpToGround()
        end
        if State.keyAutoBat ~= Enum.KeyCode.Unknown and kc == State.keyAutoBat then
                State.autoBatToggled = not State.autoBatToggled
                if setAutoBat then setAutoBat(State.autoBatToggled) end
                if MobileButtons.Buttons.autoBat then MobileButtons.Buttons.autoBat(State.autoBatToggled) end
        end
end)

-- ========== MÃ‰DUSA, ETC. ==========
local function findMedusa()
        local char=LP.Character; if not char then return nil end
        for _,tool in ipairs(char:GetChildren()) do
                if tool:IsA("Tool") then local tn=tool.Name:lower()
                        if tn:find("medusa") or tn:find("head") or tn:find("stone") then return tool end end
        end
        local bp2=LP:FindFirstChild("Backpack")
        if bp2 then for _,tool in ipairs(bp2:GetChildren()) do
                if tool:IsA("Tool") then local tn=tool.Name:lower()
                        if tn:find("medusa") or tn:find("head") or tn:find("stone") then return tool end end
        end end
        return nil
end

local function useMedusaCounter()
        if State.medusaDebounce then return end
        if tick()-State.medusaLastUsed<25 then return end
        local char=LP.Character; if not char then return end
        State.medusaDebounce=true
        local med=findMedusa(); if not med then State.medusaDebounce=false; return end
        if med.Parent~=char then local hum2=char:FindFirstChildOfClass("Humanoid"); if hum2 then hum2:EquipTool(med) end end
        pcall(function() med:Activate() end)
        State.medusaLastUsed=tick(); State.medusaDebounce=false
end

local function onAnchorChanged(part)
        return part:GetPropertyChangedSignal("Anchored"):Connect(function()
                if part.Anchored and part.Transparency==1 then useMedusaCounter() end
        end)
end
setupMedusaCounter = function(char)
        stopMedusaCounter(); if not char then return end
        for _,part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
        end
        table.insert(Conns.anchor, char.DescendantAdded:Connect(function(part)
                if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
        end))
end
stopMedusaCounter = function()
        for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end; Conns.anchor={}
end

startAutoLeft = function()
        if Conns.autoLeft then Conns.autoLeft:Disconnect() end
        State.autoLeftPhase = 1
        Conns.autoLeft = RunService.Heartbeat:Connect(function()
                if not State.autoLeftEnabled then return end
                local char = LP.Character
                if not char then return end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                if not root or not hum2 then return end
                local spd = getAutoMoveSpeed()
                if State.autoLeftPhase == 1 then
                        local tgt = Vector3.new(POS.L1.X, root.Position.Y, POS.L1.Z)
                        if (tgt - root.Position).Magnitude < 1 then
                                State.autoLeftPhase = 2
                                return
                        end
                        local d = (POS.L1 - root.Position)
                        local mv = Vector3.new(d.X, 0, d.Z).Unit
                        hum2:Move(mv, false)
                        root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                elseif State.autoLeftPhase == 2 then
                        local tgt = Vector3.new(POS.L2.X, root.Position.Y, POS.L2.Z)
                        if (tgt - root.Position).Magnitude < 1 then
                                hum2:Move(Vector3.zero, false)
                                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                                State.autoLeftEnabled = false
                                if Conns.autoLeft then Conns.autoLeft:Disconnect(); Conns.autoLeft = nil end
                                State.autoLeftPhase = 1
                                if setAutoLeft then setAutoLeft(false) end
                                if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(false) end
                                return
                        end
                        local d = (POS.L2 - root.Position)
                        local mv = Vector3.new(d.X, 0, d.Z).Unit
                        hum2:Move(mv, false)
                        root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
        end)
end

stopAutoLeft = function()
        if Conns.autoLeft then Conns.autoLeft:Disconnect(); Conns.autoLeft = nil end
        State.autoLeftPhase = 1
        local char = LP.Character
        if char then
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                if hum2 then hum2:Move(Vector3.zero, false) end
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        end
        if MobileButtons.Buttons.autoLeft then MobileButtons.Buttons.autoLeft(false) end
end

startAutoRight = function()
        if Conns.autoRight then Conns.autoRight:Disconnect() end
        State.autoRightPhase = 1
        Conns.autoRight = RunService.Heartbeat:Connect(function()
                if not State.autoRightEnabled then return end
                local char = LP.Character
                if not char then return end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                if not root or not hum2 then return end
                local spd = getAutoMoveSpeed()
                if State.autoRightPhase == 1 then
                        local tgt = Vector3.new(POS.R1.X, root.Position.Y, POS.R1.Z)
                        if (tgt - root.Position).Magnitude < 1 then
                                State.autoRightPhase = 2
                                return
                        end
                        local d = (POS.R1 - root.Position)
                        local mv = Vector3.new(d.X, 0, d.Z).Unit
                        hum2:Move(mv, false)
                        root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                elseif State.autoRightPhase == 2 then
                        local tgt = Vector3.new(POS.R2.X, root.Position.Y, POS.R2.Z)
                        if (tgt - root.Position).Magnitude < 1 then
                                hum2:Move(Vector3.zero, false)
                                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                                State.autoRightEnabled = false
                                if Conns.autoRight then Conns.autoRight:Disconnect(); Conns.autoRight = nil end
                                State.autoRightPhase = 1
                                if setAutoRight then setAutoRight(false) end
                                if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(false) end
                                return
                        end
                        local d = (POS.R2 - root.Position)
                        local mv = Vector3.new(d.X, 0, d.Z).Unit
                        hum2:Move(mv, false)
                        root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
                end
        end)
end

stopAutoRight = function()
        if Conns.autoRight then Conns.autoRight:Disconnect(); Conns.autoRight = nil end
        State.autoRightPhase = 1
        local char = LP.Character
        if char then
                local hum2 = char:FindFirstChildOfClass("Humanoid")
                if hum2 then hum2:Move(Vector3.zero, false) end
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
        end
        if MobileButtons.Buttons.autoRight then MobileButtons.Buttons.autoRight(false) end
end

startAntiRagdoll = function()
        if Conns.antiRag then return end
        Conns.antiRag=RunService.Heartbeat:Connect(function()
                local char=LP.Character; if not char then return end
                local hum2=char:FindFirstChildOfClass("Humanoid"); local root=char:FindFirstChild("HumanoidRootPart")
                if hum2 then
                        local st=hum2:GetState()
                        if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
                                hum2:ChangeState(Enum.HumanoidStateType.Running); workspace.CurrentCamera.CameraSubject=hum2
                                pcall(function() local pm=LP.PlayerScripts:FindFirstChild("PlayerModule"); if pm then require(pm:FindFirstChild("ControlModule")):Enable() end end)
                                if root then root.AssemblyLinearVelocity=Vector3.new(0,0,0); root.AssemblyAngularVelocity=Vector3.new(0,0,0) end
                        end
                end
                for _,obj in ipairs(char:GetDescendants()) do if obj:IsA("Motor6D") and not obj.Enabled then obj.Enabled=true end end
        end)
end
stopAntiRagdoll = function()
        if Conns.antiRag then Conns.antiRag:Disconnect(); Conns.antiRag=nil end
end

local AB_THRESHOLD = 28  -- velocidad mínima para considerar un golpe de bat
startAntiBat = function()
        if Conns.antiBat then return end
        Conns.antiBat = RunService.Heartbeat:Connect(function()
                if not (h and hrp) then return end
                pcall(function()
                        local vel = hrp.AssemblyLinearVelocity
                        local speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
                        if speed > AB_THRESHOLD then
                                hrp.AssemblyLinearVelocity = Vector3.new(0, math.min(vel.Y, 10), 0)
                        end
                end)
        end)
end
stopAntiBat = function()
        if Conns.antiBat then Conns.antiBat:Disconnect(); Conns.antiBat=nil end
end

local savedAnimate = nil
local function startUnwalk()
        if State.unwalkEnabled then return end
        State.unwalkEnabled = true
        local c = LP.Character
        if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then for _, t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
        local anim = c:FindFirstChild("Animate")
        if anim then savedAnimate = anim:Clone(); anim:Destroy() end
end
local function stopUnwalk()
        if not State.unwalkEnabled then return end
        State.unwalkEnabled = false
        local c = LP.Character
        if c and savedAnimate then
                savedAnimate.Parent = c; savedAnimate.Disabled = false; savedAnimate = nil
        end
end

applyFPSBoost = function()
        pcall(function() setfpscap(999999999) end)
        local function processObj(v)
                pcall(function()
                        if v:IsA("Model") then v.LevelOfDetail=Enum.ModelLevelOfDetail.Disabled; v.ModelStreamingMode=Enum.ModelStreamingMode.Nonatomic
                        elseif v:IsA("MeshPart") then v.CastShadow=false; v.DoubleSided=false; v.RenderFidelity=Enum.RenderFidelity.Performance
                        elseif v:IsA("BasePart") then v.CastShadow=false; v.Material=Enum.Material.Plastic; v.Reflectance=0
                        elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1
                        elseif v:IsA("SpecialMesh") then v.TextureId=""
                        elseif v:IsA("Fire") or v:IsA("SpotLight") or v:IsA("Smoke") or v:IsA("Sparkles") or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then v.Enabled=false
                        elseif v:IsA("SurfaceAppearance") or v:IsA("MaterialVariant") then v:Destroy()
                        elseif v:IsA("Attachment") then v.Visible=false end
                end)
        end
        for _,v in pairs(workspace:GetDescendants()) do processObj(v) end
        pcall(function()
                local lighting=game:GetService("Lighting")
                for _,v in pairs(lighting:GetDescendants()) do
                        pcall(function()
                                if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("Clouds") or v:IsA("PostEffect") or v:IsA("ColorCorrectionEffect") then v:Destroy() end
                        end)
                end
                pcall(function() sethiddenproperty(game:GetService("Lighting"),"Technology",Enum.Technology.Legacy) end)
                local lighting2=game:GetService("Lighting")
                lighting2.GlobalShadows=false; lighting2.FogEnd=9e9; lighting2.Brightness=0
                local terrain=workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                        pcall(function() sethiddenproperty(terrain,"Decoration",false) end)
                        terrain.WaterReflectance=0; terrain.WaterTransparency=0.7; terrain.WaterWaveSize=0; terrain.WaterWaveSpeed=0
                end
        end)
        workspace.DescendantAdded:Connect(function(v) if State.fpsBoostEnabled then task.spawn(processObj,v) end end)
end


local function loadConfig()
        local hasFile=false; pcall(function() hasFile=isfile("VexulHubConfig.json") end)
        if not hasFile then return end
        local ok,cfg=pcall(function() return HttpService:JSONDecode(readfile("VexulHubConfig.json")) end)
        if not ok or not cfg then return end

        -- Velocidades
        if cfg.normalSpeed and type(cfg.normalSpeed)=="number" then State.normalSpeed=cfg.normalSpeed; normalBox.Text=tostring(cfg.normalSpeed) end
        if cfg.carrySpeed  and type(cfg.carrySpeed)=="number"  then State.carrySpeed=cfg.carrySpeed;   carryBox.Text=tostring(cfg.carrySpeed)   end
        if cfg.laggerSpeed and type(cfg.laggerSpeed)=="number" then State.laggerSpeed=cfg.laggerSpeed; laggerBox.Text=tostring(cfg.laggerSpeed) end
        if cfg.laggerCarrySpeed and type(cfg.laggerCarrySpeed)=="number" then State.laggerCarrySpeed=cfg.laggerCarrySpeed; carryLaggerBox.Text=tostring(cfg.laggerCarrySpeed) end
        if cfg.speedType == "normal" or cfg.speedType == "carry" then State.speedType = cfg.speedType end
        if type(cfg.laggerActive) == "boolean" then State.laggerActive = cfg.laggerActive end
        if type(cfg.laggerCarryActive) == "boolean" then State.laggerCarryActive = cfg.laggerCarryActive end

        -- Auto Grab radius
        if cfg.grabRadius and type(cfg.grabRadius)=="number" then
                AutoSteal.Radius=cfg.grabRadius; radiusBox.Text=tostring(cfg.grabRadius)
                if progressRadLbl then progressRadLbl.Text="Steal Radius: "..cfg.grabRadius end
        end

        -- Auto Grab/Steal — siempre se reactiva si estaba activo, nunca se quita
        if cfg.autoStealEnabled or cfg.autoGrabAlways then
                _autoGrabManualOn = true
                AutoSteal.Enabled = true
                if setInstaGrab then setInstaGrab(true) end
                pcall(startAutoSteal)
        end

        -- Infinite Jump (incluyendo modo)
        if cfg.infJump then
                State.infJumpEnabled = true
                if setInfJump then setInfJump(true) end
        end
        if cfg.infJumpMode == "manual" or cfg.infJumpMode == "hold" then
                State.infJumpMode = cfg.infJumpMode
                if updateJumpModeUI then updateJumpModeUI() end
        end

        -- Auto TP Down (incluyendo Y threshold)
        if type(cfg.autoTpDown) == "boolean" then
                State.autoTpDownEnabled = cfg.autoTpDown
                if setAutoTpDown then setAutoTpDown(cfg.autoTpDown) end
        end
        if cfg.autoTpDownY and type(cfg.autoTpDownY) == "number" then
                State.autoTpDownY = cfg.autoTpDownY
        end

        -- Anti Ragdoll
        if cfg.antiRagdoll then
                State.antiRagdollEnabled = true
                if setAntiRag then setAntiRag(true) end
                task.spawn(function() task.wait(0.3); startAntiRagdoll() end)
        end

        -- Anti Bat
        if cfg.antiBat then
                State.antiBatEnabled = true
                if setAntiBat then setAntiBat(true) end
                task.spawn(function() task.wait(0.3); startAntiBat() end)
        end

        -- FPS Boost
        if cfg.fpsBoost then
                State.fpsBoostEnabled = true
                if setFps then setFps(true) end
                applyFPSBoost()
        end

        -- Medusa Counter
        if cfg.medusaCounter then
                State.medusaCounterEnabled = true
                if setMedusaCounter then setMedusaCounter(true) end
                setupMedusaCounter(LP.Character)
        end

        -- Unwalk
        if cfg.unwalkEnabled then
                if setUnwalkToggle then setUnwalkToggle(true) end
                task.spawn(function()
                        task.wait(0.5); State.unwalkEnabled = false; startUnwalk()
                end)
        end


        -- Bat Counter y Auto Swing
        if type(cfg.batCounterEnabled) == "boolean" then State.batCounterEnabled = cfg.batCounterEnabled; if setBatCounter then setBatCounter(cfg.batCounterEnabled) end end
        if type(cfg.autoSwingEnabled)  == "boolean" then State.autoSwingEnabled  = cfg.autoSwingEnabled;  if setAutoSwing  then setAutoSwing(cfg.autoSwingEnabled)   end end

        -- Auto Bat / Auto Left / Auto Right
        if type(cfg.autoBatToggled)  == "boolean" then State.autoBatToggled  = cfg.autoBatToggled  end
        if type(cfg.autoLeftEnabled) == "boolean" then State.autoLeftEnabled = cfg.autoLeftEnabled end
        if type(cfg.autoRightEnabled)== "boolean" then State.autoRightEnabled= cfg.autoRightEnabled end

        -- Keybinds
        local function loadKey(cfgKey, stateKey)
                if cfg[cfgKey] and type(cfg[cfgKey]) == "string" then
                        local ok2, kc = pcall(function() return Enum.KeyCode[cfg[cfgKey]] end)
                        if ok2 and kc then State[stateKey] = kc end
                end
        end
        loadKey("keyAutoLeft",  "keyAutoLeft")
        loadKey("keyAutoRight", "keyAutoRight")
        loadKey("keyDropBR",    "keyDropBR")
        loadKey("keyTpDown",    "keyTpDown")
        loadKey("keyAutoBat",   "keyAutoBat")

        -- Reactivar loops
        task.spawn(function()
                task.wait(0.6)
                if State.laggerActive     then startAutoSteal() end
                if State.laggerCarryActive then startAutoSteal() end
                if State.autoLeftEnabled  then startAutoLeft()  end
                if State.autoRightEnabled then startAutoRight() end
        end)
        refreshUIToggles()
end

task.spawn(function()
        task.wait(0.5)
        createMobilePanel()
end)

local function setupChar(char)
        task.wait(0.1)
        h=char:WaitForChild("Humanoid",5); hrp=char:WaitForChild("HumanoidRootPart",5)
        if not h or not hrp then return end
        local head=char:FindFirstChild("Head")
        if head then
                local oldBB=head:FindFirstChild("SpeedBillboard"); if oldBB then oldBB:Destroy() end
                local bb=Instance.new("BillboardGui",head)
                bb.Name="SpeedBillboard"; bb.Size=UDim2.new(0,140,0,25); bb.StudsOffset=Vector3.new(0,3,0); bb.AlwaysOnTop=true
                speedLbl=Instance.new("TextLabel",bb); speedLbl.Size=UDim2.new(1,0,1,0)
                speedLbl.BackgroundTransparency=1; speedLbl.TextColor3=C_ACCENT2
                speedLbl.Font=Enum.Font.GothamBold; speedLbl.TextScaled=true; speedLbl.TextStrokeTransparency=0
        end
        if State.antiRagdollEnabled and not Conns.antiRag then task.wait(0.5); startAntiRagdoll() end
        if State.antiBatEnabled     and not Conns.antiBat then task.wait(0.5); startAntiBat()     end
        if State.medusaCounterEnabled then setupMedusaCounter(char) end
end

LP.CharacterAdded:Connect(function(char)
        setupChar(char)
        if State.autoBatToggled then
                task.wait(0.5)
                stopBatAimbot()
                startBatAimbot()
        end
end)
if LP.Character then task.spawn(function() setupChar(LP.Character) end) end

RunService.Stepped:Connect(function()
        for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character then
                        for _,part in ipairs(p.Character:GetChildren()) do
                                if part:IsA("BasePart") then part.CanCollide=false end
                        end
                end
        end
end)

UIS.JumpRequest:Connect(function()
        if not State.infJumpEnabled then return end
        if State.infJumpMode ~= "manual" then return end
        local char=LP.Character; if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity=Vector3.new(root.AssemblyLinearVelocity.X,55,root.AssemblyLinearVelocity.Z) end
end)
RunService.Heartbeat:Connect(function()
        if not State.infJumpEnabled and not State.autoTpDownEnabled then return end
        local char=LP.Character; if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if State.infJumpEnabled then
                local hum2=char:FindFirstChildOfClass("Humanoid")
                if State.infJumpMode == "hold" then
                        local jumpHeld=UIS:IsKeyDown(Enum.KeyCode.Space) or (hum2 and hum2.Jump==true)
                        if jumpHeld and root.AssemblyLinearVelocity.Y < 30 then
                                root.AssemblyLinearVelocity=Vector3.new(root.AssemblyLinearVelocity.X,55,root.AssemblyLinearVelocity.Z)
                        end
                end
                if root.AssemblyLinearVelocity.Y<-120 then root.AssemblyLinearVelocity=Vector3.new(root.AssemblyLinearVelocity.X,-120,root.AssemblyLinearVelocity.Z) end
        end
        if State.autoTpDownEnabled then
                local curY = root.Position.Y
                if curY >= State.autoTpDownY then
                        local rot = root.CFrame.Rotation
                        root.CFrame = CFrame.new(root.Position.X, -8.80, root.Position.Z) * rot
                end
        end
end)

RunService.RenderStepped:Connect(function()
        if not (h and hrp) then return end
        if State._tpInProgress then return end

        if State.autoBatToggled then return end
        if State.autoLeftEnabled or State.autoRightEnabled then
                if speedLbl then
                        local hs=Vector3.new(hrp.AssemblyLinearVelocity.X,0,hrp.AssemblyLinearVelocity.Z).Magnitude
                        speedLbl.Text="Speed: "..string.format("%.1f",hs)
                end
                return
        end

        local md = h.MoveDirection
        local spd = getCurrentSpeed()

        h.WalkSpeed = spd
        if md.Magnitude > 0 then
                State.lastMoveDir = md
                hrp.AssemblyLinearVelocity = Vector3.new(md.X * spd, hrp.AssemblyLinearVelocity.Y, md.Z * spd)
        elseif State.antiRagdollEnabled and State.lastMoveDir.Magnitude > 0 then
                local anyHeld = false
                for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld = true; break end end
                if anyHeld then
                        hrp.AssemblyLinearVelocity = Vector3.new(State.lastMoveDir.X * spd, hrp.AssemblyLinearVelocity.Y, State.lastMoveDir.Z * spd)
                end
        end

        if speedLbl then
                local hs = Vector3.new(hrp.AssemblyLinearVelocity.X,0,hrp.AssemblyLinearVelocity.Z).Magnitude
                speedLbl.Text = "Speed: " .. string.format("%.1f", hs)
        end
end)

local function getClosestPlayer()
        if not hrp then return nil,math.huge end
        local cp,cd=nil,math.huge
        for _,p in pairs(Players:GetPlayers()) do
                if p~=LP and p.Character then
                        local tr=p.Character:FindFirstChild("HumanoidRootPart")
                        if tr then local d=(hrp.Position-tr.Position).Magnitude; if d<cd then cd=d; cp=p end end
                end
        end
        return cp,cd
end



task.spawn(function()
        while task.wait(0.5) do
                pcall(function() 
                        if progressRadLbl then
                                progressRadLbl.Text = "Steal Radius: "..AutoSteal.Radius
                        end
                end)
        end
end)

loadMainPosition()
loadMiniPosition()
loadStealBarPosition()
refreshUIToggles()
loadConfig()
