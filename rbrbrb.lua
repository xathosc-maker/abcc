--!nocheck
--!nolint
--[[ morvix scripts | t.me/morvixscripts — silent + always head + auto aim + recoil lock + auto fire + esp + loadout + friends + tracer + mobile ]]
if getgenv().MorvixLiteKill then pcall(getgenv().MorvixLiteKill) end
getgenv().MorvixLiteKill = nil

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local conns = {}
local dead = false

function track(c) conns[#conns + 1] = c; return c end

local TOUCH = UIS.TouchEnabled

local ACCENT = Color3.fromRGB(255, 45, 65)
local ACCENT_DIM = Color3.fromRGB(120, 24, 34)
local BG = Color3.fromRGB(11, 11, 14)
local PANEL = Color3.fromRGB(18, 18, 23)
local PANEL_HI = Color3.fromRGB(27, 27, 34)
local TEXT = Color3.fromRGB(255, 255, 255)
local TEXT_DIM = Color3.fromRGB(150, 150, 162)
local DESC = Color3.fromRGB(158, 158, 172)
local GREEN = Color3.fromRGB(70, 235, 120)
local BLUE = Color3.fromRGB(120, 180, 255)
local GOLD = Color3.fromRGB(255, 200, 90)
local WHITE = Color3.new(1, 1, 1)

local PACE_GAIN = 1.2
local CFG_VER = 23

local iconTbl = {}

local CFG = {
    Silent = true,
    SilentFov = 228,
    SilentCircle = true,
    AimDot = true,
    AutoAim = false,
    AutoAimFire = true,
    AutoAimSpeed = 0.35,
    Direct = false,
    Head = true,
    AlwaysHead = true,
    StrictHead = true,
    HeadBias = 0.06,
    HeadDrop = 0,
    HeadLow = 0.0,
    CloseHead = 12,
    CenterBias = 0.45,
    MaxOffset = 2.8,
    Lead = 0,
    LeadCap = 25.0,
    LeadRange = 450,
    CarLead = 0.450,
    CarLeadTime = 0.450,
    FarSimple = true,
    FarRange = 100,
    HeadOrigin = true,
    CarLift = -0.30,
    SolidT = 0.20,
    Visible = true,
    FireVisCheck = false,
    Surface = true,
    Snap = true,
    Range = 800,
    RangeAuto = true,
    RangeMul = 1.0,
    Spread = 0,
    SpreadMul = 1.0,
    NoRecoil = true,
    RecoilStrength = 1.0,
    RecoilInvert = false,
    HipAssist = true,
    HipRate = 1.4,
    HipBodyDist = 25,
    SkipKnocked = true,
    CdOverride = true,
    CdRate = 25,
    UltraFire = true,
    UltraHz = 149,
    BurstOn = true,
    Burst = 4,
    BurstEvery = 0.29,
    BurstStagger = 0.025,
    MaxRate = 40,
    AutoFire = true,
    FirePath = "auto",
    CarBoost = true,
    CarBoostTime = 0.9,
    CarBoostScale = 0.80,
    Potato = false,
    MoveBtns = false,
    FirePos = "",
    AimPos = "",
    Esp = true,
    Skeleton = true,
    Names = true,
    Health = true,
    Armor = true,
    Loadout = true,
    Distance = true,
    TeamLabel = true,
    Tracer = true,
    TracerTime = 0.22,
    CompESP = true,
    CompDist = 600,
    SpotESP = false, SpotTier = "High", SpotReadyOnly = true,
    SecurityESP = false, POIESP = false, Fullbright = false,
    LootESP = false, LootBags = true, LootDropped = false, LootPlaced = false,
    LootCargo = false, LootMinValue = 0, LootDistance = 600,
    LiveInventory = false, LivePanelMode = "Carried",
    CompNames = "P00411, computer, terminal, laptop, usb, console, server, hack",
    Crim = true,
    Cop = true,
    Civ = false,
    MenuKey = "RightShift",
    SpotESP = false, SpotTier = "High", SpotReadyOnly = true,
    SecurityESP = false, POIESP = false, Fullbright = false,
    LootESP = false, LootBags = true, LootDropped = false, LootPlaced = false,
    LootCargo = false, LootMinValue = 0, LootDistance = 600,
    LiveInventory = false, LivePanelMode = "Carried",
    IconCache = "",
    Friends = "",
    
}

local DEFAULTS = {}
for k, v in pairs(CFG) do DEFAULTS[k] = v end

function loadCfg()
    if type(readfile) ~= "function" or type(loadstring) ~= "function" then return false end
    local ok, data = pcall(readfile, "morvix_cfg.txt")
    if not ok or type(data) ~= "string" or data == "" then return false end
    local fn = loadstring("return {" .. data .. "}")
    if not fn then return false end
    local ok2, t = pcall(fn)
    if not ok2 or type(t) ~= "table" then return false end
    for k, v in pairs(t) do
        if DEFAULTS[k] ~= nil and type(v) == type(DEFAULTS[k]) then CFG[k] = v end
    end
    if (tonumber(t._v) or 1) < CFG_VER then
        CFG.UltraFire = true
        CFG.UltraHz = math.max(tonumber(CFG.UltraHz) or 0, 149)
        CFG.Loadout = true
        CFG.Tracer = true
        CFG.CarBoost = true
        CFG.SkipKnocked = true
        CFG.CdOverride = true
        CFG.CdRate = 25
        CFG.CarLead = 0.450
        CFG.CarLeadTime = 0.450
        CFG.LeadCap = 25
        CFG.LeadRange = 450
        CFG.FarSimple = true
        CFG.FarRange = 100
        CFG.HeadLow = 0
        CFG.CarLift = -0.30
        CFG.SolidT = 0.20
        CFG.StrictHead = true
        CFG.AutoAim = false
        CFG.AutoAimFire = true
        CFG.AutoAimSpeed = 0.35
        CFG.RecoilInvert = false
        CFG.AutoFire = true
        CFG.FirePath = "auto"
        CFG.Head = true
        CFG.AlwaysHead = true
        CFG.Lead = 0
        CFG.BurstEvery = 0.29
        CFG.FireVisCheck = false
    end
    return true
end

function iconCacheString()
    local parts = {}
    local n = 0
    for k, v in pairs(iconTbl) do
        n = n + 1
        if n > 300 then break end
        parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
    end
    return table.concat(parts, ";")
end

function saveCfg()
    CFG.IconCache = iconCacheString()
    local out = { "_v=" .. tostring(CFG_VER) }
    for k, v in pairs(CFG) do
        if type(v) == "boolean" or type(v) == "number" then
            out[#out + 1] = k .. "=" .. tostring(v)
        elseif type(v) == "string" then
            out[#out + 1] = k .. "=" .. string.format("%q", v)
        end
    end
    local s = table.concat(out, ",")
    getgenv().MorvixSaved = s
    if type(writefile) == "function" then
        return (pcall(writefile, "morvix_cfg.txt", s))
    end
    return false
end

local loadedSaved = loadCfg()

-- ===== friends =====
local friendSet = {}

function parseFriends()
    friendSet = {}
    for raw in string.gmatch(tostring(CFG.Friends or ""), "[^,]+") do
        local n = string.lower(raw):gsub("^%s+", ""):gsub("%s+$", "")
        if n ~= "" then friendSet[n] = true end
    end
end
parseFriends()

function isFriend(p)
    if not p then return false end
    return friendSet[string.lower(p.Name)] == true or friendSet[tostring(p.UserId)] == true
end

function syncFriends()
    local out = {}
    for k in pairs(friendSet) do out[#out + 1] = k end
    table.sort(out)
    CFG.Friends = table.concat(out, ",")
end

function toggleFriend(p)
    local key = string.lower(p.Name)
    if friendSet[key] then
        friendSet[key] = nil
    else
        friendSet[key] = true
    end
    syncFriends()
    saveCfg()
end

function roleOf(p)
    local r = p:GetAttribute("RRRole")
    if type(r) == "string" and r ~= "" then return r end
    local ch = p.Character
    r = ch and ch:GetAttribute("RRRole")
    if type(r) == "string" and r ~= "" then return r end
    return "Unknown"
end

function roleTag(p)
    local r = roleOf(p)
    if r == "Criminal" then return "CRIM" end
    if r == "Police" then return "POLICE" end
    if r == "Civilian" then return "CIV" end
    return "?"
end

function roleColor(p)
    local r = roleOf(p)
    if r == "Criminal" then return Color3.fromRGB(255, 70, 70) end
    if r == "Police" then return Color3.fromRGB(70, 150, 255) end
    if r == "Civilian" then return Color3.fromRGB(235, 235, 235) end
    return Color3.fromRGB(170, 170, 170)
end

local RAG = {}
RAG[Enum.HumanoidStateType.Physics] = true
RAG[Enum.HumanoidStateType.Ragdoll] = true
local SEAT_ATTRS = { "Downed", "IsDowned", "Down", "Knocked", "IsKnocked", "Ragdolled", "Dead" }

function knocked(ch, hum)
    if not ch then return false end
    hum = hum or ch:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local plr = Players:GetPlayerFromCharacter(ch)
    for _, a in ipairs(SEAT_ATTRS) do
        local v = ch:GetAttribute(a)
        if v ~= nil and v ~= false and v ~= "" and v ~= 0 then return true end
        if plr then
            local pv = plr:GetAttribute(a)
            if pv ~= nil and pv ~= false and pv ~= "" and pv ~= 0 then return true end
        end
    end
    if hum.PlatformStand then return true end
    if RAG[hum:GetState()] then return true end
    return false
end

function allowed(p)
    if p == LP then return false end
    if isFriend(p) then return false end
    if CFG.SkipKnocked then
        local ch = p.Character
        if ch then
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if not hum then return false end
            if hum.Health <= 1 then return false end
            if knocked(ch, hum) then return false end
        else
            return false
        end
    end
    local r = roleOf(p)
    if r == "Criminal" then return CFG.Crim end
    if r == "Police" then return CFG.Cop end
    if r == "Civilian" then return CFG.Civ end
    return CFG.Crim or CFG.Cop or CFG.Civ
end

function vehicleOf(part)
    local a = part
    while a and a ~= workspace do
        if a:IsA("Model") then return a end
        a = a.Parent
    end
    return nil
end

function targetVeh(ch)
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    if not seat then return nil end
    return vehicleOf(seat)
end

function headPos()
    local ch = LP.Character
    local head = ch and ch:FindFirstChild("Head")
    if head then return head.Position end
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if hrp then return hrp.Position end
    return (Cam and Cam.CFrame.Position) or Vector3.zero
end

-- strict head fires from the camera so the server's own ray agrees with ours
function shotOrigin(t)
    local base
    if CFG.HeadOrigin and not CFG.StrictHead then
        local ch = LP.Character
        local head = ch and ch:FindFirstChild("Head")
        base = head and head.Position
        if not base then
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            base = hrp and hrp.Position
        end
    end
    if not base then base = (Cam and Cam.CFrame.Position) or Vector3.zero end
    if CFG.HeadOrigin and not CFG.StrictHead and t and t.pos then
        local d = t.pos - base
        if d.Magnitude > 0.1 then base = base + d.Unit * 0.35 end
    end
    return base
end

local SOFT_NAMES = { "glass", "window", "windshield", "bush", "foliage", "leaf", "leaves", "grass", "shrub", "plant", "vine" }
local VIEW_NAMES = { "viewmodel", "view model", "view_model", "fpsarms", "fps arms", "arms", "weaponmodel", "weapon model", "handmodel", "cameramodel", "firstperson" }

viewObjs = {}
viewScanAt = 0

function refreshViewObjs()
    local now = os.clock()
    if now - viewScanAt < 2 then return end
    viewScanAt = now
    viewObjs = {}
    local cam = workspace.CurrentCamera
    if cam then viewObjs[#viewObjs + 1] = cam end
    for _, d in ipairs(workspace:GetChildren()) do
        local n = string.lower(d.Name)
        for _, w in ipairs(VIEW_NAMES) do
            if string.find(n, w, 1, true) then
                viewObjs[#viewObjs + 1] = d
                break
            end
        end
    end
end

function isViewObj(inst)
    local cam = workspace.CurrentCamera
    if cam and inst:IsDescendantOf(cam) then return true end
    for _, o in ipairs(viewObjs) do
        if inst == o or inst:IsDescendantOf(o) then return true end
    end
    return false
end

function passable(inst)
    if not inst then return true end
    if isViewObj(inst) then return true end
    local limit = tonumber(CFG.SolidT) or 0.2
    if inst:IsA("BasePart") then
        if not inst.CanCollide then return true end
        local m = inst.Material
        if m == Enum.Material.Glass or m == Enum.Material.ForceField or m == Enum.Material.Leaves or m == Enum.Material.Grass then
            return true
        end
        local n = string.lower(inst.Name)
        for _, w in ipairs(SOFT_NAMES) do
            if string.find(n, w, 1, true) then return true end
        end
        local t = math.max(inst.Transparency, inst.LocalTransparencyModifier)
        if t > limit then
            -- fully invisible + solid + queryable is almost always a map boundary, keep it solid
            if t >= 0.99 and inst.CanCollide and inst.CanQuery then return false end
            return true
        end
        return false
    end
    local n = string.lower(inst.Name)
    for _, w in ipairs(SOFT_NAMES) do
        if string.find(n, w, 1, true) then return true end
    end
    return false
end

function isCharPart(inst)
    local m = inst.Parent
    if not m or not m:IsA("Model") then return false end
    return m:FindFirstChildOfClass("Humanoid") ~= nil
end

local LOSP = RaycastParams.new()
LOSP.FilterType = Enum.RaycastFilterType.Exclude
LOSP.RespectCanCollide = true
LOSP.IgnoreWater = true

function blockerFilter(extra)
    refreshViewObjs()
    local ig = {}
    if LP.Character then ig[#ig + 1] = LP.Character end
    local myHum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    local mySeat = myHum and myHum.SeatPart
    if mySeat then
        ig[#ig + 1] = mySeat
        local myVeh = vehicleOf(mySeat)
        if myVeh then ig[#ig + 1] = myVeh end
    end
    for _, o in ipairs(viewObjs) do ig[#ig + 1] = o end
    if extra then ig[#ig + 1] = extra end
    return ig
end

function visPoint(src, dest, tch, extra)
    LOSP.FilterDescendantsInstances = blockerFilter(extra)
    local dir = dest - src
    local remain = dir.Magnitude
    if remain < 0.2 then return dest end
    local unit = dir.Unit
    local from = src
    for _ = 1, 14 do
        local r = workspace:Raycast(from, unit * remain, LOSP)
        if not r then return dest end
        if r.Instance:IsDescendantOf(tch) then return r.Position end
        if isCharPart(r.Instance) then
            local adv = (r.Position - from).Magnitude + 0.3
            from = from + unit * adv
            remain = remain - adv
            if remain <= 0.2 then return dest end
        elseif passable(r.Instance) then
            local adv = (r.Position - from).Magnitude + 0.25
            from = from + unit * adv
            remain = remain - adv
            if remain <= 0.2 then return dest end
        else
            return nil
        end
    end
    return nil
end

function quickVis(src, dest, tch, extra)
    LOSP.FilterDescendantsInstances = blockerFilter(extra)
    local r = workspace:Raycast(src, dest - src, LOSP)
    if not r then return dest end
    if r.Instance:IsDescendantOf(tch) then return r.Position end
    return visPoint(src, dest, tch, extra)
end

function bodyParts(ch)
    local list = {}
    for _, d in ipairs(ch:GetChildren()) do
        if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then list[#list + 1] = d end
    end
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    if hrp then list[#list + 1] = hrp end
    return list
end

function findHit(tch, losFrom, maxPx)
    if not Cam then return nil, "nocam" end
    local vp = Cam.ViewportSize
    local c = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
    local veh = targetVeh(tch)
    local seated = veh ~= nil
    local hrp = tch:FindFirstChild("HumanoidRootPart")
    local headPart = tch:FindFirstChild("Head")
    local closeD = tonumber(CFG.CloseHead) or 0
    local headNear = false
    if headPart and CFG.Head and closeD > 0 then
        if (losFrom - headPart.Position).Magnitude <= closeD then headNear = true end
    end
    local best, bestScore, headHit
    local anyFov = false
    local headInFov, headVisible = false, false
    for _, part in ipairs(bodyParts(tch)) do
        if part.Parent and part.Transparency < 1 then
            local sp, on = Cam:WorldToViewportPoint(part.Position)
            local inFov = on and sp.Z > 0 and (Vector2.new(sp.X, sp.Y) - c).Magnitude <= maxPx
            local forced = headNear and part == headPart
            if inFov or forced then
                anyFov = true
                local isHead = (part.Name == "Head")
                if isHead then headInFov = true end
                local aimPos = part.Position
                local vis = true
                if CFG.Visible then
                    local exposed = visPoint(losFrom, part.Position, tch, veh)
                    if exposed then
                        if CFG.Surface and not CFG.Direct then
                            local w = isHead and 0.12 or 0.35
                            aimPos = exposed:Lerp(part.Position, w)
                        end
                    else
                        vis = false
                    end
                end
                if vis then
                    if isHead then headVisible = true end
                    local score = (Vector2.new(sp.X, sp.Y) - c).Magnitude
                    if isHead and CFG.Head then score = score * (tonumber(CFG.HeadBias) or 0.06) end
                    if not bestScore or score < bestScore then
                        bestScore = score
                        best = { pos = aimPos, inst = part, anchor = part.Position }
                        if isHead then headHit = best end
                    end
                end
            end
        end
    end
    if CFG.Head and headPart and headInFov and not headVisible and best then
        local hp = headPart.Position
        local okVis = true
        if CFG.Visible and not CFG.Direct then
            local exposed = visPoint(losFrom, hp, tch, veh)
            if exposed then
                hp = exposed:Lerp(hp, 0.12)
            else
                okVis = false
            end
        end
        if okVis then
            headHit = { pos = hp, inst = headPart, anchor = hp }
        end
    end
    if CFG.Head and headHit then best = headHit end
    if (seated or CFG.AlwaysHead) and headPart and (headInFov or headNear) then
        local hp = headPart.Position
        local okVis = true
        if CFG.Visible and not CFG.Direct then
            local exposed = visPoint(losFrom, hp, tch, veh)
            if exposed then
                hp = exposed:Lerp(hp, 0.12)
            else
                okVis = false
            end
        end
        if okVis then
            best = { pos = hp, inst = headPart, anchor = hp }
        end
    end
    if best then
        if CFG.Direct then return best, "hit" end
        if best.inst.Name == "Head" then
            local hd = (seated or CFG.AlwaysHead) and 0 or math.clamp(tonumber(CFG.HeadDrop) or 0, 0, 1)
            if headNear then hd = hd * 0.5 end
            if hrp and hd > 0 then best.pos = best.pos:Lerp(hrp.Position, hd) end
        elseif hrp and best.inst ~= hrp then
            local cb = (seated or CFG.AlwaysHead) and 0 or math.clamp(tonumber(CFG.CenterBias) or 0.45, 0, 1)
            if cb > 0 then best.pos = best.pos:Lerp(hrp.Position, cb) end
        end
        return best, "hit"
    end
    if anyFov then return nil, "los" end
    return nil, "fov"
end

local dbg = { scan = 0, role = 0, dead = 0, rng = 0, fov = 0, los = 0, head = 0, body = 0, snapped = 0, led = 0, hip = 0, gun = 0, arm = 0, img = 0, mdl = 0, trace = 0, launch = 0, car = 0, vis = 0, aa = 0, aimPart = "-", strict = 0 }

function pickTarget(maxPx)
    local ch = LP.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp or not Cam then return nil end
    local origin = Cam.CFrame.Position
    local losFrom = headPos()
    local rng = effRange()
    local best, bestD
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            dbg.scan = dbg.scan + 1
            if allowed(p) then
                local tch = p.Character
                local thum = tch and tch:FindFirstChildOfClass("Humanoid")
                local thrp = tch and tch:FindFirstChild("HumanoidRootPart")
                if tch and thum and thrp and thum.Health > 0 then
                    local d = (origin - thrp.Position).Magnitude
                    if d <= rng then
                        local hit, why = findHit(tch, losFrom, maxPx)
                        if hit then
                            if not bestD or d < bestD then
                                best = { p = p, ch = tch, pos = hit.pos, inst = hit.inst, anchor = hit.anchor }
                                bestD = d
                            end
                        elseif why == "los" then
                            dbg.los = dbg.los + 1
                        else
                            dbg.fov = dbg.fov + 1
                        end
                    else
                        dbg.rng = dbg.rng + 1
                    end
                else
                    dbg.dead = dbg.dead + 1
                end
            else
                dbg.role = dbg.role + 1
            end
        end
    end
    return best
end

local target, targetAt = nil, 0
local aimedNow = false
local triggerDown = false

function isFiring()
    return triggerDown or (CFG.AutoFire and CFG.BurstOn)
end

function hipBody(t)
    if CFG.AlwaysHead then return false end
    if not CFG.HipAssist or aimedNow or not t then return false end
    local ch = t.ch
    if not ch then return false end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    if hum and hum.SeatPart then return false end
    if targetVeh(ch) then return false end
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local myCh = LP.Character
    local myHrp = myCh and myCh:FindFirstChild("HumanoidRootPart")
    if not myHrp then return false end
    return (hrp.Position - myHrp.Position).Magnitude >= (tonumber(CFG.HipBodyDist) or 25)
end

function shotAim(t)
    if not t then return nil, nil end
    local part = t.inst
    if not part or not part.Parent then return nil, nil end
    local ch = t.ch
    if not ch then return nil, nil end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    local veh = seat and vehicleOf(seat) or nil
    local seated = veh ~= nil
    local lift = tonumber(CFG.CarLift) or -0.30
    local from = headPos()

    -- one lead calculation, used by every branch below
    local function leadVec()
        if CFG.Direct then return Vector3.zero end
        local hrp0 = ch:FindFirstChild("HumanoidRootPart")
        local v = hrp0 and hrp0.AssemblyLinearVelocity
        local lead = seated and (tonumber(CFG.CarLeadTime) or 0) or (tonumber(CFG.Lead) or 0)
        if seated then
            local chassis = veh and (veh.PrimaryPart or veh:FindFirstChild("Chassis", true))
            if chassis then v = chassis.AssemblyLinearVelocity end
            lead = lead * math.max(tonumber(CFG.CarLead) or 1, 0)
        end
        if not v or lead <= 0 then return Vector3.zero end
        local lr = tonumber(CFG.LeadRange) or 0
        if lr > 0 and hrp0 then
            local myHrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if myHrp and (hrp0.Position - myHrp.Position).Magnitude > lr then return Vector3.zero end
        end
        local hv = Vector3.new(v.X, 0, v.Z)
        if hv.Magnitude < 1 then return Vector3.zero end
        local add = hv * lead
        local cap = math.max(tonumber(CFG.LeadCap) or 25, 0.1)
        if add.Magnitude > cap then add = add.Unit * cap end
        dbg.led = dbg.led + 1
        return add
    end

    -- strict head: exact head centre, bias stack off, prediction still on
    if CFG.StrictHead and part.Name == "Head" then
        dbg.strict = dbg.strict + 1
        local hp = part.Position + leadVec()
        if seated then
            local ap = hp + Vector3.new(0, lift, 0)
            return ap, ap
        end
        return hp, hp
    end

    local pos
    if seated then
        local head = ch:FindFirstChild("Head")
        pos = (head and head.Position) or part.Position
        dbg.car = dbg.car + 1
    elseif hipBody(t) then
        local hrp = ch:FindFirstChild("HumanoidRootPart")
        pos = (hrp and hrp.Position) or part.Position
        dbg.hip = dbg.hip + 1
    elseif CFG.Direct then
        pos = part.Position
    else
        pos = t.pos + (part.Position - (t.anchor or part.Position))
        local maxOff = math.max(tonumber(CFG.MaxOffset) or 2.8, 0.1)
        local off = pos - part.Position
        if off.Magnitude > maxOff then
            pos = part.Position + off.Unit * maxOff
        end
        if part.Name == "Head" then
            local low = tonumber(CFG.HeadLow) or 0
            if low > 0 then pos = pos - Vector3.new(0, low, 0) end
        end
    end

    local dist = (pos - from).Magnitude
    local farSimple = (not seated) and CFG.FarSimple and dist > (tonumber(CFG.FarRange) or 100)
    if farSimple then
        pos = part.Position
        if part.Name == "Head" then
            local low = tonumber(CFG.HeadLow) or 0
            if low > 0 then pos = pos - Vector3.new(0, low, 0) end
        end
    end

    -- lead is added last so it survives every branch, including far simple
    pos = pos + leadVec()

    if seated then
        local ap = pos + Vector3.new(0, lift, 0)
        return ap, ap
    end
    return pos, pos
end

-- ===== camera: auto aim + recoil lock =====
local MAXP = math.rad(89)
recSens = 0.003
recPitch = nil
recPrev = nil

function cameraStep()
    if dead or not Cam then return end
    local cur = select(1, Cam.CFrame:ToEulerAnglesYXZ())
    local md = UIS:GetMouseDelta()

    if CFG.AutoAim and target and (not CFG.AutoAimFire or isFiring()) then
        local _, dirPt = shotAim(target)
        if dirPt then
            local camPos = Cam.CFrame.Position
            if (dirPt - camPos).Magnitude > 0.5 then
                local goal = CFrame.lookAt(camPos, dirPt)
                local a = math.clamp(tonumber(CFG.AutoAimSpeed) or 0.35, 0.02, 1)
                Cam.CFrame = Cam.CFrame:Lerp(goal, a)
                recPitch = math.clamp(select(1, Cam.CFrame:ToEulerAnglesYXZ()), -MAXP, MAXP)
                recPrev = cur
                dbg.aa = dbg.aa + 1
                return
            end
        end
    end

    if not CFG.NoRecoil then
        recPitch = cur
        recPrev = cur
        return
    end

    if recPitch == nil then recPitch = cur end

    if recPrev then
        local d = cur - recPrev
        if math.abs(md.Y) > 1 and not isFiring() then
            local k = math.abs(d / md.Y)
            if k > 0.0002 and k < 0.05 then
                recSens = recSens * 0.85 + k * 0.15
            end
        end
    end

    local sign = CFG.RecoilInvert and 1 or -1
    recPitch = math.clamp(recPitch + sign * md.Y * recSens, -MAXP, MAXP)
    recPrev = cur

    local strength = math.clamp(tonumber(CFG.RecoilStrength) or 1, 0, 1)
    local applied = math.clamp(cur + (recPitch - cur) * strength, -MAXP, MAXP)
    local _, yaw, roll = Cam.CFrame:ToEulerAnglesYXZ()
    Cam.CFrame = CFrame.new(Cam.CFrame.Position) * CFrame.fromEulerAnglesYXZ(applied, yaw, roll)
end

pcall(function()
    RunService:BindToRenderStep("MorvixCamera", Enum.RenderPriority.Camera.Value + 1, cameraStep)
end)

function refreshTarget(force)
    local now = os.clock()
    if not force and now - targetAt < 0.02 then return target end
    targetAt = now
    local ok, t = pcall(pickTarget, CFG.SilentFov)
    target = ok and t or nil
    return target
end

local GunFeel, Combat

function gunCfg()
    if not GunFeel or type(GunFeel.RR) ~= "table" then return nil, nil end
    local ch = LP.Character
    if not ch then return nil, nil end
    local tool = ch:FindFirstChildOfClass("Tool")
    local name = tool and string.lower(tool.Name)
    if not name then
        local wa = ch:GetAttribute("Weapon")
        if wa and wa ~= "Fists" then name = string.lower(tostring(wa)) end
    end
    if not name then return nil, nil end
    local d = GunFeel.RR[name]
    if type(d) ~= "table" or type(d.spread) ~= "table" then return nil, name end
    return d, name
end

function baseSpread(d)
    local t = d and d.spread and d.spread.ss
    if type(t) == "table" then return tonumber(t[1]) or 0 end
    return 0
end

cdOrig = {}

function applyCdOverride()
    if not GunFeel or type(GunFeel.RR) ~= "table" then return end
    local rate = tonumber(CFG.CdRate) or 0
    for id, w in pairs(GunFeel.RR) do
        if type(w) == "table" and type(w.cd) == "number" then
            if cdOrig[id] == nil then cdOrig[id] = w.cd end
            if CFG.CdOverride then
                w.cd = rate <= 0 and 0 or (1 / rate)
            else
                w.cd = cdOrig[id]
            end
        end
    end
end

function applySpread(origin, point)
    if not origin or not point then return point end
    local b = math.clamp(tonumber(CFG.Spread) or 0, 0, 1)
    if b <= 0 then return point end
    local d = gunCfg()
    local sp = baseSpread(d)
    if not sp or sp <= 0 then return point end
    local dist = (point - origin).Magnitude
    if dist < 1 then return point end
    local rad = sp * b * dist * math.max(tonumber(CFG.SpreadMul) or 1, 0.01)
    if rad <= 0 then return point end
    return point + Vector3.new(
        (math.random() * 2 - 1) * rad,
        (math.random() * 2 - 1) * rad,
        (math.random() * 2 - 1) * rad)
end

function effRange()
    if not CFG.RangeAuto then return tonumber(CFG.Range) or 800 end
    local d = gunCfg()
    local r = d and d.dmg and tonumber(d.dmg.range)
    if not r then return tonumber(CFG.Range) or 800 end
    return math.min(tonumber(CFG.Range) or 800, r * (tonumber(CFG.RangeMul) or 1))
end

local shotCount = 0

function rateGun(d, name)
    if not d then return end
    local sp = baseSpread(d)
    local rating = sp <= 0.01 and "TIGHT" or (sp <= 0.025 and "OK" or "WIDE")
    local cd = tonumber(d.cd)
    local paced = cd and string.format("%.3fs (%.0f%% faster)", cd / PACE_GAIN, (PACE_GAIN - 1) * 100) or "n/a"
    local txt = string.format("%s | spread %.4f (%s) | cd %.2f | pace %s | rated %s", name, sp, rating, tostring(cd), paced, tostring(d.dmg and d.dmg.range))
    print("[morvix equip] " .. txt)
    showToast(txt)
end

task.spawn(function()
    local w = RS:WaitForChild("RobRushWeapons", 30) or RS:WaitForChild("RobRunWeapons", 30)
    if not w then print("[morvix] weapon folder not found") return end
    pcall(function() GunFeel = require(w:WaitForChild("GunFeel", 20)) end)
    pcall(function() Combat = w:WaitForChild("Combat", 15) end)
    if GunFeel and GunFeel.computeShot then
        local orig = GunFeel.computeShot
        GunFeel.computeShot = function(weapon, root, crouch, cf, aimed, filter)
            shotCount = shotCount + 1
            local useCf = cf
            if CFG.Silent and cf and target then
                local _, dirPt = shotAim(target)
                if dirPt and (dirPt - cf.Position).Magnitude > 0.5 then
                    useCf = CFrame.lookAt(cf.Position, dirPt)
                end
            end
            local pack = table.pack(orig(weapon, root, crouch, useCf, aimed, filter))
            if pack.n > 0 and typeof(pack[1]) == "CFrame" then
                local base = pack[1]
                if CFG.Silent and target then
                    local _, dirPt = shotAim(target)
                    if dirPt and (dirPt - base.Position).Magnitude > 0.5 then
                        pack[1] = CFrame.lookAt(base.Position, applySpread(base.Position, dirPt))
                    end
                elseif (tonumber(CFG.Spread) or 0) > 0 then
                    local far = base.Position + base.LookVector * 200
                    pack[1] = CFrame.lookAt(base.Position, applySpread(base.Position, far))
                end
            end
            return table.unpack(pack, 1, pack.n)
        end
        print("[morvix] silent aim hooked (spread cone live)")
    else
        print("[morvix] GunFeel not found")
    end
    if Combat then print("[morvix] combat remote ready") end
end)

local bannerGui, banner
do
    bannerGui = Instance.new("ScreenGui")
    bannerGui.Name = "morvix_banner"
    bannerGui.ResetOnSpawn = false
    bannerGui.IgnoreGuiInset = true
    bannerGui.DisplayOrder = 95
    local okb = pcall(function() bannerGui.Parent = game:GetService("CoreGui") end)
    if not okb or not bannerGui.Parent then bannerGui.Parent = LP:WaitForChild("PlayerGui") end

    banner = Instance.new("TextLabel")
    banner.AnchorPoint = Vector2.new(0.5, 0)
    banner.Position = UDim2.new(0.5, 0, 0, 8)
    banner.Size = UDim2.fromOffset(320, 24)
    banner.BackgroundTransparency = 1
    banner.BorderSizePixel = 0
    banner.Font = Enum.Font.GothamBlack
    banner.TextSize = 16
    banner.Text = "t.me/morvixscripts"
    banner.TextColor3 = ACCENT
    banner.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    banner.TextStrokeTransparency = 0.45
    banner.TextXAlignment = Enum.TextXAlignment.Center
    banner.Parent = bannerGui
end

local toastGui, toast, toastAt = nil, nil, 0
do
    toastGui = Instance.new("ScreenGui")
    toastGui.Name = "morvix_toast"
    toastGui.ResetOnSpawn = false
    toastGui.IgnoreGuiInset = true
    toastGui.DisplayOrder = 70
    local okToast = pcall(function() toastGui.Parent = game:GetService("CoreGui") end)
    if not okToast or not toastGui.Parent then toastGui.Parent = LP:WaitForChild("PlayerGui") end

    toast = Instance.new("TextLabel")
    toast.AnchorPoint = Vector2.new(0.5, 1)
    toast.Position = UDim2.new(0.5, 0, 1, -50)
    toast.Size = UDim2.fromOffset(560, 56)
    toast.BackgroundColor3 = Color3.fromRGB(12, 8, 10)
    toast.BackgroundTransparency = 0.15
    toast.Font = Enum.Font.Code
    toast.TextSize = 12
    toast.TextColor3 = Color3.fromRGB(255, 200, 120)
    toast.TextStrokeTransparency = 0.4
    toast.TextWrapped = true
    toast.Visible = false
    toast.Parent = toastGui
    local toastCorner = Instance.new("UICorner")
    toastCorner.CornerRadius = UDim.new(0, 8)
    toastCorner.Parent = toast
end

function showToast(txt)
    toast.Text = txt
    toast.Visible = true
    toastAt = os.clock()
end

track(RunService.RenderStepped:Connect(function()
    if toast.Visible and os.clock() - toastAt > 6 then
        toast.Visible = false
    end
end))

local popGui
do
    popGui = Instance.new("ScreenGui")
    popGui.Name = "morvix_popup"
    popGui.ResetOnSpawn = false
    popGui.IgnoreGuiInset = true
    popGui.DisplayOrder = 90
    local okp = pcall(function() popGui.Parent = game:GetService("CoreGui") end)
    if not okp or not popGui.Parent then popGui.Parent = LP:WaitForChild("PlayerGui") end

    local pop = Instance.new("Frame")
    pop.AnchorPoint = Vector2.new(0.5, 0.5)
    pop.Position = UDim2.fromScale(0.5, 0.5)
    pop.Size = UDim2.fromOffset(360, 214)
    pop.BackgroundColor3 = BG
    pop.BorderSizePixel = 0
    pop.Parent = popGui
    local popc = Instance.new("UICorner")
    popc.CornerRadius = UDim.new(0, 14)
    popc.Parent = pop
    local pops = Instance.new("UIStroke")
    pops.Thickness = 1.4
    pops.Color = ACCENT
    pops.Transparency = 0.15
    pops.Parent = pop

    local popBar = Instance.new("Frame")
    popBar.Size = UDim2.new(1, -32, 0, 3)
    popBar.Position = UDim2.fromOffset(16, 16)
    popBar.BackgroundColor3 = ACCENT
    popBar.BorderSizePixel = 0
    popBar.Parent = pop
    local popbarc = Instance.new("UICorner")
    popbarc.CornerRadius = UDim.new(1, 0)
    popbarc.Parent = popBar

    local popTitle = Instance.new("TextLabel")
    popTitle.Size = UDim2.new(1, -32, 0, 16)
    popTitle.Position = UDim2.fromOffset(16, 26)
    popTitle.BackgroundTransparency = 1
    popTitle.Font = Enum.Font.GothamBlack
    popTitle.TextSize = 12
    popTitle.Text = "READ BEFORE USING"
    popTitle.TextColor3 = ACCENT
    popTitle.TextXAlignment = Enum.TextXAlignment.Left
    popTitle.Parent = pop

    local popText = Instance.new("TextLabel")
    popText.Size = UDim2.new(1, -32, 0, 126)
    popText.Position = UDim2.fromOffset(16, 46)
    popText.BackgroundTransparency = 1
    popText.Font = Enum.Font.Gotham
    popText.TextSize = 11
    popText.TextWrapped = true
    popText.TextXAlignment = Enum.TextXAlignment.Left
    popText.TextYAlignment = Enum.TextYAlignment.Top
    popText.TextColor3 = TEXT
    popText.Text = "TUNE GUN COOLDOWN IN FIRE TAB IF YOUR GUN HAS PROBLEMS , ADDED AUTO-FIRE , NO-SPREAD, NO RECOIL."
    popText.Parent = pop

    local popOk = Instance.new("TextButton")
    popOk.Size = UDim2.new(1, -32, 0, 28)
    popOk.Position = UDim2.new(0, 16, 1, -40)
    popOk.BackgroundColor3 = ACCENT
    popOk.Font = Enum.Font.GothamBold
    popOk.TextSize = 12
    popOk.TextColor3 = Color3.new(1, 1, 1)
    popOk.Text = "OK"
    popOk.AutoButtonColor = false
    popOk.Parent = pop
    local popk = Instance.new("UICorner")
    popk.CornerRadius = UDim.new(0, 8)
    popk.Parent = pop
    popOk.MouseButton1Click:Connect(function()
        pop.Visible = false
    end)
end

function normKey(s)
    if type(s) ~= "string" then return "" end
    return (string.lower(s):gsub("[%s%-_%.%/]", ""))
end

local GUN_DEFS = {
    { "dp9_m1", "DP-9 Mk1" },
    { "harris500_m1", "Harris 500 Mk1" },
    { "mc10_m1", "MC-10 Mk1" },
    { "kl545_m1", "KL-545 Mk1" },
    { "cb45_m1", "CB45 Mk1" },
    { "dp9_m2", "DP-9 Mk2" },
    { "harris500_m2", "Harris 500 Mk2" },
    { "mc10_m2", "MC-10 Mk2" },
    { "kl545_m2", "KL-545 Mk2" },
    { "cb45_m2", "CB45 Mk2" },
    { "lbr44_m1", "LBR-44 Mk1" },
    { "jp7_m1", "JP-7 Mk1" },
    { "ordr12_m1", "ORDR-12 Mk1" },
    { "rc556_m1", "RC 5.56 Mk1" },
    { "pdw90_m1", "PDW90 Mk1" },
    { "starh_m1", "STAR-H Mk1" },
    { "lbr44_m2", "LBR-44 Mk2" },
    { "jp7_m2", "JP-7 Mk2" },
    { "ordr12_m2", "ORDR-12 Mk2" },
    { "rc556_m2", "RC 5.56 Mk2" },
    { "pdw90_m2", "PDW90 Mk2" },
    { "harris500_m3", "Harris 500 Mk3" },
    { "mc10_m3", "MC-10 Mk3" },
    { "kl545_m3", "KL-545 Mk3" },
    { "cb45_m3", "CB45 Mk3" },
    { "starh_m2", "STAR-H Mk2" },
    { "vulture50_m1", "Vulture 50 Mk1" },
    { "tag12k_m1", "TAG-12K Mk1" },
    { "apscalar_m1", "AP Scalar Mk1" },
    { "srreaper_m1", "SR Reaper Mk1" },
    { "drm14_m1", "DRM-14 Mk1" },
    { "vulture50_m2", "Vulture 50 Mk2" },
    { "tag12k_m2", "TAG-12K Mk2" },
    { "apscalar_m2", "AP Scalar Mk2" },
    { "srreaper_m2", "SR Reaper Mk2" },
    { "drm14_m2", "DRM-14 Mk2" },
    { "jp7_m3", "JP-7 Mk3" },
    { "ordr12_m3", "ORDR-12 Mk3" },
}

local nameTbl, idByNorm = {}, {}
for _, g in ipairs(GUN_DEFS) do
    nameTbl[normKey(g[2])] = g[1]
    idByNorm[normKey(g[1])] = g[1]
end

function resolveId(name)
    if type(name) ~= "string" or name == "" then return nil end
    local nk = normKey(name)
    if nk == "" then return nil end
    return nameTbl[nk] or idByNorm[nk]
end

local modelCache = {}
local modelScanned = false
local modelCount = 0

function scanGunModels()
    if modelScanned then return end
    modelScanned = true
    pcall(function()
        for _, d in ipairs(RS:GetDescendants()) do
            if d:IsA("Model") or d:IsA("Tool") then
                local id = resolveId(d.Name)
                if id and not modelCache[id] then
                    local parts = 0
                    for _, c in ipairs(d:GetDescendants()) do
                        if c:IsA("BasePart") then parts = parts + 1 end
                    end
                    if parts > 0 then
                        modelCache[id] = d
                        modelCount = modelCount + 1
                    end
                end
            end
        end
    end)
    print("[morvix] weapon models cached: " .. modelCount)
end

task.spawn(function()
    task.wait(4)
    scanGunModels()
end)

function verifyCombat()
    local lines = {}
    local w = RS:FindFirstChild("RobRushWeapons") or RS:FindFirstChild("RobRunWeapons")
    lines[#lines + 1] = "folder: " .. (w and w.Name or "MISSING")
    local c = w and w:FindFirstChild("Combat")
    lines[#lines + 1] = "Combat: " .. (c and c.ClassName or "MISSING")
    local gf = w and w:FindFirstChild("GunFeel")
    local hasShot = false
    if gf then
        local ok, mod = pcall(require, gf)
        hasShot = ok and type(mod) == "table" and type(mod.computeShot) == "function"
    end
    lines[#lines + 1] = "computeShot: " .. tostring(hasShot)
    lines[#lines + 1] = "hooked: " .. tostring(GunFeel ~= nil)
    local d = gunCfg()
    lines[#lines + 1] = "gunCd: " .. tostring(d and d.cd) .. " gain " .. tostring(PACE_GAIN) .. "x"
    lines[#lines + 1] = "cdOverride: " .. tostring(CFG.CdOverride) .. " " .. tostring(CFG.CdRate)
    lines[#lines + 1] = "ultra: " .. tostring(CFG.UltraFire) .. " " .. tostring(CFG.UltraHz) .. "hz"
    lines[#lines + 1] = "autoFire: " .. tostring(CFG.AutoFire) .. " path " .. tostring(CFG.FirePath) .. " resolved " .. tostring(fireMode)
    lines[#lines + 1] = "head: " .. tostring(CFG.Head) .. " alwaysHead " .. tostring(CFG.AlwaysHead) .. " strict " .. tostring(CFG.StrictHead)
    lines[#lines + 1] = "icons: " .. tostring(iconCount())
    lines[#lines + 1] = "models: " .. tostring(modelCount)
    lines[#lines + 1] = "friends: " .. tostring(friendCount())
    lines[#lines + 1] = "skipKnocked: " .. tostring(CFG.SkipKnocked)
    lines[#lines + 1] = "visible: " .. tostring(CFG.Visible) .. " fireVisCheck " .. tostring(CFG.FireVisCheck) .. " surface " .. tostring(CFG.Surface)
    lines[#lines + 1] = "solidT: " .. tostring(CFG.SolidT)
    lines[#lines + 1] = "viewObjs: " .. tostring(#viewObjs)
    lines[#lines + 1] = "spread: " .. tostring(CFG.Spread) .. "x" .. tostring(CFG.SpreadMul) .. " gun " .. string.format("%.4f", baseSpread(d))
    lines[#lines + 1] = "lead: " .. tostring(CFG.Lead) .. " carTime " .. tostring(CFG.CarLeadTime) .. " carX " .. tostring(CFG.CarLead) .. " cap " .. tostring(CFG.LeadCap) .. " range " .. tostring(CFG.LeadRange)
    lines[#lines + 1] = "farSimple: " .. tostring(CFG.FarSimple) .. " at " .. tostring(CFG.FarRange)
    lines[#lines + 1] = "headLow: " .. tostring(CFG.HeadLow) .. " headDrop " .. tostring(CFG.HeadDrop) .. " carLift " .. tostring(CFG.CarLift)
    lines[#lines + 1] = "autoAim: " .. tostring(CFG.AutoAim) .. " fire " .. tostring(CFG.AutoAimFire) .. " spd " .. tostring(CFG.AutoAimSpeed)
    lines[#lines + 1] = "recoil: " .. tostring(CFG.NoRecoil) .. " str " .. tostring(CFG.RecoilStrength) .. " inv " .. tostring(CFG.RecoilInvert) .. " sens " .. string.format("%.5f", recSens or 0)
    lines[#lines + 1] = "hip: " .. tostring(CFG.HipAssist) .. " rate " .. tostring(CFG.HipRate) .. " dist " .. tostring(CFG.HipBodyDist)
    lines[#lines + 1] = "direct: " .. tostring(CFG.Direct) .. " snap: " .. tostring(CFG.Snap)
    lines[#lines + 1] = "tracer: " .. tostring(CFG.Tracer)
    lines[#lines + 1] = "burst: " .. tostring(CFG.Burst) .. " every " .. tostring(CFG.BurstEvery) .. " (gun cd wins)"
    lines[#lines + 1] = "carLaunch: " .. tostring(CFG.CarBoost) .. " " .. tostring(CFG.CarBoostTime) .. "s " .. tostring(CFG.CarBoostScale) .. "x"
    lines[#lines + 1] = "potato: " .. tostring(CFG.Potato)
    lines[#lines + 1] = "moveBtns: " .. tostring(CFG.MoveBtns)
    lines[#lines + 1] = "touch: " .. tostring(TOUCH)
    lines[#lines + 1] = "effRange: " .. tostring(effRange())
    local txt = table.concat(lines, "   ")
    print("[morvix verify] " .. txt)
    showToast(txt)
end

function gunInfo()
    local d, name = gunCfg()
    if not d then
        local txt = "gun info: no config for " .. tostring(name or "equipped tool")
        print("[morvix gun] " .. txt)
        showToast(txt)
        return
    end
    local bits = { "gun=" .. name }
    for _, st in ipairs({ "aim", "ss", "ms", "mc", "sc", "air" }) do
        local t = d.spread[st]
        if type(t) == "table" then
            bits[#bits + 1] = string.format("%s=%.4f-%.4f", st, tonumber(t[1]) or 0, tonumber(t[2]) or 0)
        end
    end
    bits[#bits + 1] = "cd=" .. tostring(d.cd)
    local cd = tonumber(d.cd)
    if cd then bits[#bits + 1] = string.format("pace=%.3fs", cd / PACE_GAIN) end
    bits[#bits + 1] = "dmg=" .. tostring(d.dmg and d.dmg.max) .. "@" .. tostring(d.dmg and d.dmg.range)
    bits[#bits + 1] = "mag=" .. tostring(d.mag)
    bits[#bits + 1] = "auto=" .. tostring(d.auto)
    local txt = table.concat(bits, "  ")
    print("[morvix gun] " .. txt)
    showToast(txt)
end

function iconCount()
    local n = 0
    for _ in pairs(iconTbl) do n = n + 1 end
    return n
end

function friendCount()
    local n = 0
    for _ in pairs(friendSet) do n = n + 1 end
    return n
end

function scrapeIcons()
    pcall(function()
        local gui = LP:FindFirstChildOfClass("PlayerGui")
        if not gui then return end
        for _, d in ipairs(gui:GetDescendants()) do
            if d:IsA("ImageLabel") or d:IsA("ImageButton") then
                local img = d.Image
                if type(img) == "string" and #img > 5 then
                    local node = d
                    local id
                    for _ = 1, 4 do
                        if not node then break end
                        id = resolveId(node.Name)
                        if id then break end
                        node = node.Parent
                    end
                    if id and #iconTbl < 400 then iconTbl[id] = img end
                end
            end
        end
    end)
end

local nameAt = 0

function refreshNames()
    if os.clock() - nameAt < 3 then return end
    nameAt = os.clock()
    pcall(function()
        local gui = LP:FindFirstChildOfClass("PlayerGui")
        if not gui then return end
        for _, d in ipairs(gui:GetDescendants()) do
            if d:IsA("TextButton") then
                local id = string.match(d.Name, "^Item_(.+)$")
                if id then
                    local nameLbl = d:FindFirstChild("ItemName", true)
                    local nameTxt = nameLbl and nameLbl:IsA("TextLabel") and nameLbl.Text or nil
                    if nameTxt then
                        local nk = normKey(nameTxt)
                        if nk ~= "" then nameTbl[nk] = id end
                    end
                end
            end
        end
    end)
    scrapeIcons()
end

if type(CFG.IconCache) == "string" and CFG.IconCache ~= "" then
    for pair in string.gmatch(CFG.IconCache, "[^;]+") do
        local k, v = string.match(pair, "^([^=]+)=(.+)$")
        if k and v then iconTbl[k] = v end
    end
end

-- ===== bullet tracer =====
local tracerFolder

function drawTracer(a, b)
    if not tracerFolder or not tracerFolder.Parent then
        tracerFolder = Instance.new("Folder")
        tracerFolder.Name = "MorvixTracers"
        tracerFolder.Parent = workspace
    end
    local d = b - a
    local len = d.Magnitude
    if len < 1 then return end
    local p = Instance.new("Part")
    p.Name = "mvtrace"
    p.Anchored = true
    p.CanCollide = false
    p.CanQuery = false
    p.CanTouch = false
    p.CastShadow = false
    p.Material = Enum.Material.Neon
    p.Color = Color3.fromRGB(255, 32, 32)
    p.Transparency = 0.5
    p.Size = Vector3.new(0.07, 0.07, len)
    p.CFrame = CFrame.lookAt(a + d * 0.5, b)
    p.Parent = tracerFolder
    local life = math.clamp(tonumber(CFG.TracerTime) or 0.22, 0.05, 1)
    TweenService:Create(p, TweenInfo.new(life, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
    task.delay(life + 0.08, function()
        if p and p.Parent then p:Destroy() end
    end)
    dbg.trace = dbg.trace + 1
end

-- ===== trigger =====
local vRel = {}

function noteVirtual()
    vRel[#vRel + 1] = { t = os.clock(), keep = triggerDown }
end

function consumeVirtual()
    local now = os.clock()
    while #vRel > 0 and now - vRel[1].t > 0.05 do table.remove(vRel, 1) end
    local e = table.remove(vRel, 1)
    return e ~= nil and e.keep == true
end

track(UIS.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then triggerDown = true end
    if i.UserInputType == Enum.UserInputType.MouseButton2 then aimedNow = true end
end))

track(UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        if consumeVirtual() then return end
        triggerDown = false
    elseif i.UserInputType == Enum.UserInputType.MouseButton2 then
        aimedNow = false
    end
end))

function click()
    noteVirtual()
    if type(mouse1click) == "function" then
        if pcall(mouse1click) then return true end
    end
    if type(mouse1press) == "function" and type(mouse1release) == "function" then
        local ok = pcall(function()
            mouse1press()
            mouse1release()
        end)
        if ok then return true end
    end
    local ok = pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        local vp = (Cam and Cam.ViewportSize) or Vector2.new(512, 512)
        vu:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.5), Cam)
    end)
    return ok
end

local shotTimes = {}

function rateOk()
    local now = os.clock()
    local n = 0
    for i = #shotTimes, 1, -1 do
        if now - shotTimes[i] > 1 then
            table.remove(shotTimes, i)
        else
            n = n + 1
        end
    end
    local ceiling = tonumber(CFG.MaxRate) or 40
    if CFG.UltraFire then ceiling = math.max(ceiling, tonumber(CFG.UltraHz) or 149) end
    if n >= ceiling then return false end
    shotTimes[#shotTimes + 1] = now
    return true
end

function magNow()
    local ch = LP.Character
    local slot = LP:GetAttribute("RRWeaponSlot") or 1
    local key = "RRMag_" .. tostring(slot)
    return tonumber(LP:GetAttribute(key)) or tonumber(ch and ch:GetAttribute(key))
end

function weaponState()
    local ch = LP.Character
    local tool = ch and ch:FindFirstChildOfClass("Tool")
    local wattr = ch and ch:GetAttribute("Weapon")
    local gun = (tool and tool.Name) or (wattr and tostring(wattr)) or "?"
    local armed = (tool ~= nil) or (wattr ~= nil and wattr ~= "Fists")
    return tool, wattr, gun, armed
end

fireMode = "unknown"

function probePath(origin, pos, inst, carData)
    local tool = weaponState()
    if tool then
        local before = shotCount
        pcall(function() tool:Activate() end)
        task.wait()
        if shotCount ~= before then
            fireMode = "tool"
            return
        end
    end
    local before2 = shotCount
    pcall(click)
    task.wait()
    if shotCount ~= before2 then
        fireMode = "click"
        return
    end
    fireMode = "remote"
end

function dispatch(origin, pos, inst, carData)
    local mode = CFG.FirePath
    if mode == "auto" then
        if fireMode == "unknown" then
            probePath(origin, pos, inst, carData)
        end
        mode = fireMode
    end

    if mode == "tool" then
        local tool = weaponState()
        local before = shotCount
        if tool then pcall(function() tool:Activate() end) end
        for _ = 1, 2 do
            if shotCount ~= before then return true end
            task.wait()
        end
        if Combat then
            pcall(function() Combat:FireServer("shoot", origin, pos, inst, carData) end)
            return true
        end
        return false
    elseif mode == "click" then
        pcall(click)
        return true
    else
        if Combat then
            pcall(function() Combat:FireServer("shoot", origin, pos, inst, carData) end)
            return true
        end
        return false
    end
end

function fire(t)
    if not t then return false end
    local pos, dirPt = shotAim(t)
    if not pos or not dirPt then return false end
    local inst = t.inst
    local origin = shotOrigin(t)
    if not origin then return false end
    local car = targetVeh(t.ch)
    local farNow = CFG.FarSimple and (pos - origin).Magnitude > (tonumber(CFG.FarRange) or 100)
    if CFG.Visible and CFG.FireVisCheck then
        local cands = { pos }
        if inst and inst.Parent then
            cands[#cands + 1] = inst.Position
            cands[#cands + 1] = inst.Position - Vector3.new(0, 0.25, 0)
        end
        local good, goodPos
        for _, cand in ipairs(cands) do
            local vp = quickVis(origin, cand, t.ch, car)
            if vp then
                good = cand
                goodPos = vp
                break
            end
        end
        if not good then
            dbg.vis = dbg.vis + 1
            return false
        end
        pos = good
        if CFG.Snap and not farNow and (goodPos - pos).Magnitude < 2.5 then
            pos = goodPos
            dbg.snapped = dbg.snapped + 1
        end
    end
    if not rateOk() then return false end
    local carData = false
    if car then
        local chassis = car:FindFirstChild("Chassis", true) or car.PrimaryPart
        if chassis then
            local cf = chassis.CFrame
            local dir = dirPt - origin
            if dir.Magnitude > 0.1 then
                carData = { car, cf:PointToObjectSpace(origin), cf:VectorToObjectSpace(dir.Unit) }
            end
        end
    end
    local sendPos = applySpread(origin, pos)
    if CFG.Tracer then pcall(drawTracer, origin, dirPt) end
    dbg.aimPart = inst and inst.Name or "-"
    return dispatch(origin, sendPos, inst, carData)
end

local shotsSent, skipTgt, skipAmmo, skipGun, skipWall = 0, 0, 0, 0, 0

task.spawn(function()
    while not dead do
        refreshTarget()
        task.wait(0.02)
    end
end)

task.spawn(function()
    local inBurst = 0
    while not dead do
        if CFG.BurstOn and isFiring() then
            local _, _, _, armed = weaponState()
            local mag = magNow()
            local t = target
            if not armed then
                skipGun = skipGun + 1
                task.wait(0.05)
            elseif mag and mag <= 0 then
                skipAmmo = skipAmmo + 1
                task.wait(0.05)
            elseif not t then
                skipTgt = skipTgt + 1
                refreshTarget(true)
                task.wait(0.01)
            else
                local d = gunCfg()
                local gcd = d and tonumber(d.cd) or 0
                if type(gcd) ~= "number" then gcd = 0 end

                local gap
                if CFG.UltraFire then
                    gap = 1 / math.max(tonumber(CFG.UltraHz) or 149, 1)
                else
                    if gcd > 0 then
                        gap = gcd / PACE_GAIN
                    else
                        gap = math.clamp(tonumber(CFG.BurstStagger) or 0.025, 0.005, 0.5)
                    end
                    if CFG.HipAssist and not aimedNow and not CFG.AlwaysHead then
                        gap = gap / math.max(tonumber(CFG.HipRate) or 1.4, 1)
                    end
                    local cap = 1 / math.max(tonumber(CFG.MaxRate) or 40, 1)
                    if gap < cap then gap = cap end
                end

                if t.inst and t.inst.Name == "Head" then
                    dbg.head = dbg.head + 1
                else
                    dbg.body = dbg.body + 1
                end
                local ok, res = pcall(fire, t)
                if ok and res then
                    shotsSent = shotsSent + 1
                    inBurst = inBurst + 1
                    if not CFG.UltraFire then
                        local n = math.clamp(math.floor(tonumber(CFG.Burst) or 4), 1, 20)
                        if inBurst >= n then
                            inBurst = 0
                            local be = gcd
                            if be <= 0 then
                                be = math.clamp(tonumber(CFG.BurstEvery) or 0.29, 0, 1)
                            end
                            if be > 0.005 then task.wait(be) end
                        end
                    end
                else
                    skipWall = skipWall + 1
                end
                task.wait(gap)
            end
        else
            inBurst = 0
            task.wait(0.005)
        end
    end
end)

task.spawn(function()
    while not dead do
        pcall(applyCdOverride)
        task.wait(1)
    end
end)

task.spawn(function()
    while not dead do
        task.wait(3)
        local _, _, gun = weaponState()
        local d = gunCfg()
        local cd = d and tonumber(d.cd)
        print(string.format(
            "[morvix] shots=%d hook=%d path=%s/%s af=%s ultra=%s aimed=%s aa=%d icons=%d models=%d friends=%d guns=%d img=%d mdl=%d arm=%d hip=%d lead=%d head=%d body=%d car=%d snap=%d visfail=%d trace=%d launch=%d skipTgt=%d skipMag=%d skipGun=%d skipWall=%d | target=%s | gun=%s cd=%s | aim=%s strict=%d",
            shotsSent, shotCount, tostring(CFG.FirePath), tostring(fireMode), tostring(CFG.AutoFire), tostring(CFG.UltraFire), tostring(aimedNow), dbg.aa, iconCount(), modelCount, friendCount(), dbg.gun, dbg.img, dbg.mdl, dbg.arm, dbg.hip, dbg.led, dbg.head, dbg.body, dbg.car, dbg.snapped, dbg.vis, dbg.trace, dbg.launch, skipTgt, skipAmmo, skipGun, skipWall,
            target and target.p.Name or "none",
            gun, cd and string.format("%.3f", cd) or "-", tostring(dbg.aimPart), dbg.strict))
        dbg.scan = 0; dbg.role = 0; dbg.dead = 0; dbg.rng = 0; dbg.fov = 0; dbg.los = 0; dbg.head = 0; dbg.body = 0; dbg.car = 0; dbg.snapped = 0; dbg.vis = 0; dbg.aa = 0; dbg.led = 0; dbg.hip = 0; dbg.gun = 0; dbg.arm = 0; dbg.img = 0; dbg.mdl = 0; dbg.trace = 0; dbg.launch = 0; skipWall = 0; dbg.strict = 0
    end
end)

task.spawn(function()
    while not dead do
        local ch = LP.Character
        if ch then
            track(ch.ChildAdded:Connect(function(c)
                if c:IsA("Tool") then
                    task.delay(0.5, function()
                        local d, name = gunCfg()
                        rateGun(d, name)
                        pcall(applyCdOverride)
                    end)
                end
            end))
        end
        while not dead and LP.Character == ch do task.wait(0.5) end
        task.wait(0.2)
    end
end)

-- ===== car launch =====
local carBf, carPart, carUntil = nil, nil, 0

function carFind()
    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    if not seat or not seat:IsA("VehicleSeat") then return nil end
    local model = seat:FindFirstAncestorOfClass("Model")
    if not model or model == ch then return nil end
    local chassis
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") and d.Name:lower():find("chassis", 1, true) then
            chassis = d
            break
        end
    end
    if not chassis then
        local best = 0
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") and d ~= seat and d.Mass > best then
                best = d.Mass
                chassis = d
            end
        end
    end
    if not chassis then return nil end
    return chassis, seat
end

track(RunService.Stepped:Connect(function(_, dt)
    if dead then return end
    if not CFG.CarBoost then
        if carBf then carBf.Force = Vector3.zero end
        return
    end
    local chassis, seat = carFind()
    if not chassis then
        if carBf then carBf:Destroy(); carBf = nil; carPart = nil end
        carUntil = 0
        return
    end
    if carPart ~= chassis then
        if carBf then carBf:Destroy() end
        local bf = Instance.new("BodyForce")
        bf.Name = "MorvixLaunch"
        bf.Force = Vector3.zero
        bf.Parent = chassis
        carBf = bf
        carPart = chassis
    end
    local v = chassis.AssemblyLinearVelocity
    local sp = Vector3.new(v.X, 0, v.Z).Magnitude
    local now = os.clock()
    local throttle = UIS:IsKeyDown(Enum.KeyCode.W) or UIS:IsKeyDown(Enum.KeyCode.Up)

    if carUntil == 0 and sp <= 2 and throttle then
        carUntil = now + math.clamp(tonumber(CFG.CarBoostTime) or 0.9, 0.2, 5)
        dbg.launch = dbg.launch + 1
    end
    if carUntil > 0 and now > carUntil then carUntil = 0 end

    local pushing = false
    if carUntil > 0 and throttle then
        local dir = chassis.CFrame.LookVector
        dir = Vector3.new(dir.X, 0, dir.Z)
        if dir.Magnitude > 0.01 then
            local mass = math.max(chassis.AssemblyMass, 1)
            local scale = math.clamp(tonumber(CFG.CarBoostScale) or 0.8, 0.1, 2)
            local force = math.min(mass * 110 * scale, 2000000)
            carBf.Force = dir.Unit * force
            pushing = true
            pcall(function()
                seat.Throttle = 1
                seat.ThrottleFloat = 1
            end)
        end
    end
    if not pushing then carBf.Force = Vector3.zero end
end))

local espGui, silentRing, fovDot, aimDot
do
    espGui = Instance.new("ScreenGui")
    espGui.Name = "morvix_esp"
    espGui.ResetOnSpawn = false
    espGui.IgnoreGuiInset = true
    espGui.DisplayOrder = 40
    local okg = pcall(function() espGui.Parent = game:GetService("CoreGui") end)
    if not okg or not espGui.Parent then espGui.Parent = LP:WaitForChild("PlayerGui") end

    silentRing = Instance.new("Frame")
    silentRing.AnchorPoint = Vector2.new(0.5, 0.5)
    silentRing.Position = UDim2.fromScale(0.5, 0.5)
    silentRing.BackgroundTransparency = 1
    silentRing.BorderSizePixel = 0
    silentRing.ZIndex = 29
    silentRing.Parent = espGui
    local src = Instance.new("UICorner")
    src.CornerRadius = UDim.new(0.5, 0)
    src.Parent = silentRing
    local silentStroke = Instance.new("UIStroke")
    silentStroke.Thickness = 1.6
    silentStroke.Color = ACCENT
    silentStroke.Transparency = 0.2
    silentStroke.Parent = silentRing

    fovDot = Instance.new("Frame")
    fovDot.AnchorPoint = Vector2.new(0.5, 0.5)
    fovDot.Position = UDim2.fromScale(0.5, 0.5)
    fovDot.Size = UDim2.fromOffset(4, 4)
    fovDot.BackgroundColor3 = ACCENT
    fovDot.BorderSizePixel = 0
    fovDot.ZIndex = 31
    fovDot.Parent = espGui
    local fdc = Instance.new("UICorner")
    fdc.CornerRadius = UDim.new(1, 0)
    fdc.Parent = fovDot

    aimDot = Instance.new("Frame")
    aimDot.AnchorPoint = Vector2.new(0.5, 0.5)
    aimDot.Size = UDim2.fromOffset(6, 6)
    aimDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    aimDot.BorderSizePixel = 0
    aimDot.ZIndex = 32
    aimDot.Visible = false
    aimDot.Parent = espGui
    local adc = Instance.new("UICorner")
    adc.CornerRadius = UDim.new(1, 0)
    adc.Parent = aimDot
    local ads = Instance.new("UIStroke")
    ads.Thickness = 1.2
    ads.Color = ACCENT
    ads.Parent = aimDot
end

local BONES = {
    { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
    { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
    { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" }, { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
}

local ARMOR_WORDS = { "armor", "armour", "vest", "kevlar", "plate", "ballistic" }
local ARMOR_ATTRS = { "RRArmor", "Armor", "RRArmorHP", "ArmorHP", "RRArmorValue", "ArmorValue", "PlateHP", "RRPlate", "Plate" }
local GUN_ATTRS = { "Weapon", "RRWeapon", "RRWeaponName", "EquippedWeapon", "Gun", "RRGun", "CurrentWeapon" }

function findArmorNamed(ch)
    if not ch then return nil end
    for _, d in ipairs(ch:GetDescendants()) do
        if d:IsA("Accessory") or d:IsA("Model") or d:IsA("BasePart") then
            local n = string.lower(d.Name)
            for _, w in ipairs(ARMOR_WORDS) do
                if string.find(n, w, 1, true) then return d end
            end
        end
    end
    return nil
end

function firstAccessory(ch)
    if not ch then return nil end
    for _, d in ipairs(ch:GetChildren()) do
        if d:IsA("Accessory") then return d end
    end
    return nil
end

function armorOf(p, ch)
    local named = findArmorNamed(ch)
    local val = 0
    local function probe(inst)
        if not inst then return end
        for _, a in ipairs(ARMOR_ATTRS) do
            local v = tonumber(inst:GetAttribute(a))
            if v and v > val then val = v end
        end
    end
    probe(p)
    probe(ch)
    if named then
        probe(named)
        if named:IsA("Model") or named:IsA("Accessory") then
            for _, d in ipairs(named:GetDescendants()) do probe(d) end
        end
    end
    local has = (named ~= nil) or val > 0
    local obj = named
    if not obj and val > 0 then obj = firstAccessory(ch) end
    return obj, val, has
end

function gunOf(ch, p)
    if not ch then return nil, nil end
    local tool = ch:FindFirstChildOfClass("Tool")
    if tool then return tool, tool.Name end
    for _, d in ipairs(ch:GetDescendants()) do
        if d:IsA("Model") or d:IsA("Tool") then
            if resolveId(d.Name) then return d, d.Name end
        end
    end
    for _, holder in ipairs({ ch, p }) do
        for _, a in ipairs(GUN_ATTRS) do
            local v = holder:GetAttribute(a)
            if type(v) == "string" and v ~= "" and string.lower(v) ~= "fists" then
                return nil, v
            end
        end
    end
    return nil, nil
end

function gunIcon(name)
    local id = resolveId(name)
    if id and iconTbl[id] then return iconTbl[id] end
    if type(name) == "string" and iconTbl[string.lower(name)] then return iconTbl[string.lower(name)] end
    return nil
end

function bbox(obj)
    if obj:IsA("BasePart") then return obj.CFrame, obj.Size end
    local ok, cf, sz = pcall(function() return obj:GetBoundingBox() end)
    if ok and cf and sz then return cf, sz end
    return nil, nil
end

function renderModel(vp, obj)
    for _, c in ipairs(vp:GetChildren()) do
        if c:IsA("Model") or c:IsA("BasePart") then c:Destroy() end
    end
    if not obj or not obj.Parent then return false end
    local cf, size = bbox(obj)
    if not cf then return false end
    local cam = vp.CurrentCamera
    if not cam then return false end
    local holder = Instance.new("Model")
    holder.Parent = vp
    local function add(d)
        if not d:IsA("BasePart") then return end
        local c = d:Clone()
        c.Anchored = true
        c.CanCollide = false
        c.CFrame = cf:ToObjectSpace(d.CFrame)
        c.Parent = holder
    end
    if obj:IsA("BasePart") then
        add(obj)
    else
        for _, d in ipairs(obj:GetDescendants()) do add(d) end
    end
    if #holder:GetChildren() == 0 then return false end
    local radius = math.max(size.Magnitude, 0.6) * 0.85
    local dir = Vector3.new(0.6, 0.45, 1).Unit
    cam.CFrame = CFrame.lookAt(dir * radius, Vector3.zero)
    cam.FieldOfView = 45
    return true
end

function loadoutOf(p)
    local ch = p.Character
    if not ch then return nil, nil, nil, 0, false end
    local gunModel, gunName = gunOf(ch, p)
    local armor, ar, has = armorOf(p, ch)
    return gunModel, gunName, armor, ar, has
end

local boxes = {}

function dropBox(p)
    local b = boxes[p]
    if b then
        pcall(function() b.name:Destroy() end)
        pcall(function() b.info:Destroy() end)
        pcall(function() b.gunImg:Destroy() end)
        pcall(function() b.gunVp:Destroy() end)
        pcall(function() b.fist:Destroy() end)
        pcall(function() b.gunLbl:Destroy() end)
        pcall(function() b.armVp:Destroy() end)
        pcall(function() b.armLbl:Destroy() end)
        for i = 1, #b.bones do pcall(function() b.bones[i]:Destroy() end) end
        boxes[p] = nil
    end
end

function hideBox(p)
    local b = boxes[p]
    if not b then return end
    b.name.Visible = false
    b.info.Visible = false
    b.gunImg.Visible = false
    b.gunVp.Visible = false
    b.fist.Visible = false
    b.gunLbl.Visible = false
    b.armVp.Visible = false
    b.armLbl.Visible = false
    for i = 1, #b.bones do b.bones[i].Visible = false end
end

function newBox()
    local nm = Instance.new("TextLabel")
    nm.BackgroundTransparency = 1
    nm.Font = Enum.Font.GothamBlack
    nm.TextSize = 13
    nm.TextStrokeTransparency = 0.3
    nm.TextColor3 = Color3.new(1, 1, 1)
    nm.Parent = espGui
    local info = Instance.new("TextLabel")
    info.BackgroundTransparency = 1
    info.Font = Enum.Font.GothamBold
    info.TextSize = 11
    info.TextStrokeTransparency = 0.4
    info.TextColor3 = Color3.fromRGB(210, 210, 220)
    info.Parent = espGui

    local gunImg = Instance.new("ImageLabel")
    gunImg.Size = UDim2.fromOffset(44, 28)
    gunImg.BackgroundTransparency = 1
    gunImg.BorderSizePixel = 0
    gunImg.ScaleType = Enum.ScaleType.Fit
    gunImg.ZIndex = 5
    gunImg.Visible = false
    gunImg.Parent = espGui

    local gunVp = Instance.new("ViewportFrame")
    gunVp.Size = UDim2.fromOffset(44, 28)
    gunVp.BackgroundTransparency = 1
    gunVp.BorderSizePixel = 0
    gunVp.ZIndex = 5
    gunVp.Visible = false
    gunVp.Parent = espGui
    local gunCam = Instance.new("Camera")
    gunCam.Parent = gunVp
    gunVp.CurrentCamera = gunCam

    local fist = Instance.new("TextLabel")
    fist.Size = UDim2.fromOffset(44, 28)
    fist.BackgroundTransparency = 1
    fist.Font = Enum.Font.GothamBlack
    fist.TextSize = 18
    fist.Text = "✊"
    fist.TextColor3 = Color3.fromRGB(225, 225, 232)
    fist.TextStrokeTransparency = 0.4
    fist.ZIndex = 5
    fist.Visible = false
    fist.Parent = espGui

    local gunLbl = Instance.new("TextLabel")
    gunLbl.Size = UDim2.fromOffset(70, 28)
    gunLbl.BackgroundTransparency = 1
    gunLbl.Font = Enum.Font.GothamBold
    gunLbl.TextSize = 10
    gunLbl.TextStrokeTransparency = 0.4
    gunLbl.TextColor3 = GOLD
    gunLbl.TextXAlignment = Enum.TextXAlignment.Left
    gunLbl.TextYAlignment = Enum.TextYAlignment.Center
    gunLbl.TextWrapped = true
    gunLbl.ZIndex = 5
    gunLbl.Visible = false
    gunLbl.Parent = espGui

    local armVp = Instance.new("ViewportFrame")
    armVp.Size = UDim2.fromOffset(22, 28)
    armVp.BackgroundTransparency = 1
    armVp.BorderSizePixel = 0
    armVp.ZIndex = 5
    armVp.Visible = false
    armVp.Parent = espGui
    local armCam = Instance.new("Camera")
    armCam.Parent = armVp
    armVp.CurrentCamera = armCam

    local armLbl = Instance.new("TextLabel")
    armLbl.Size = UDim2.fromOffset(42, 28)
    armLbl.BackgroundTransparency = 1
    armLbl.Font = Enum.Font.GothamBlack
    armLbl.TextSize = 10
    armLbl.TextStrokeTransparency = 0.4
    armLbl.TextColor3 = BLUE
    armLbl.TextXAlignment = Enum.TextXAlignment.Left
    armLbl.TextYAlignment = Enum.TextYAlignment.Center
    armLbl.TextWrapped = true
    armLbl.ZIndex = 5
    armLbl.Visible = false
    armLbl.Parent = espGui

    local bones = {}
    for i = 1, #BONES do
        local ln = Instance.new("Frame")
        ln.AnchorPoint = Vector2.new(0.5, 0.5)
        ln.Size = UDim2.fromOffset(0, 2)
        ln.BackgroundColor3 = Color3.new(1, 1, 1)
        ln.BorderSizePixel = 0
        ln.Visible = false
        ln.ZIndex = 6
        ln.Parent = espGui
        bones[i] = ln
    end
    return {
        name = nm, info = info, bones = bones,
        gunImg = gunImg, gunVp = gunVp, fist = fist, gunLbl = gunLbl, armVp = armVp, armLbl = armLbl,
        loKey = "", loAt = 0,
    }
end

function drawBones(b, ch, col)
    for i = 1, #BONES do
        local ln = b.bones[i]
        local pair = BONES[i]
        local a = ch:FindFirstChild(pair[1])
        local c = ch:FindFirstChild(pair[2])
        if a and c and a:IsA("BasePart") and c:IsA("BasePart") then
            local pa = Cam:WorldToViewportPoint(a.Position)
            local pb = Cam:WorldToViewportPoint(c.Position)
            if pa.Z > 0 and pb.Z > 0 then
                local dx, dy = pb.X - pa.X, pb.Y - pa.Y
                local len = math.sqrt(dx * dx + dy * dy)
                if len > 1 then
                    ln.Position = UDim2.fromOffset(math.floor((pa.X + pb.X) * 0.5), math.floor((pa.Y + pb.Y) * 0.5))
                    ln.Size = UDim2.fromOffset(math.floor(len), 2)
                    ln.Rotation = math.deg(math.atan2(dx, dy)) - 90
                    ln.BackgroundColor3 = col
                    ln.Visible = true
                else
                    ln.Visible = false
                end
            else
                ln.Visible = false
            end
        else
            ln.Visible = false
        end
    end
end

function renderEsp()
    if not Cam then Cam = workspace.CurrentCamera end
    if not CFG.Esp then
        for p in pairs(boxes) do dropBox(p) end
        aimDot.Visible = false
        return
    end
    refreshNames()
    local seen = {}
    local er = effRange()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            local ch = p.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local head = ch and ch:FindFirstChild("Head")
            if hum and hrp and head and hum.Health > 0 then
                local dist = (Cam.CFrame.Position - hrp.Position).Magnitude
                local top = Cam:WorldToViewportPoint(head.Position + Vector3.new(0, head.Size.Y * 0.5, 0))
                local bot = Cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 2.7, 0))
                if top.Z > 0 and bot.Z > 0 then
                    local cx = (top.X + bot.X) * 0.5
                    local b = boxes[p]
                    if not b then
                        b = newBox()
                        boxes[p] = b
                    end
                    seen[p] = true
                    local down = knocked(ch, hum)
                    local friend = isFriend(p)
                    local col = roleColor(p)
                    if friend then col = GREEN end
                    if down then col = col:Lerp(Color3.new(0, 0, 0), 0.5) end
                    if CFG.Skeleton then drawBones(b, ch, col)
                    else
                        for i = 1, #b.bones do b.bones[i].Visible = false end
                    end
                    b.name.Position = UDim2.fromOffset(math.floor(cx - 100), math.floor(top.Y) - 16)
                    b.name.Size = UDim2.fromOffset(200, 15)
                    b.name.Text = CFG.Names and p.Name or ""
                    b.name.TextColor3 = col
                    b.name.TextXAlignment = Enum.TextXAlignment.Center
                    local bits = {}
                    if friend then bits[#bits + 1] = "FR" end
                    if CFG.TeamLabel then bits[#bits + 1] = down and "DOWN" or roleTag(p) end
                    if CFG.Health then bits[#bits + 1] = string.format("%d HP", math.floor(hum.Health)) end
                    if CFG.Distance then
                        bits[#bits + 1] = string.format("%dM%s", math.floor(dist), dist > er and "!" or "")
                    end
                    b.info.Position = UDim2.fromOffset(math.floor(cx - 100), math.floor(bot.Y) + 2)
                    b.info.Size = UDim2.fromOffset(200, 13)
                    b.info.Text = table.concat(bits, "  ")
                    b.info.TextColor3 = dist > er and Color3.fromRGB(150, 150, 160) or col
                    b.info.TextXAlignment = Enum.TextXAlignment.Center
                    b.name.Visible = CFG.Names
                    b.info.Visible = #bits > 0

                    if CFG.Loadout then
                        local gunModel, gunName, armor, ar, hasArmor = loadoutOf(p)
                        if gunName then dbg.gun = dbg.gun + 1 end
                        if hasArmor then dbg.arm = dbg.arm + 1 end
                        local key = tostring(gunName) .. "|" .. tostring(armor and armor:GetFullName() or "-") .. "|" .. tostring(ar) .. "|" .. tostring(hasArmor)
                        if key ~= b.loKey or os.clock() - b.loAt > 0.5 then
                            b.loKey = key
                            b.loAt = os.clock()
                            local img = gunIcon(gunName)
                            local id = resolveId(gunName)
                            local model = gunModel or (id and modelCache[id])
                            if img then
                                b.gunImg.Image = img
                                b.gunImg.Visible = true
                                b.gunVp.Visible = false
                                b.fist.Visible = false
                                dbg.img = dbg.img + 1
                            elseif model then
                                b.gunImg.Visible = false
                                b.fist.Visible = false
                                local okRender = renderModel(b.gunVp, model)
                                b.gunVp.Visible = okRender
                                if okRender then dbg.mdl = dbg.mdl + 1 end
                            elseif gunName then
                                b.gunImg.Visible = false
                                b.gunVp.Visible = false
                                b.fist.Visible = false
                            else
                                b.gunImg.Visible = false
                                b.gunVp.Visible = false
                                b.fist.Text = "✊"
                                b.fist.TextColor3 = Color3.fromRGB(225, 225, 232)
                                b.fist.Visible = true
                            end
                            b.gunLbl.Text = gunName and string.upper(string.sub(gunName, 1, 16)) or "FISTS"
                            b.gunLbl.TextColor3 = gunName and GOLD or TEXT_DIM
                            if hasArmor then
                                b.armVp.Visible = renderModel(b.armVp, armor)
                                b.armLbl.Text = ar > 0 and ("AR " .. math.floor(ar)) or "ARMOR"
                                b.armLbl.Visible = true
                            else
                                b.armVp.Visible = false
                                b.armLbl.Visible = false
                            end
                        end
                        local loY = math.floor(top.Y) - 48
                        b.gunImg.Position = UDim2.fromOffset(math.floor(cx - 96), loY)
                        b.gunVp.Position = UDim2.fromOffset(math.floor(cx - 96), loY)
                        b.fist.Position = UDim2.fromOffset(math.floor(cx - 96), loY)
                        b.gunLbl.Position = UDim2.fromOffset(math.floor(cx - 50), loY)
                        b.armVp.Position = UDim2.fromOffset(math.floor(cx + 24), loY)
                        b.armLbl.Position = UDim2.fromOffset(math.floor(cx + 48), loY)
                        b.gunLbl.Visible = true
                    else
                        b.gunImg.Visible = false
                        b.gunVp.Visible = false
                        b.fist.Visible = false
                        b.gunLbl.Visible = false
                        b.armVp.Visible = false
                        b.armLbl.Visible = false
                    end
                end
            end
        end
    end
    for p, b in pairs(boxes) do
        if not seen[p] then
            hideBox(p)
            if not p.Parent then dropBox(p) end
        end
    end
    if CFG.AimDot and target and target.pos then
        local ap = shotAim(target)
        if ap then
            local sp, on = Cam:WorldToViewportPoint(ap)
            if on and sp.Z > 0 then
                aimDot.Position = UDim2.fromOffset(math.floor(sp.X), math.floor(sp.Y))
                aimDot.Visible = true
            else
                aimDot.Visible = false
            end
        else
            aimDot.Visible = false
        end
    else
        aimDot.Visible = false
    end
end

local compNames = {}

function parseCompNames()
    compNames = {}
    for raw in string.gmatch(tostring(CFG.CompNames or ""), "[^,]+") do
        local n = string.lower(raw):gsub("^%s+", ""):gsub("%s+$", "")
        if n ~= "" then compNames[n] = true end
    end
    if not next(compNames) then compNames["p00411"] = true end
end
parseCompNames()

function isComp(part)
    if not part:IsA("BasePart") or not part.Parent then return false end
    local n = string.lower(part.Name)
    if compNames[n] then return true end
    for w in pairs(compNames) do
        if #w > 2 and string.find(n, w, 1, true) then return true end
    end
    return false
end

local compParts, compObjs, compScanAt = {}, {}, 0

function scanComps()
    compParts = {}
    local lm = workspace:FindFirstChild("LootyMap")
    local lots = lm and lm:FindFirstChild("Lots")
    local root = lots or workspace
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("BasePart") and isComp(d) then compParts[#compParts + 1] = d end
    end
end

function drawComps()
    if not CFG.CompESP then
        for _, o in pairs(compObjs) do o.f.Visible = false end
        return
    end
    if not Cam then return end
    local now = os.clock()
    if now - compScanAt > 4 then
        compScanAt = now
        scanComps()
    end
    local camPos = Cam.CFrame.Position
    local keep = {}
    for _, part in ipairs(compParts) do
        if part.Parent then
            local d = (part.Position - camPos).Magnitude
            if d <= CFG.CompDist then
                local sp, on = Cam:WorldToViewportPoint(part.Position)
                if on and sp.Z > 0 then
                    local o = compObjs[part]
                    if not o then
                        local f = Instance.new("Frame")
                        f.Size = UDim2.fromOffset(34, 42)
                        f.AnchorPoint = Vector2.new(0.5, 0.5)
                        f.BackgroundTransparency = 1
                        f.BorderSizePixel = 0
                        f.ZIndex = 5
                        f.Parent = espGui
                        local icon = Instance.new("TextLabel")
                        icon.Size = UDim2.new(1, 0, 0, 28)
                        icon.BackgroundTransparency = 1
                        icon.Font = Enum.Font.GothamBold
                        icon.TextSize = 24
                        icon.TextColor3 = Color3.fromRGB(255, 255, 255)
                        icon.TextStrokeTransparency = 0.3
                        icon.TextStrokeColor3 = Color3.fromRGB(90, 10, 10)
                        icon.Text = "💻"
                        icon.ZIndex = 6
                        icon.Parent = f
                        local l = Instance.new("TextLabel")
                        l.Size = UDim2.new(1, 0, 0, 12)
                        l.Position = UDim2.fromOffset(0, 28)
                        l.BackgroundTransparency = 1
                        l.Font = Enum.Font.GothamBold
                        l.TextSize = 10
                        l.TextColor3 = Color3.fromRGB(255, 140, 140)
                        l.TextStrokeTransparency = 0.4
                        l.Text = "0M"
                        l.ZIndex = 6
                        l.Parent = f
                        o = { f = f, l = l }
                        compObjs[part] = o
                    end
                    o.f.Position = UDim2.fromOffset(math.floor(sp.X), math.floor(sp.Y))
                    o.l.Text = math.floor(d) .. "M"
                    o.f.Visible = true
                    keep[part] = true
                end
            end
        end
    end
    for part, o in pairs(compObjs) do
        if not keep[part] then
            if part.Parent then
                o.f.Visible = false
            else
                pcall(function() o.f:Destroy() end)
                compObjs[part] = nil
            end
        end
    end
end

track(RunService.RenderStepped:Connect(function()
    if dead then return end
    if not Cam then Cam = workspace.CurrentCamera end
    pcall(renderEsp)
    pcall(drawComps)
    silentRing.Visible = CFG.SilentCircle and CFG.Silent
    fovDot.Visible = CFG.SilentCircle and CFG.Silent
    silentRing.Size = UDim2.fromOffset(math.floor(CFG.SilentFov * 2), math.floor(CFG.SilentFov * 2))
end))

-- ===== potato graphics =====
local potatoSaved = nil

function potatoOn()
    if potatoSaved then return end
    potatoSaved = { parts = {}, effects = {}, decals = {}, light = {}, water = {}, quality = nil }
    pcall(function()
        potatoSaved.quality = settings().Rendering.QualityLevel
        settings().Rendering.QualityLevel = 1
    end)
    pcall(function()
        potatoSaved.light.GlobalShadows = Lighting.GlobalShadows
        Lighting.GlobalShadows = false
    end)
    pcall(function()
        potatoSaved.light.Outlines = Lighting.Outlines
        Lighting.Outlines = false
    end)
    pcall(function()
        local at = Lighting:FindFirstChildOfClass("Atmosphere")
        if at then
            potatoSaved.atmo = { Density = at.Density, Haze = at.Haze }
            at.Density = 0
            at.Haze = 0
        end
    end)
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("PostEffect") and e.Enabled then
            potatoSaved.effects[e] = true
            e.Enabled = false
        end
    end
    pcall(function()
        potatoSaved.water = { workspace.Terrain.WaterWaveSize, workspace.Terrain.WaterWaveSpeed }
        workspace.Terrain.WaterWaveSize = 0
        workspace.Terrain.WaterWaveSpeed = 0
    end)
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("BasePart") then
            if d.CastShadow then
                potatoSaved.parts[d] = true
                d.CastShadow = false
            end
        elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam")
            or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
            if d.Enabled then
                potatoSaved.effects[d] = true
                d.Enabled = false
            end
        elseif d:IsA("Decal") or d:IsA("Texture") then
            if d.Transparency < 1 then
                potatoSaved.decals[d] = d.Transparency
                d.Transparency = 1
            end
        end
    end
end

function potatoOff()
    if not potatoSaved then return end
    pcall(function() settings().Rendering.QualityLevel = potatoSaved.quality or 8 end)
    if potatoSaved.light.GlobalShadows ~= nil then
        pcall(function() Lighting.GlobalShadows = potatoSaved.light.GlobalShadows end)
    end
    if potatoSaved.light.Outlines ~= nil then
        pcall(function() Lighting.Outlines = potatoSaved.light.Outlines end)
    end
    if potatoSaved.atmo then
        local at = Lighting:FindFirstChildOfClass("Atmosphere")
        if at then
            pcall(function()
                at.Density = potatoSaved.atmo.Density
                at.Haze = potatoSaved.atmo.Haze
            end)
        end
    end
    for inst, v in pairs(potatoSaved.effects) do pcall(function() inst.Enabled = v end) end
    for d in pairs(potatoSaved.parts) do pcall(function() d.CastShadow = true end) end
    for d, t in pairs(potatoSaved.decals) do pcall(function() d.Transparency = t end) end
    if #potatoSaved.water == 2 then
        pcall(function()
            workspace.Terrain.WaterWaveSize = potatoSaved.water[1]
            workspace.Terrain.WaterWaveSpeed = potatoSaved.water[2]
        end)
    end
    potatoSaved = nil
end

-- ===== menu =====
local MENU_FULL = UDim2.fromOffset(624, 424)
local MENU_MIN = UDim2.fromOffset(624, 54)
local menuGui, menu, uiScale, head, accentBar, brand, brandLink, minBtn, side, body
local resetBtnPos
do
    menuGui = Instance.new("ScreenGui")
    menuGui.Name = "morvix scripts"
    menuGui.ResetOnSpawn = false
    menuGui.IgnoreGuiInset = true
    menuGui.DisplayOrder = 50
    local okm = pcall(function() menuGui.Parent = game:GetService("CoreGui") end)
    if not okm or not menuGui.Parent then menuGui.Parent = LP:WaitForChild("PlayerGui") end

    menu = Instance.new("Frame")
    menu.AnchorPoint = Vector2.new(0.5, 0.5)
    menu.Position = UDim2.fromScale(0.5, 0.5)
    menu.Size = MENU_FULL
    menu.BackgroundColor3 = BG
    menu.BorderSizePixel = 0
    menu.Active = true
    menu.ClipsDescendants = true
    menu.Parent = menuGui
    local mc = Instance.new("UICorner")
    mc.CornerRadius = UDim.new(0, 16)
    mc.Parent = menu
    local ms = Instance.new("UIStroke")
    ms.Thickness = 1.2
    ms.Color = ACCENT
    ms.Transparency = 0.35
    ms.Parent = menu

    uiScale = Instance.new("UIScale")
    uiScale.Scale = 1
    uiScale.Parent = menu

    head = Instance.new("Frame")
    head.Size = UDim2.new(1, 0, 0, 54)
    head.BackgroundColor3 = PANEL
    head.BorderSizePixel = 0
    head.Active = true
    head.Parent = menu

    accentBar = Instance.new("Frame")
    accentBar.Size = UDim2.fromOffset(4, 24)
    accentBar.Position = UDim2.fromOffset(18, 15)
    accentBar.BackgroundColor3 = ACCENT
    accentBar.BorderSizePixel = 0
    accentBar.Parent = head
    local abc = Instance.new("UICorner")
    abc.CornerRadius = UDim.new(1, 0)
    abc.Parent = accentBar

    brand = Instance.new("TextLabel")
    brand.Size = UDim2.fromOffset(220, 24)
    brand.Position = UDim2.fromOffset(30, 14)
    brand.BackgroundTransparency = 1
    brand.Font = Enum.Font.GothamBlack
    brand.TextSize = 18
    brand.Text = "MORVIX"
    brand.TextColor3 = ACCENT
    brand.TextXAlignment = Enum.TextXAlignment.Left
    brand.Parent = head

    brandLink = Instance.new("TextLabel")
    brandLink.AnchorPoint = Vector2.new(1, 0.5)
    brandLink.Position = UDim2.new(1, -58, 0.5, 0)
    brandLink.Size = UDim2.fromOffset(150, 18)
    brandLink.BackgroundTransparency = 1
    brandLink.Font = Enum.Font.GothamBold
    brandLink.TextSize = 12
    brandLink.Text = "t.me/morvixscripts"
    brandLink.TextColor3 = ACCENT
    brandLink.TextXAlignment = Enum.TextXAlignment.Right
    brandLink.Parent = head

    minBtn = Instance.new("TextButton")
    minBtn.AnchorPoint = Vector2.new(1, 0.5)
    minBtn.Position = UDim2.new(1, -16, 0.5, 0)
    minBtn.Size = UDim2.fromOffset(28, 28)
    minBtn.BackgroundColor3 = PANEL_HI
    minBtn.Font = Enum.Font.GothamBlack
    minBtn.TextSize = 15
    minBtn.TextColor3 = WHITE
    minBtn.Text = "–"
    minBtn.AutoButtonColor = false
    minBtn.Parent = head
    local minc = Instance.new("UICorner")
    minc.CornerRadius = UDim.new(0, 8)
    minc.Parent = minBtn

    side = Instance.new("Frame")
    side.Size = UDim2.new(0, 128, 1, -70)
    side.Position = UDim2.fromOffset(12, 62)
    side.BackgroundColor3 = PANEL
    side.BorderSizePixel = 0
    side.Parent = menu
    local sc = Instance.new("UICorner")
    sc.CornerRadius = UDim.new(0, 12)
    sc.Parent = side
    local sp = Instance.new("UIPadding")
    sp.PaddingTop = UDim.new(0, 8)
    sp.PaddingLeft = UDim.new(0, 8)
    sp.PaddingRight = UDim.new(0, 8)
    sp.Parent = side

    local sideList = Instance.new("UIListLayout")
    sideList.Padding = UDim.new(0, 3)
    sideList.SortOrder = Enum.SortOrder.LayoutOrder
    sideList.Parent = side

    body = Instance.new("Frame")
    body.Size = UDim2.new(1, -158, 1, -70)
    body.Position = UDim2.fromOffset(148, 62)
    body.BackgroundTransparency = 1
    body.Parent = menu
end

local pages = {}
local pageY = {}
local tabBtns = {}
local painters = {}
local tabCount = 0
local rebuildFriends

function repaintAll()
    for _, f in ipairs(painters) do pcall(f) end
end

function desc(pg, text, indent)
    local yy = pageY[pg] or 0
    local ind = indent or 10
    local lines = math.max(1, math.ceil(#text / 74))
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -ind - 10, 0, lines * 12 + 2)
    l.Position = UDim2.fromOffset(ind, yy)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.TextWrapped = true
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Top
    l.TextColor3 = DESC
    l.Text = text
    l.Parent = pg
    pageY[pg] = yy + lines * 12 + 4
end

function makePage(id)
    local s = Instance.new("ScrollingFrame")
    s.Size = UDim2.fromScale(1, 1)
    s.BackgroundTransparency = 1
    s.BorderSizePixel = 0
    s.ScrollBarThickness = 2
    s.ScrollBarImageColor3 = ACCENT_DIM
    s.ScrollBarImageTransparency = 0.3
    s.AutomaticCanvasSize = Enum.AutomaticSize.Y
    s.CanvasSize = UDim2.new()
    s.Visible = false
    s.Parent = body
    pages[id] = s
    pageY[id] = 0
    return s
end

function showTab(id)
    for k, p in pairs(pages) do p.Visible = (k == id) end
    for k, b in pairs(tabBtns) do
        local on = (k == id)
        b.BackgroundColor3 = on and PANEL_HI or PANEL
        b.TextColor3 = on and ACCENT or TEXT_DIM
    end
    if id == "friends" and rebuildFriends then rebuildFriends() end
end

function row(pg, text, key, d)
    local yy = pageY[pg] or 0
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 28)
    b.Position = UDim2.fromOffset(0, yy)
    b.BackgroundColor3 = PANEL
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = pg
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -54, 1, 0)
    t.Position = UDim2.fromOffset(10, 0)
    t.BackgroundTransparency = 1
    t.Text = string.upper(text)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextColor3 = WHITE
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = b
    local box = Instance.new("Frame")
    box.Size = UDim2.fromOffset(30, 16)
    box.AnchorPoint = Vector2.new(1, 0.5)
    box.Position = UDim2.new(1, -10, 0.5, 0)
    box.BackgroundColor3 = PANEL_HI
    box.Parent = b
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(1, 0)
    bc.Parent = box
    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(12, 12)
    knob.Position = UDim2.fromOffset(2, 2)
    knob.BackgroundColor3 = Color3.fromRGB(90, 90, 100)
    knob.Parent = box
    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(1, 0)
    kc.Parent = knob
    local function paint(anim)
        local on = CFG[key] and true or false
        local bgGoal = on and ACCENT or PANEL_HI
        local posGoal = on and UDim2.fromOffset(16, 2) or UDim2.fromOffset(2, 2)
        local knobGoal = on and Color3.new(1, 1, 1) or Color3.fromRGB(90, 90, 100)
        if anim then
            TweenService:Create(box, TweenInfo.new(0.12), { BackgroundColor3 = bgGoal }):Play()
            TweenService:Create(knob, TweenInfo.new(0.12), { Position = posGoal, BackgroundColor3 = knobGoal }):Play()
        else
            box.BackgroundColor3 = bgGoal
            knob.Position = posGoal
            knob.BackgroundColor3 = knobGoal
        end
    end
    paint(false)
    painters[#painters + 1] = function() paint(false) end
    b.MouseButton1Click:Connect(function()
        CFG[key] = not CFG[key]
        paint(true)
        if key == "CdOverride" then pcall(applyCdOverride) end
    end)
    pageY[pg] = yy + 31
    if d then desc(pg, d, 10) end
end

function slider(pg, text, key, mn, mx, dec, d)
    local yy = pageY[pg] or 0
    local dd = dec or 0
    local rowf = Instance.new("Frame")
    rowf.Size = UDim2.new(1, 0, 0, 36)
    rowf.Position = UDim2.fromOffset(0, yy)
    rowf.BackgroundColor3 = PANEL
    rowf.Parent = pg
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = rowf
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -70, 0, 14)
    t.Position = UDim2.fromOffset(10, 3)
    t.BackgroundTransparency = 1
    t.Text = string.upper(text)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextColor3 = WHITE
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = rowf
    local val = Instance.new("TextLabel")
    val.AnchorPoint = Vector2.new(1, 0)
    val.Size = UDim2.fromOffset(54, 14)
    val.Position = UDim2.new(1, -10, 0, 3)
    val.BackgroundTransparency = 1
    val.Font = Enum.Font.GothamBold
    val.TextSize = 10
    val.TextColor3 = ACCENT
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = rowf
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 4)
    bar.Position = UDim2.fromOffset(10, 24)
    bar.BackgroundColor3 = PANEL_HI
    bar.Parent = rowf
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(1, 0)
    bc.Parent = bar
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = WHITE
    fill.Parent = bar
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(1, 0)
    fc.Parent = fill
    local knob = Instance.new("Frame")
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Size = UDim2.fromOffset(9, 9)
    knob.Position = UDim2.fromScale(0, 0.5)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.Parent = bar
    local knc = Instance.new("UICorner")
    knc.CornerRadius = UDim.new(1, 0)
    knc.Parent = knob
    local function paint()
        local v = CFG[key]
        local a = math.clamp((v - mn) / math.max(mx - mn, 1), 0, 1)
        fill.Size = UDim2.new(a, 0, 1, 0)
        fill.BackgroundColor3 = WHITE:Lerp(ACCENT, a)
        knob.Position = UDim2.fromScale(a, 0.5)
        val.Text = string.format("%." .. dd .. "f", v)
    end
    paint()
    painters[#painters + 1] = paint
    local drag = false
    local function setX(px)
        local f = math.clamp((px - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local m = 10 ^ dd
        CFG[key] = math.floor((mn + f * (mx - mn)) * m + 0.5) / m
        paint()
        if key == "CdRate" then pcall(applyCdOverride) end
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = true
            setX(i.Position.X)
        end
    end)
    track(UIS.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            setX(i.Position.X)
        end
    end))
    track(UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end))
    pageY[pg] = yy + 39
    if d then desc(pg, d, 10) end
end

function section(pg, text)
    local yy = pageY[pg] or 0
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, 0, 0, 20)
    wrap.Position = UDim2.fromOffset(0, yy + 6)
    wrap.BackgroundTransparency = 1
    wrap.Parent = pg
    local barL = Instance.new("Frame")
    barL.Size = UDim2.fromOffset(3, 10)
    barL.Position = UDim2.fromOffset(2, 5)
    barL.BackgroundColor3 = ACCENT
    barL.BorderSizePixel = 0
    barL.Parent = wrap
    local blc = Instance.new("UICorner")
    blc.CornerRadius = UDim.new(1, 0)
    blc.Parent = barL
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -16, 1, 0)
    l.Position = UDim2.fromOffset(10, 0)
    l.BackgroundTransparency = 1
    l.Text = string.upper(text)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 9
    l.TextColor3 = TEXT_DIM
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = wrap
    pageY[pg] = yy + 26
end

function button(pg, text, fn, d)
    local yy = pageY[pg] or 0
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 28)
    b.Position = UDim2.fromOffset(0, yy)
    b.BackgroundColor3 = PANEL_HI
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.TextColor3 = WHITE
    b.Text = string.upper(text)
    b.AutoButtonColor = false
    b.Parent = pg
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    b.MouseButton1Click:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = ACCENT_DIM }):Play()
        task.delay(0.12, function()
            TweenService:Create(b, TweenInfo.new(0.16), { BackgroundColor3 = PANEL_HI }):Play()
        end)
        fn()
    end)
    pageY[pg] = yy + 31
    if d then desc(pg, d, 10) end
    return b
end

function choice(pg, text, key, options, d)
    local yy = pageY[pg] or 0
    if CFG[key] == nil then CFG[key] = options[1] end
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 28)
    b.Position = UDim2.fromOffset(0, yy)
    b.BackgroundColor3 = PANEL
    b.AutoButtonColor = false
    b.Text = ""
    b.Parent = pg
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -100, 1, 0)
    t.Position = UDim2.fromOffset(10, 0)
    t.BackgroundTransparency = 1
    t.Text = string.upper(text)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextColor3 = WHITE
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = b
    local v = Instance.new("TextLabel")
    v.AnchorPoint = Vector2.new(1, 0.5)
    v.Size = UDim2.fromOffset(90, 14)
    v.Position = UDim2.new(1, -10, 0.5, 0)
    v.BackgroundTransparency = 1
    v.Font = Enum.Font.GothamBold
    v.TextSize = 10
    v.TextColor3 = ACCENT
    v.TextXAlignment = Enum.TextXAlignment.Right
    v.Parent = b
    local function paint()
        v.Text = string.upper(tostring(CFG[key]))
    end
    paint()
    painters[#painters + 1] = paint
    b.MouseButton1Click:Connect(function()
        local idx = 1
        for i, opt in ipairs(options) do
            if opt == CFG[key] then idx = i break end
        end
        CFG[key] = options[(idx % #options) + 1]
        paint()
    end)
    pageY[pg] = yy + 31
    if d then desc(pg, d, 10) end
end

function tab(id, label)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 26)
    b.LayoutOrder = tabCount
    tabCount = tabCount + 1
    b.BackgroundColor3 = PANEL
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.TextColor3 = TEXT_DIM
    b.Text = label
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.AutoButtonColor = false
    b.Parent = side
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = b
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 10)
    p.Parent = b
    tabBtns[id] = b
    b.MouseButton1Click:Connect(function() showTab(id) end)
end

local pAim = makePage("aim")
local pBurst = makePage("burst")
local pRoles = makePage("roles")
local pEsp = makePage("esp")
local pFriends = makePage("friends")
local pCfg = makePage("config")

tab("aim", "aim")
tab("burst", "fire")
tab("roles", "roles")
tab("esp", "esp")
tab("friends", "friends")
tab("config", "config")

showTab("aim")

do
    local hDrag, hStart, hPos = false, nil, nil
    head.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            hDrag = true
            hStart = i.Position
            hPos = menu.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then hDrag = false end
            end)
        end
    end)

    track(UIS.InputChanged:Connect(function(i)
        if not hDrag or not hStart then return end
        if i.UserInputType ~= Enum.UserInputType.Touch and i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local d = (i.Position - hStart) / math.max(uiScale.Scale, 0.2)
        menu.Position = UDim2.new(hPos.X.Scale, hPos.X.Offset + d.X, hPos.Y.Scale, hPos.Y.Offset + d.Y)
    end))
end

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        menu.Size = MENU_MIN
        body.Visible = false
        side.Visible = false
        minBtn.Text = "+"
    else
        menu.Size = MENU_FULL
        body.Visible = true
        side.Visible = true
        minBtn.Text = "–"
    end
end)

desc(pAim, "silent aim, auto aim, the fov it picks from, and how the aim point is built.")
section(pAim, "auto aim")
row(pAim, "auto aim", "AutoAim", "locks the camera onto the target so the gun physically points at them. off by default.")
row(pAim, "only while firing", "AutoAimFire", "camera only snaps while you are firing.")
slider(pAim, "auto aim speed", "AutoAimSpeed", 0.02, 1, 2, "how fast the camera slides onto the target per frame. 0.35 shipped.")
section(pAim, "silent aim")
row(pAim, "silent aim", "Silent", "master switch. off means your shots go wherever the gun points.")
row(pAim, "draw silent circle", "SilentCircle", "draws the fov ring on screen so you can see the pick radius.")
row(pAim, "draw aim point", "AimDot", "puts a white dot exactly where the shot will land.")
row(pAim, "raw aim (test mode)", "Direct", "strips every bias at once: no surface point, no head drop, no body bias, no offset clamp, no lead, no hip switch.")
slider(pAim, "silent fov", "SilentFov", 5, 600, 0, "radius in pixels around the crosshair that targets are chosen from. targets outside this circle are never picked.")
section(pAim, "lead (strafing)")
slider(pAim, "lead (s)", "Lead", 0, 0.3, 3, "prediction for walking players. 0 shipped. raise it if you want to lead strafes.")
slider(pAim, "lead cap (studs)", "LeadCap", 0.2, 60, 2, "maximum sideways offset the lead may add. this was capping car shots at 4 studs before — 25 shipped.")
slider(pAim, "lead range (studs)", "LeadRange", 5, 800, 0, "lead only applies inside this distance. raise this or long shots get no prediction at all. 450 shipped.")
slider(pAim, "car lead (s)", "CarLeadTime", 0, 1, 3, "prediction for targets in a vehicle, separate from walking players. 0.450 shipped.")
slider(pAim, "car lead (x)", "CarLead", 0, 3, 2, "multiplier on the car lead. 0.450 shipped.")
section(pAim, "far shots")
row(pAim, "far simple aim", "FarSimple", "past the far range the aim drops the surface point, offsets and snap, and goes dead centre of the part it picked. lead still applies now.")
slider(pAim, "far range (studs)", "FarRange", 40, 600, 0, "distance where simple aim takes over. 100 shipped.")
section(pAim, "spread")
slider(pAim, "spread", "Spread", 0, 1, 2, "0 is a perfectly locked shot. 1 gives the gun's own rated cone.")
slider(pAim, "spread scale", "SpreadMul", 0.1, 3, 2, "multiplies the cone. 1.0 matches the gun's rated spread.")
section(pAim, "surface snap")
row(pAim, "snap to exposed surface", "Snap", "raycasts from the gun and pulls the shot onto the exact point on the body the round can reach.")
section(pAim, "recoil")
row(pAim, "recoil lock", "NoRecoil", "drives the camera pitch from your mouse and ignores the game's recoil.")
row(pAim, "invert recoil axis", "RecoilInvert", "flip this if moving your mouse up makes the view go down while recoil lock is on.")
slider(pAim, "recoil strength", "RecoilStrength", 0, 1, 2, "how much of the lock to apply. 1.0 is full lock, 0 disables it.")
section(pAim, "targeting")
row(pAim, "prefer head", "Head", "aims for the head whenever the head itself has a clear line.")
row(pAim, "always head", "AlwaysHead", "forces every shot onto the head instead of whatever part is most exposed. still respects the silent fov. ON by default.")
row(pAim, "strict head", "StrictHead", "exact head centre, bias stack off, shots leave from the camera so the server ray agrees with yours. prediction still applies. ON by default.")
row(pAim, "skip knocked", "SkipKnocked", "ignores anyone downed or sitting at 1 hp.")
slider(pAim, "car lift (studs)", "CarLift", -1.5, 2, 2, "signed vertical offset on seated targets. negative drops the aim below head centre into the neck and chest. -0.30 shipped.")
slider(pAim, "head low (studs)", "HeadLow", 0, 1.5, 2, "drops the head aim point straight down so it sits on the lower half of the head. 0 shipped. raise only if strict head is off and shots sail over.")
slider(pAim, "head bias", "HeadBias", 0.02, 1, 2, "how hard the head outranks the body. lower is stronger.")
slider(pAim, "head drop", "HeadDrop", 0, 1, 2, "how far below head centre the point sits, as a pull toward the torso. ignored while always head is on.")
slider(pAim, "close head (studs)", "CloseHead", 0, 40, 0, "inside this range the head is used even when just outside the fov. 12 shipped.")
slider(pAim, "body bias", "CenterBias", 0, 1, 2, "pulls body hits toward centre mass.")
slider(pAim, "max offset (studs)", "MaxOffset", 0.5, 6, 2, "outer bound on the aim point before lead is added.")
section(pAim, "visibility")
row(pAim, "visible only", "Visible", "requires a clear line when the target is picked. this is the gate that decides who is shootable at all.")
row(pAim, "fire visibility check", "FireVisCheck", "adds a second raycast at the exact aim point right before firing. this is what was skipping some players — the aim point carries the head offset so the ray landed somewhere else. off by default, only enable it if you want the extra strictness.")
row(pAim, "aim at exposed surface", "Surface", "aims at the sliver of the body that is actually sticking out instead of the centre behind the wall.")
slider(pAim, "solid transparency", "SolidT", 0, 1, 2, "anything more see-through than this does not count as cover. 0.20 shipped — only near-opaque geometry blocks the pick. raise it to be stricter, lower it to shoot through more.")
section(pAim, "geometry")
row(pAim, "fire from head", "HeadOrigin", "sends shots from your head instead of the camera. ignored while strict head is on, because strict head always fires from the camera.")
slider(pAim, "range (max)", "Range", 30, 1200, 0, "hard distance ceiling on top of everything else.")
row(pAim, "range from gun", "RangeAuto", "caps range to the equipped gun's rated distance instead of the flat slider.")
slider(pAim, "range multiplier", "RangeMul", 0.5, 3, 2, "scales the gun's rated range. 1.0 is exactly rated.")
section(pAim, "tuning")
button(pAim, "apply default tune", function()
    CFG.AutoAim = false
    CFG.AutoAimFire = true
    CFG.AutoAimSpeed = 0.35
    CFG.Direct = false
    CFG.Snap = true
    CFG.NoRecoil = true
    CFG.RecoilStrength = 1.0
    CFG.RecoilInvert = false
    CFG.Head = true
    CFG.AlwaysHead = true
    CFG.StrictHead = true
    CFG.HeadDrop = 0
    CFG.HeadLow = 0
    CFG.HeadBias = 0.06
    CFG.MaxOffset = 2.8
    CFG.CarLift = -0.30
    CFG.SolidT = 0.20
    CFG.CloseHead = 12
    CFG.CenterBias = 0.45
    CFG.Spread = 0
    CFG.SpreadMul = 1.0
    CFG.Lead = 0
    CFG.LeadCap = 25
    CFG.LeadRange = 450
    CFG.CarLeadTime = 0.450
    CFG.CarLead = 0.450
    CFG.FarSimple = true
    CFG.FarRange = 100
    CFG.HipAssist = true
    CFG.HipRate = 1.4
    CFG.HipBodyDist = 25
    CFG.SkipKnocked = true
    CFG.CdOverride = true
    CFG.CdRate = 25
    CFG.UltraFire = true
    CFG.UltraHz = 149
    CFG.Burst = 4
    CFG.BurstEvery = 0.29
    CFG.AutoFire = true
    CFG.FirePath = "auto"
    CFG.Visible = true
    CFG.FireVisCheck = false
    fireMode = "unknown"
    pcall(applyCdOverride)
    repaintAll()
    showToast("default tune applied")
end, "the shipped tune. strict head on, car lift -0.30, lead cap 25, lead range 450, car lead 0.450, solid transparency 0.20, ultra 149hz.")

desc(pBurst, "firing. auto fire shoots on its own when on, otherwise hold left click or the fire button.")
section(pBurst, "fire")
row(pBurst, "auto fire", "AutoFire", "fires without you holding anything as long as there is a valid target inside the silent fov. obeys visible only. ON by default.")
row(pBurst, "burst fire", "BurstOn", "master switch for firing at all.")
local pathBtn = button(pBurst, "fire path", function()
    local order = { "auto", "tool", "click", "remote" }
    local idx = 1
    for i, v in ipairs(order) do
        if v == CFG.FirePath then idx = i end
    end
    CFG.FirePath = order[(idx % #order) + 1]
    fireMode = "unknown"
    pathBtn.Text = "FIRE PATH  [" .. string.upper(CFG.FirePath) .. "]"
    showToast("fire path: " .. CFG.FirePath)
end, "auto probes once and locks whichever path actually produces a shot. tool uses the weapon's own activation, click uses a virtual mouse click, remote sends the combat remote directly.")
pathBtn.Text = "FIRE PATH  [" .. string.upper(CFG.FirePath) .. "]"
section(pBurst, "cooldown")
row(pBurst, "cooldown override", "CdOverride", "rewrites every weapon's cooldown so the gun itself fires as fast as you ask.")
slider(pBurst, "gun cooldown (shots/s)", "CdRate", 0, 200, 0, "shots per second the gun is allowed. 25 shipped. also sets the burst pause.")
section(pBurst, "ultra")
row(pBurst, "ultra rapid fire", "UltraFire", "ignores the gun cooldown completely and fires at the ultra rate instead. ON by default.")
slider(pBurst, "ultra rate (hz)", "UltraHz", 10, 150, 0, "shots per second while ultra is on. 149 shipped.")
section(pBurst, "hipfire assist")
row(pBurst, "hipfire assist", "HipAssist", "active only while not aiming. switches the aim to centre mass and speeds the pace up. never applies while always head is on.")
slider(pBurst, "hip pace boost (x)", "HipRate", 1, 3, 2, "how much faster the pace runs while not aiming. 1.4 shipped.")
slider(pBurst, "hip body distance (studs)", "HipBodyDist", 5, 100, 0, "past this distance the hipfire aim goes to the chest instead of the skull.")
section(pBurst, "burst")
slider(pBurst, "burst count", "Burst", 1, 20, 0, "rounds per burst. 4 shipped.")
slider(pBurst, "max shots / s", "MaxRate", 4, 60, 0, "hard ceiling when ultra is off. 40 shipped.")
slider(pBurst, "burst every (s)", "BurstEvery", 0.02, 1, 2, "fallback pause between bursts, only used when the equipped gun has no cooldown value. the gun cooldown wins otherwise.")
slider(pBurst, "burst stagger (s)", "BurstStagger", 0, 0.5, 3, "only used when the equipped gun has no cooldown value.")
section(pBurst, "car launch")
row(pBurst, "car launch boost", "CarBoost", "shoves the car hard the moment you roll off a standstill, then lets go.")
slider(pBurst, "launch time (s)", "CarBoostTime", 0.2, 5, 2, "how long the shove lasts. 0.9 shipped.")
slider(pBurst, "launch power (x)", "CarBoostScale", 0.1, 2, 2, "strength multiplier on the shove. 0.80 shipped.")
section(pBurst, "tools")
button(pBurst, "gun info", function() gunInfo() end, "prints the equipped gun's spread, cooldown and the pace it will be fired at.")
button(pBurst, "verify combat", function() verifyCombat() end, "checks the remotes, the hook, the fire path, the recoil sens and the cached weapon models.")

modeStatus = Instance.new("TextLabel")
modeStatus.Size = UDim2.new(1, 0, 0, 20)
modeStatus.Position = UDim2.fromOffset(0, pageY[pBurst] or 0)
modeStatus.BackgroundTransparency = 1
modeStatus.Font = Enum.Font.GothamBold
modeStatus.TextSize = 10
modeStatus.TextColor3 = GREEN
modeStatus.TextXAlignment = Enum.TextXAlignment.Left
modeStatus.Text = "FIRE PATH: " .. string.upper(CFG.FirePath) .. " -> " .. string.upper(fireMode)
modeStatus.Parent = pBurst
pageY[pBurst] = (pageY[pBurst] or 0) + 22

task.spawn(function()
    while not dead do
        task.wait(0.5)
        if modeStatus then
            modeStatus.Text = "FIRE PATH: " .. string.upper(CFG.FirePath) .. " -> " .. string.upper(fireMode) .. "   AUTO " .. (CFG.AutoFire and "ON" or "OFF")
        end
    end
end)

desc(pRoles, "which roles the aimbot is allowed to shoot. anything unticked is ignored entirely.")
section(pRoles, "roles")
row(pRoles, "criminals", "Crim", "shoot criminals.")
row(pRoles, "police", "Cop", "shoot police.")
row(pRoles, "civilians", "Civ", "shoot civilians. off by default so bystanders are not pulled.")

desc(pEsp, "purely visual overlays. nothing here changes where the gun points.")
section(pEsp, "player esp")
row(pEsp, "esp on", "Esp", "master switch for every player overlay.")
row(pEsp, "skeleton", "Skeleton", "draws bones through the model.")
row(pEsp, "loadout", "Loadout", "renders the real gun model from the game files, plus the plate they are wearing in blue with its remaining armor.")
row(pEsp, "names", "Names", "shows usernames above heads.")
row(pEsp, "health", "Health", "shows current health.")
row(pEsp, "armor", "Armor", "shows the armor number in the info line as well.")
row(pEsp, "distance", "Distance", "shows range in metres, greyed past your effective range.")
row(pEsp, "team label", "TeamLabel", "shows the role tag, or DOWN when ragdolled.")
section(pEsp, "tracer")
row(pEsp, "bullet tracer", "Tracer", "draws a thin red line from your muzzle to the point the shot is actually aimed at, then fades it out.")
slider(pEsp, "tracer fade (s)", "TracerTime", 0.05, 1, 2, "how long the line takes to fade away. 0.22 shipped.")
section(pEsp, "loot")
row(pEsp, "computer esp", "CompESP", "marks computers and terminals with a laptop icon and the distance under it.")
slider(pEsp, "computer distance", "CompDist", 50, 2000, 0, "how far away loot is still drawn.")

desc(pFriends, "mark players here so the aim never pulls to them. they still show on the esp, just in green with an FR tag.")
local friendBar = Instance.new("TextLabel")
friendBar.Size = UDim2.new(1, 0, 0, 18)
friendBar.Position = UDim2.fromOffset(0, pageY[pFriends] or 0)
friendBar.BackgroundTransparency = 1
friendBar.Font = Enum.Font.GothamBold
friendBar.TextSize = 10
friendBar.TextColor3 = GREEN
friendBar.TextXAlignment = Enum.TextXAlignment.Left
friendBar.Text = "FRIENDS: 0"
friendBar.Parent = pFriends
local friendBaseY = (pageY[pFriends] or 0) + 22

local friendRows = {}

function clearFriendRows()
    for _, r in ipairs(friendRows) do pcall(function() r:Destroy() end) end
    friendRows = {}
end

rebuildFriends = function()
    clearFriendRows()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then list[#list + 1] = p end
    end
    table.sort(list, function(a, b) return string.lower(a.Name) < string.lower(b.Name) end)
    friendBar.Text = "FRIENDS: " .. tostring(friendCount())
    local yy = friendBaseY
    if #list == 0 then
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, 0, 0, 16)
        l.Position = UDim2.fromOffset(10, yy)
        l.BackgroundTransparency = 1
        l.Font = Enum.Font.GothamBold
        l.TextSize = 10
        l.TextColor3 = DESC
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Text = "nobody else in the server"
        l.Parent = pFriends
        friendRows[#friendRows + 1] = l
        return
    end
    for _, p in ipairs(list) do
        local f = isFriend(p)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 26)
        b.Position = UDim2.fromOffset(0, yy)
        b.BackgroundColor3 = f and PANEL_HI or PANEL
        b.Text = ""
        b.AutoButtonColor = false
        b.Parent = pFriends
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 7)
        c.Parent = b
        local t = Instance.new("TextLabel")
        t.Size = UDim2.new(1, -64, 1, 0)
        t.Position = UDim2.fromOffset(10, 0)
        t.BackgroundTransparency = 1
        t.Text = p.Name
        t.Font = Enum.Font.GothamBold
        t.TextSize = 11
        t.TextColor3 = f and GREEN or WHITE
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.Parent = b
        local s = Instance.new("TextLabel")
        s.Size = UDim2.fromOffset(54, 1)
        s.BackgroundTransparency = 1
        s.AnchorPoint = Vector2.new(0, 0.5)
        s.Position = UDim2.new(1, -64, 0.5, 0)
        s.Text = f and "FRIEND" or "AIM"
        s.Font = Enum.Font.GothamBold
        s.TextSize = 9
        s.TextColor3 = f and GREEN or TEXT_DIM
        s.TextXAlignment = Enum.TextXAlignment.Right
        s.Parent = b
        b.MouseButton1Click:Connect(function()
            toggleFriend(p)
            rebuildFriends()
        end)
        friendRows[#friendRows + 1] = b
        yy = yy + 29
    end
end

desc(pCfg, "settings persist between sessions. save writes a file your executor can read back on inject.")
section(pCfg, "settings")
local cfgStatus = Instance.new("TextLabel")
cfgStatus.Size = UDim2.new(1, 0, 0, 26)
cfgStatus.Position = UDim2.fromOffset(0, pageY[pCfg] or 0)
cfgStatus.BackgroundTransparency = 1
cfgStatus.Font = Enum.Font.Gotham
cfgStatus.TextSize = 10
cfgStatus.TextColor3 = TEXT_DIM
cfgStatus.TextXAlignment = Enum.TextXAlignment.Left
cfgStatus.TextWrapped = true
cfgStatus.Text = loadedSaved and "loaded morvix_cfg.txt on inject" or "no saved file — using baked defaults"
cfgStatus.Parent = pCfg
pageY[pCfg] = (pageY[pCfg] or 0) + 28

button(pCfg, "save settings", function()
    local ok = saveCfg()
    if ok then
        cfgStatus.Text = "saved to morvix_cfg.txt"
        cfgStatus.TextColor3 = GREEN
        showToast("settings saved")
    else
        cfgStatus.Text = "no filesystem — saved in memory only"
        cfgStatus.TextColor3 = ACCENT
        showToast("no writefile, kept in memory")
    end
end, "writes every current value to morvix_cfg.txt and reloads it on the next inject.")
button(pCfg, "restore defaults", function()
    for k, v in pairs(DEFAULTS) do CFG[k] = v end
    fireMode = "unknown"
    pcall(applyCdOverride)
    repaintAll()
    parseFriends()
    rebuildFriends()
    cfgStatus.Text = "defaults restored"
    cfgStatus.TextColor3 = ACCENT
    showToast("defaults restored")
end, "puts every setting back to the shipped values and repaints the menu.")
local keyBtn = button(pCfg, "menu keybind", function() end, "click, then press any key to rebind the menu toggle.")
keyBtn.Text = "MENU KEYBIND  [" .. tostring(CFG.MenuKey) .. "]"

section(pCfg, "mobile buttons")
row(pCfg, "move buttons", "MoveBtns", "unlocks the fire and aim buttons so you can drag them anywhere on screen. they stick exactly under your finger now.")
button(pCfg, "reset button positions", function()
    if resetBtnPos then
        pcall(resetBtnPos)
        showToast("button positions reset")
    end
end, "puts the fire and aim buttons back in the bottom right corner and saves that.")

section(pCfg, "performance")
local potatoBtn
local function potatoLabel()
    if not potatoBtn then return end
    potatoBtn.Text = CFG.Potato and "POTATO GRAPHICS  [ON]" or "POTATO GRAPHICS  [OFF]"
    potatoBtn.TextColor3 = CFG.Potato and GREEN or WHITE
end
potatoBtn = button(pCfg, "potato graphics", function()
    CFG.Potato = not CFG.Potato
    if CFG.Potato then
        pcall(potatoOn)
    else
        pcall(potatoOff)
    end
    potatoLabel()
    showToast(CFG.Potato and "potato graphics on" or "potato graphics off")
end, "kills shadows, particles, decals, lighting effects and drops the render quality so the game runs on anything.")
potatoLabel()

if CFG.Potato then pcall(potatoOn) end

task.spawn(function()
    while not dead do
        task.wait(4)
        if pFriends.Visible and rebuildFriends then pcall(rebuildFriends) end
    end
end)

local rainbowT = 0
track(RunService.RenderStepped:Connect(function(dt)
    if dead then return end
    rainbowT = rainbowT + dt
    local hue = (rainbowT * 0.09) % 0.085
    local c = Color3.fromHSV(hue, 0.92, 1)
    brand.TextColor3 = c
    brandLink.TextColor3 = c
    banner.TextColor3 = c
    accentBar.BackgroundColor3 = c
end))

local menuOpen = true
local binding = false

function setMenu(open)
    menuOpen = open
    menu.Visible = open
end

track(UIS.InputBegan:Connect(function(i)
    if dead then return end
    if binding then
        if i.UserInputType == Enum.UserInputType.Keyboard then
            CFG.MenuKey = i.KeyCode.Name
            binding = false
            keyBtn.Text = "MENU KEYBIND  [" .. CFG.MenuKey .. "]"
            saveCfg()
            showToast("menu keybind: " .. CFG.MenuKey)
        end
        return
    end
    if UIS:GetFocusedTextBox() then return end
    local key = Enum.KeyCode[CFG.MenuKey] or Enum.KeyCode.RightShift
    if i.KeyCode == key then setMenu(not menuOpen) end
end))

keyBtn.MouseButton1Click:Connect(function()
    binding = true
    keyBtn.Text = "PRESS A KEY..."
end)

-- ===== mobile controls =====
local mobGui, fireBtn, aimBtn, fireStroke, aimStroke
do
    mobGui = Instance.new("ScreenGui")
    mobGui.Name = "morvix_mobile"
    mobGui.ResetOnSpawn = false
    mobGui.IgnoreGuiInset = true
    mobGui.DisplayOrder = 65
    local okmb = pcall(function() mobGui.Parent = game:GetService("CoreGui") end)
    if not okmb or not mobGui.Parent then mobGui.Parent = LP:WaitForChild("PlayerGui") end

    local function vpSize()
        local cam = workspace.CurrentCamera
        local v = cam and cam.ViewportSize
        if not v or v.X < 1 or v.Y < 1 then v = Vector2.new(1280, 720) end
        return v
    end

    -- place a button from a saved "x,y" string, clamped to the current screen
    local function placeBtn(btn, str, defX, defY)
        local vp = vpSize()
        local x, y
        if type(str) == "string" then x, y = string.match(str, "^(-?%d+),(-?%d+)$") end
        x = tonumber(x) or defX
        y = tonumber(y) or defY
        local w = btn.Size.X.Offset
        local h = btn.Size.Y.Offset
        x = math.clamp(x, 0, math.max(vp.X - w, 0))
        y = math.clamp(y, 0, math.max(vp.Y - h, 0))
        btn.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
    end

    local mobOpen = Instance.new("TextButton")
    mobOpen.AnchorPoint = Vector2.new(0, 0)
    mobOpen.Position = UDim2.fromOffset(14, 64)
    mobOpen.Size = UDim2.fromOffset(42, 42)
    mobOpen.BackgroundColor3 = BG
    mobOpen.BackgroundTransparency = 0.15
    mobOpen.Font = Enum.Font.GothamBlack
    mobOpen.TextSize = 18
    mobOpen.TextColor3 = ACCENT
    mobOpen.Text = "≡"
    mobOpen.AutoButtonColor = false
    mobOpen.Active = true
    mobOpen.Parent = mobGui
    local moboc = Instance.new("UICorner")
    moboc.CornerRadius = UDim.new(0, 10)
    moboc.Parent = mobOpen
    local mobos = Instance.new("UIStroke")
    mobos.Thickness = 1.2
    mobos.Color = ACCENT
    mobos.Transparency = 0.25
    mobos.Parent = mobOpen

    mobOpen.MouseButton1Click:Connect(function()
        if dead then return end
        setMenu(not menuOpen)
    end)

    fireBtn = Instance.new("TextButton")
    fireBtn.AnchorPoint = Vector2.new(0, 0)
    fireBtn.Size = UDim2.fromOffset(86, 86)
    fireBtn.BackgroundColor3 = ACCENT
    fireBtn.BackgroundTransparency = 0.25
    fireBtn.Font = Enum.Font.GothamBlack
    fireBtn.TextSize = 14
    fireBtn.TextColor3 = WHITE
    fireBtn.Text = "FIRE"
    fireBtn.AutoButtonColor = false
    fireBtn.Active = true
    fireBtn.Parent = mobGui
    local fbc = Instance.new("UICorner")
    fbc.CornerRadius = UDim.new(1, 0)
    fbc.Parent = fireBtn
    fireStroke = Instance.new("UIStroke")
    fireStroke.Thickness = 1.6
    fireStroke.Color = WHITE
    fireStroke.Transparency = 0.4
    fireStroke.Parent = fireBtn

    aimBtn = Instance.new("TextButton")
    aimBtn.AnchorPoint = Vector2.new(0, 0)
    aimBtn.Size = UDim2.fromOffset(62, 62)
    aimBtn.BackgroundColor3 = PANEL
    aimBtn.BackgroundTransparency = 0.1
    aimBtn.Font = Enum.Font.GothamBlack
    aimBtn.TextSize = 12
    aimBtn.TextColor3 = TEXT_DIM
    aimBtn.Text = "AIM"
    aimBtn.AutoButtonColor = false
    aimBtn.Active = true
    aimBtn.Parent = mobGui
    local abc2 = Instance.new("UICorner")
    abc2.CornerRadius = UDim.new(1, 0)
    abc2.Parent = aimBtn
    aimStroke = Instance.new("UIStroke")
    aimStroke.Thickness = 1.4
    aimStroke.Color = ACCENT
    aimStroke.Transparency = 0.4
    aimStroke.Parent = aimBtn

    local function fireDef() local vp = vpSize(); return vp.X - 104, vp.Y - 218 end
    local function aimDef() local vp = vpSize(); return vp.X - 80, vp.Y - 290 end

    local fx, fy = fireDef()
    local ax, ay = aimDef()
    placeBtn(fireBtn, CFG.FirePos, fx, fy)
    placeBtn(aimBtn, CFG.AimPos, ax, ay)

    function resetBtnPos()
        local nfx, nfy = fireDef()
        local nax, nay = aimDef()
        CFG.FirePos = ""
        CFG.AimPos = ""
        placeBtn(fireBtn, "", nfx, nfy)
        placeBtn(aimBtn, "", nax, nay)
        saveCfg()
    end

    -- grab-offset drag: the button stays exactly under the finger, no chasing
    local function bindMove(btn, key)
        local drag = false
        local grabX, grabY = 0, 0
        btn.InputBegan:Connect(function(i)
            if not CFG.MoveBtns then return end
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                drag = true
                grabX = i.Position.X - btn.AbsolutePosition.X
                grabY = i.Position.Y - btn.AbsolutePosition.Y
            end
        end)
        track(UIS.InputChanged:Connect(function(i)
            if not drag then return end
            if i.UserInputType ~= Enum.UserInputType.Touch and i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
            local vp = vpSize()
            local nx = math.clamp(i.Position.X - grabX, 0, math.max(vp.X - btn.Size.X.Offset, 0))
            local ny = math.clamp(i.Position.Y - grabY, 0, math.max(vp.Y - btn.Size.Y.Offset, 0))
            btn.Position = UDim2.fromOffset(math.floor(nx), math.floor(ny))
        end))
        track(UIS.InputEnded:Connect(function(i)
            if not drag then return end
            if i.UserInputType ~= Enum.UserInputType.Touch and i.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            drag = false
            CFG[key] = math.floor(btn.Position.X.Offset) .. "," .. math.floor(btn.Position.Y.Offset)
            saveCfg()
        end))
    end

    bindMove(fireBtn, "FirePos")
    bindMove(aimBtn, "AimPos")

    fireBtn.InputBegan:Connect(function(i)
        if CFG.MoveBtns then return end
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            triggerDown = true
            fireBtn.BackgroundTransparency = 0.05
        end
    end)
    fireBtn.InputEnded:Connect(function(i)
        if CFG.MoveBtns then return end
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            triggerDown = false
            fireBtn.BackgroundTransparency = 0.25
        end
    end)

    function paintAim()
        aimBtn.BackgroundColor3 = aimedNow and ACCENT or PANEL
        aimBtn.TextColor3 = aimedNow and WHITE or TEXT_DIM
    end
    paintAim()

    aimBtn.MouseButton1Click:Connect(function()
        if CFG.MoveBtns then return end
        aimedNow = not aimedNow
        paintAim()
    end)

    -- keep them on screen through rotation / resolution change
    local lastVp = vpSize()
    track(RunService.RenderStepped:Connect(function()
        if dead then return end
        local vp = vpSize()
        if vp ~= lastVp then
            lastVp = vp
            local dfx, dfy = fireDef()
            local dax, day = aimDef()
            placeBtn(fireBtn, CFG.FirePos, dfx, dfy)
            placeBtn(aimBtn, CFG.AimPos, dax, day)
        end
    end))
end

task.spawn(function()
    local last = nil
    while not dead do
        task.wait(0.2)
        if CFG.MoveBtns ~= last then
            last = CFG.MoveBtns
            local on = CFG.MoveBtns
            fireStroke.Color = on and GREEN or WHITE
            aimStroke.Color = on and GREEN or ACCENT
            fireBtn.Text = on and "DRAG" or "FIRE"
            aimBtn.Text = on and "DRAG" or "AIM"
            if on then
                triggerDown = false
                showToast("move mode on — drag the buttons, then turn it off")
            end
        end
    end
end)

-- ===== layout chooser =====
local modeGui

function applyMode(m)
    if m == "mobile" then
        uiScale.Scale = 0.58
        mobGui.Enabled = true
    else
        uiScale.Scale = 1
        mobGui.Enabled = false
    end
    getgenv().MorvixMode = m
    showToast("layout: " .. m)
end

function showChooser()
    if not modeGui then
        modeGui = Instance.new("ScreenGui")
        modeGui.Name = "morvix_mode"
        modeGui.ResetOnSpawn = false
        modeGui.IgnoreGuiInset = true
        modeGui.DisplayOrder = 100
        local okmd = pcall(function() modeGui.Parent = game:GetService("CoreGui") end)
        if not okmd or not modeGui.Parent then modeGui.Parent = LP:WaitForChild("PlayerGui") end

        local card = Instance.new("Frame")
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        card.Position = UDim2.fromScale(0.5, 0.5)
        card.Size = UDim2.fromOffset(300, 132)
        card.BackgroundColor3 = BG
        card.BorderSizePixel = 0
        card.Parent = modeGui
        local cc = Instance.new("UICorner")
        cc.CornerRadius = UDim.new(0, 14)
        cc.Parent = card
        local cs = Instance.new("UIStroke")
        cs.Thickness = 1.4
        cs.Color = ACCENT
        cs.Transparency = 0.15
        cs.Parent = card

        local ttl = Instance.new("TextLabel")
        ttl.Size = UDim2.new(1, -24, 0, 16)
        ttl.Position = UDim2.fromOffset(12, 14)
        ttl.BackgroundTransparency = 1
        ttl.Font = Enum.Font.GothamBlack
        ttl.TextSize = 12
        ttl.Text = "CHOOSE LAYOUT"
        ttl.TextColor3 = ACCENT
        ttl.TextXAlignment = Enum.TextXAlignment.Left
        ttl.Parent = card

        local sub = Instance.new("TextLabel")
        sub.Size = UDim2.new(1, -24, 0, 26)
        sub.Position = UDim2.fromOffset(12, 32)
        sub.BackgroundTransparency = 1
        sub.Font = Enum.Font.GothamBold
        sub.TextSize = 9
        sub.TextWrapped = true
        sub.TextXAlignment = Enum.TextXAlignment.Left
        sub.TextColor3 = DESC
        sub.Text = "pc uses the full panel. mobile scales it down and adds the on-screen fire and aim buttons."
        sub.Parent = card

        local function mkBtn(text, xoff, fn)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(0.5, -18, 0, 32)
            b.Position = UDim2.new(0, xoff, 1, -46)
            b.BackgroundColor3 = PANEL_HI
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.TextColor3 = WHITE
            b.Text = text
            b.AutoButtonColor = false
            b.Parent = card
            local c = Instance.new("UICorner")
            c.CornerRadius = UDim.new(0, 8)
            c.Parent = b
            b.MouseButton1Click:Connect(fn)
            return b
        end

        mkBtn("PC", 12, function()
            applyMode("pc")
            modeGui.Enabled = false
        end)
        mkBtn("MOBILE", 18 + 150, function()
            applyMode("mobile")
            modeGui.Enabled = false
        end)
    end
    modeGui.Enabled = true
end

applyMode(TOUCH and "mobile" or "pc")

task.delay(1.2, function()
    if not dead then pcall(showChooser) end
end)

getgenv().MorvixLiteKill = function()
    if dead then return end
    dead = true
    pcall(function() RunService:UnbindFromRenderStep("MorvixCamera") end)
    pcall(function() RunService:UnbindFromRenderStep("MorvixAutoAim") end)
    pcall(function() RunService:UnbindFromRenderStep("MorvixTestRecoil") end)
    for p in pairs(boxes) do dropBox(p) end
    for part, o in pairs(compObjs) do
        pcall(function() o.f:Destroy() end)
    end
    compObjs = {}
    if tracerFolder then pcall(function() tracerFolder:Destroy() end) end
    if carBf then pcall(function() carBf:Destroy() end) end
    pcall(potatoOff)
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    pcall(function() espGui:Destroy() end)
    pcall(function() menuGui:Destroy() end)
    pcall(function() mobGui:Destroy() end)
    pcall(function() toastGui:Destroy() end)
    pcall(function() popGui:Destroy() end)
    pcall(function() bannerGui:Destroy() end)
    if modeGui then pcall(function() modeGui:Destroy() end) end
    getgenv().MorvixLiteKill = nil
    print("[morvix] unloaded")
end

print("[morvix scripts] ready — silent + always head + auto aim + recoil lock + auto fire + esp + loadout + friends + tracer + mobile")
--=====================================================================
-- DALY · WORLD + LOOT + INVENTORY — integrated into morvix
--=====================================================================
--=====================================================================
-- DALY · WORLD + LOOT + INVENTORY — integrated into morvix (v2, real data)
--=====================================================================
do
    local dalyGui = Instance.new("ScreenGui")
    dalyGui.Name = "daly_world"
    dalyGui.ResetOnSpawn = false
    dalyGui.IgnoreGuiInset = true
    dalyGui.DisplayOrder = 46
    local okD = pcall(function() dalyGui.Parent = game:GetService("CoreGui") end)
    if not okD or not dalyGui.Parent then dalyGui.Parent = LP:WaitForChild("PlayerGui") end

    local function dnew(class, props, children)
        local inst = Instance.new(class)
        if props then for k, v in pairs(props) do inst[k] = v end end
        if children then for _, ch in ipairs(children) do ch.Parent = inst end end
        return inst
    end

    ---------------------------------------------------------------
    -- game data modules (the daly core's source of truth)
    ---------------------------------------------------------------
    local LootData, LootItems, CargoKinds
    task.spawn(function()
        local function safeRequire(...)
            local node = RS
            for _, name in ipairs({ ... }) do
                local child = node:FindFirstChild(name) or node:WaitForChild(name, 8)
                if not child then return nil end
                node = child
            end
            local ok, mod = pcall(require, node)
            return ok and mod or nil
        end
        LootData = safeRequire("RobRushCharacter", "Loot")
        LootItems = type(LootData) == "table" and type(LootData.ITEMS) == "table"
            and LootData.ITEMS or {}
        CargoKinds = safeRequire("RobRushCargo", "Kinds")
        print("[morvix] daly item db: " .. (next(LootItems) and "loaded" or "empty")
            .. " · cargo db: " .. (CargoKinds and "loaded" or "missing"))
    end)

    ---------------------------------------------------------------
    -- shared helpers
    ---------------------------------------------------------------
    local function cam() return workspace.CurrentCamera end

    local function fmtMoney(v)
        local rounded = math.floor((tonumber(v) or 0) + 0.5)
        local s = tostring(math.abs(rounded)):reverse():gsub("(%d%d%d)", "%1,"):reverse()
        if s:sub(1, 1) == "," then s = s:sub(2) end
        return (rounded < 0 and "-$" or "$") .. s
    end

    local function shortMoney(v)
        v = tonumber(v) or 0
        if v >= 1000000 then return string.format("$%.1fM", v / 1000000) end
        if v >= 10000 then return string.format("$%.0fk", v / 1000) end
        if v >= 1000 then return string.format("$%.1fk", v / 1000) end
        return "$" .. math.floor(v)
    end

    local function prettify(s)
        return (tostring(s):gsub("_", " "):gsub("(%l)(%l*)", function(a, b) return a:upper() .. b end))
    end

    local function prettyId(id) return prettify(id) end

    local function rarityColor(key)
        local c = type(LootData) == "table" and type(LootData.RARITY_COLORS) == "table"
            and LootData.RARITY_COLORS[key]
        if typeof(c) == "Color3" then return c end
        if type(c) == "table" and c[1] then return Color3.new(c[1], c[2], c[3]) end
        return Color3.fromRGB(160, 160, 160)
    end

    local function lootEntry(key, count)
        local info = LootItems and type(LootItems[key]) == "table" and LootItems[key] or nil
        local value
        if type(LootData) == "table" and type(LootData.worth) == "function" then
            local ok, w = pcall(LootData.worth, key, count)
            if ok and type(w) == "number" then value = w end
        end
        local stack = info and (info.stack or info.group == "cash")
        if not value then
            value = (info and tonumber(info.value) or 0) * (stack and count or 1)
        end
        return {
            id = key,
            name = info and info.name or prettify(key),
            count = stack and count or 1,
            value = value,
            info = info,
        }
    end

    local function parseInv(str, list)
        if type(str) ~= "string" or str == "" then return end
        for match in string.gmatch(str, "[^,]+") do
            local id, cnt = string.match(match, "^%s*([^%*%s]+)%*?(%d*)%s*$")
            if id then
                table.insert(list, lootEntry(id, tonumber(cnt) or 1))
            end
        end
    end

    local function sumValue(list)
        local total = 0
        for _, it in ipairs(list or {}) do total += tonumber(it.value) or 0 end
        return total
    end

    local function cargoInfo(key)
        local list = type(CargoKinds) == "table" and type(CargoKinds.LIST) == "table"
            and CargoKinds.LIST
        local info = list and list[key]
        if type(info) == "table" then
            return info.name or prettify(key), tonumber(info.exchange), info.rarity
        end
        return prettify(key), nil, nil
    end

    local function getCharacter(p)
        local ch = p and p.Character
        if not ch then return nil, nil, nil end
        return ch, ch:FindFirstChildOfClass("Humanoid"), ch:FindFirstChild("HumanoidRootPart")
    end

    local function dalyRole(p)
        local r = p:GetAttribute("RRRole")
        if r == "Criminal" or r == "Police" then return r end
        return "Citizen"
    end

    local roleColors = {
        Criminal = Color3.fromRGB(255, 60, 60),
        Police = Color3.fromRGB(60, 130, 255),
        Citizen = Color3.fromRGB(70, 220, 100),
    }

    local function screenDist(worldPos)
        local c = cam()
        if not c then return math.huge end
        local sp = c:WorldToViewportPoint(worldPos)
        if sp.Z <= 0 then return math.huge end
        local vp = c.ViewportSize
        return (Vector2.new(sp.X, sp.Y) - Vector2.new(vp.X / 2, vp.Y / 2)).Magnitude
    end

    local function distText(d)
        if d < 50 then return math.floor(d) end
        if d < 300 then return math.floor(d / 5) * 5 end
        return math.floor(d / 10) * 10
    end

    local function corner(r) return dnew("UICorner", { CornerRadius = UDim.new(0, r) }) end

    local function isPress(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch
    end
    local function isMoveOf(i, held)
        if not held then return false end
        if held.UserInputType == Enum.UserInputType.Touch then return i == held end
        return i.UserInputType == Enum.UserInputType.MouseMovement
    end
    local function isReleaseOf(i, held)
        if not held then return false end
        if held.UserInputType == Enum.UserInputType.Touch then return i == held end
        return i.UserInputType == Enum.UserInputType.MouseButton1
    end

    ---------------------------------------------------------------
    -- inventory data (from the daly core)
    ---------------------------------------------------------------
    local BAG_ATTRS = { "RRInv", "RRPockets" }
    local GEAR_ATTRS = {
        "RREq_weapon_0", "RREq_weapon_1", "RREq_vest", "RREq_belt", "RREq_backpack",
    }
    local STASH_ATTRS = {
        "RRStore", "LSStore", "LSStore2", "LSStore3", "LSStore4", "LSStore5", "LSStore6",
        "LSStore7",
    }
    local TRUNK_ATTRS = { "RRTrunk" }

    local LootState = {}
    local ListCache = setmetatable({}, { __mode = "k" })
    local BagInfo = setmetatable({}, { __mode = "k" })

    local function playerList(plr, mode)
        local attrs = mode == "Trunk" and TRUNK_ATTRS or STASH_ATTRS
        local rawParts = {}
        for _, a in ipairs(attrs) do
            rawParts[#rawParts + 1] = tostring(plr:GetAttribute(a) or "")
        end
        local isTrunk = mode == "Trunk"
        local cargo = isTrunk and plr:GetAttribute("RRTrunkCargo") or nil
        local cash = (mode == "Stash" and tonumber(plr:GetAttribute("LSStash"))) or 0
        local raw = table.concat(rawParts, "|") .. "|" .. tostring(cargo) .. "|" .. cash

        local cache = ListCache[plr]
        if not cache then cache = {}; ListCache[plr] = cache end
        local hit = cache[mode]
        if hit and hit.raw == raw then return hit end

        local items = {}
        for _, a in ipairs(attrs) do parseInv(plr:GetAttribute(a), items) end
        if type(cargo) == "string" and cargo ~= "" then
            local cname, cvalue, crarity = cargoInfo(cargo)
            table.insert(items, {
                id = cargo, name = "Cargo: " .. cname, count = 1,
                value = cvalue or 0, info = { rarity = crarity },
                cargo = cname, cargoValue = cvalue,
            })
        end
        local last = items[#items]
        local cargoValue = last and last.cargo and last.value or 0
        local out = {
            raw = raw, items = items, value = sumValue(items), cash = cash, cargo = cargo,
            itemsValue = sumValue(items) - cargoValue,
        }
        cache[mode] = out
        return out
    end

    local function pollInventories()
        local now = os.clock()
        for _, plr in ipairs(Players:GetPlayers()) do
            local st = LootState[plr]
            if not st then
                st = { recent = {} }
                LootState[plr] = st
            end
            local ch = plr.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            if root then st.pos = root.Position end

            local rawParts = {}
            for _, a in ipairs(BAG_ATTRS) do
                rawParts[#rawParts + 1] = tostring(plr:GetAttribute(a) or "")
            end
            for _, a in ipairs(GEAR_ATTRS) do
                rawParts[#rawParts + 1] = tostring(plr:GetAttribute(a) or "")
            end
            local joined = table.concat(rawParts, "|")
            if joined ~= st.raw then
                st.raw = joined
                local bagItems = {}
                for _, a in ipairs(BAG_ATTRS) do parseInv(plr:GetAttribute(a), bagItems) end
                local items = {}
                for _, it in ipairs(bagItems) do table.insert(items, it) end
                for _, a in ipairs(GEAR_ATTRS) do parseInv(plr:GetAttribute(a), items) end
                st.bagValue = sumValue(bagItems)
                if #items > 0 then
                    st.items = items
                    table.insert(st.recent, { items = items, total = sumValue(items), at = now })
                    if #st.recent > 4 then table.remove(st.recent, 1) end
                elseif st.items and #st.items > 0 then
                    local best
                    for _, rec in ipairs(st.recent) do
                        if now - rec.at < 3 and (not best or #rec.items > #best.items) then
                            best = rec
                        end
                    end
                    local src = best or { items = st.items, total = sumValue(st.items) }
                    st.pending = {
                        items = src.items, total = src.total, pos = st.pos, at = now,
                        name = plr.DisplayName,
                    }
                    st.items = {}
                    st.recent = {}
                end
            end
        end
    end

    local function claimBag(part)
        local pos = part.Position
        local bestState, bestDist, bestPending
        for _, st in pairs(LootState) do
            local pend = st.pending
            if pend and pend.pos and os.clock() - pend.at < 8 then
                local d = (pend.pos - pos).Magnitude
                if d < 30 and (not bestDist or d < bestDist) then
                    bestDist, bestState, bestPending = d, st, pend
                end
            end
        end
        if bestPending then
            bestState.pending = nil
            BagInfo[part] = {
                owner = bestPending.name, items = bestPending.items, total = bestPending.total,
            }
            return true
        end
        return false
    end

    track(Players.PlayerRemoving:Connect(function(p)
        task.delay(10, function() LootState[p] = nil end)
    end))

    ---------------------------------------------------------------
    -- loot data
    ---------------------------------------------------------------
    local SPOTS = {
        bank_gold = { "Bank Gold", 3 }, lootobj_gold = { "Gold", 3 },
        bank_cash = { "Bank Cash", 3 }, bank_cash_1 = { "Bank Cash", 3 },
        bank_cell = { "Deposit Box", 3 }, safe = { "Safe", 3 }, atm = { "ATM", 3 },
        weapon_case = { "Weapon Case", 3 }, crate_jewelry = { "Jewelry Crate", 3 },
        jewelry_01 = { "Jewelry", 3 }, jewelry_02 = { "Jewelry", 3 }, jewelry_03 = { "Jewelry", 3 },
        earrings = { "Earrings", 3 }, necklace = { "Necklaces", 3 }, rings = { "Rings", 3 },
        watches = { "Watches", 3 }, lootobj_picture = { "Painting", 3 },
        electronics_01 = { "Electronics", 2 }, electronics_02 = { "Electronics", 2 },
        crate_carparts = { "Car Parts", 2 }, shelving_carparts = { "Car Parts", 2 },
        equipment = { "Equipment", 2 }, grenades = { "Grenades", 2 }, ammo = { "Ammo", 2 },
        lootobj_antique = { "Antique", 2 }, cash_register = { "Cashbox", 2 },
        table_statues = { "Statue", 2 }, vase = { "Vase", 2 },
    }
    local SPOT_MIN_TIER = { High = 3, ["High + Mid"] = 2 }
    local TIER_COLORS = {
        Color3.fromRGB(200, 200, 200), Color3.fromRGB(80, 230, 120), Color3.fromRGB(255, 213, 0),
    }
    local LOOT_CAT = {
        item  = function() return CFG.LootESP and (CFG.LootDropped or CFG.LootPlaced) end,
        bag   = function() return CFG.LootESP and CFG.LootBags end,
        cargo = function() return CFG.LootESP and CFG.LootCargo end,
        spot  = function() return CFG.SpotESP end,
        power = function() return CFG.SecurityESP end,
        cam   = function() return CFG.SecurityESP end,
        poi   = function() return CFG.POIESP end,
    }

    ---------------------------------------------------------------
    -- loot folder + tracking
    ---------------------------------------------------------------
    local LootFolder = Instance.new("Folder")
    LootFolder.Name = "DalyLoot"
    LootFolder.Parent = workspace

    local tracked = {}
    local openBagViewer, bagKey

    local function buildLabel(inst, rec)
        local kind, adornee, isBag = rec.kind, rec.adornee, rec.isBag
        local gui = dnew("BillboardGui", {
            Name = kind, Adornee = adornee, AlwaysOnTop = true, LightInfluence = 0,
            Size = TOUCH and UDim2.fromOffset(220, isBag and 16 or 13)
                or UDim2.fromOffset(240, isBag and 20 or 15),
            StudsOffsetWorldSpace = Vector3.new(0, isBag and 2.4 or 1.3, 0),
            MaxDistance = CFG.LootDistance, Enabled = false, Parent = LootFolder,
        })
        local label = dnew("TextLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = BG, BackgroundTransparency = isBag and 0.15 or 0.4,
            BorderSizePixel = 0, Text = "", TextColor3 = TEXT,
            TextSize = TOUCH and (isBag and 9 or 8) or (isBag and 11 or 10),
            Font = Enum.Font.GothamBold, Parent = gui,
        }, {
            corner(TOUCH and 4 or 5),
            dnew("UIPadding", {
                PaddingLeft = UDim.new(0, TOUCH and 4 or 5),
                PaddingRight = UDim.new(0, TOUCH and 4 or 5),
            }),
        })
        local outline = dnew("UIStroke", {
            Color = Color3.fromRGB(255, 213, 0), Thickness = isBag and 1.5 or 1,
            Transparency = isBag and 0 or 0.45,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = label,
        })
        local hit
        if isBag then
            hit = dnew("TextButton", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
                Visible = menuOpen, Parent = label,
            })
            hit.Activated:Connect(function()
                if menuOpen then openBagViewer(inst) end
            end)
        end
        gui.Active = isBag and menuOpen
        local ring
        if kind == "power" then
            local r = tonumber(inst:GetAttribute("Radius")) or 0
            if r > 0 then
                ring = dnew("CylinderHandleAdornment", {
                    Adornee = adornee, Radius = r, InnerRadius = math.max(r - 0.8, 0),
                    Height = 0.3,
                    CFrame = CFrame.new(0, -adornee.Size.Y / 2, 0) * CFrame.Angles(math.rad(90), 0, 0),
                    Color3 = Color3.fromRGB(255, 200, 40), Transparency = 0.35,
                    AlwaysOnTop = false, ZIndex = 1, Visible = false, Parent = LootFolder,
                })
            end
        end
        rec.gui, rec.label, rec.hit, rec.ring, rec.outline = gui, label, hit, ring, outline
        rec.on, rec.maxD, rec.text, rec.shownColor = false, CFG.LootDistance, nil, nil
    end

    local function trackLoot(inst, kind)
        if tracked[inst] then return end
        local k = kind
        local parentName = inst.Parent and inst.Parent.Name
        if not k then
            if (inst.Name == "RRDroppedItem" or inst.Name == "RRPlacedItem") and inst:IsA("BasePart") then
                k = "item"
            elseif parentName == "RRDeathBags" and inst:IsA("BasePart") then
                k = "bag"
            elseif parentName == "RRCargo" and inst:IsA("Model") then
                k = "cargo"
            end
        end
        if not k then return end
        local part = inst
        if inst:IsA("Model") then
            part = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
        elseif not inst:IsA("BasePart") then
            part = inst:FindFirstAncestorWhichIsA("BasePart")
        end
        if not part then return end
        local isBag = k == "bag"
        if isBag then
            task.spawn(function()
                for _ = 1, 80 do
                    if not inst.Parent or BagInfo[inst] or claimBag(inst) then return end
                    task.wait(0.1)
                end
            end)
        end
        tracked[inst] = { kind = k, adornee = part, isBag = isBag }
    end

    local function untrackLoot(inst)
        local rec = tracked[inst]
        if not rec then return end
        if rec.gui then rec.gui:Destroy() end
        if rec.ring then rec.ring:Destroy() end
        tracked[inst] = nil
    end

    local function updateLootLabel(inst, rec)
        if not LOOT_CAT[rec.kind]() then
            if rec.on then
                rec.on = false
                rec.gui.Enabled = false
                if rec.ring then rec.ring.Visible = false end
            end
            return
        end

        local c = cam()
        local maxD = rec.kind == "poi" and 6000 or CFG.LootDistance
        if rec.gui and rec.maxD ~= maxD then
            rec.maxD = maxD
            rec.gui.MaxDistance = maxD
        end
        if c and rec.adornee and rec.adornee.Parent
            and (rec.adornee.Position - c.CFrame.Position).Magnitude > maxD + 200 then
            return
        end

        local on = true
        if rec.kind == "item" then
            local item = inst:GetAttribute("Item")
            local count = tonumber(inst:GetAttribute("Count")) or 1
            local key = tostring(item) .. "*" .. count
            if key ~= rec.key then
                rec.key = key
                rec.entry = item and lootEntry(item, count) or nil
                if rec.entry then
                    local e = rec.entry
                    rec.base = e.name .. (e.count > 1 and " ×" .. e.count or "") .. "  "
                        .. fmtMoney(e.value)
                    rec.color = rarityColor(e.info and e.info.rarity)
                end
            end
            on = rec.entry ~= nil and rec.entry.value >= (CFG.LootMinValue or 0)
                and (inst.Name == "RRDroppedItem" and CFG.LootDropped
                    or inst.Name == "RRPlacedItem" and CFG.LootPlaced)
        elseif rec.kind == "bag" then
            local bag = BagInfo[inst]
            local key = bagKey(inst)
            if key ~= rec.key then
                rec.key = key
                local opened = inst:GetAttribute("RROpenAt") ~= nil
                rec.base = "BAG  ·  " .. (bag and bag.owner .. "  ·  " .. fmtMoney(bag.total) or "?")
                    .. (opened and "  ·  opened" or "")
                rec.color = Color3.fromRGB(255, 213, 0)
            end
            on = CFG.LootBags and bag ~= nil
        elseif rec.kind == "cargo" then
            local cargo = inst:GetAttribute("Cargo") or inst.Name:gsub("^Cargo_", "")
            if rec.key ~= cargo then
                rec.key = cargo
                local name, value, rarity = cargoInfo(cargo)
                rec.base = "CARGO  ·  " .. name .. (value and "  " .. fmtMoney(value) or "")
                rec.color = rarity and rarityColor(rarity) or Color3.fromRGB(255, 160, 60)
            end
            on = CFG.LootCargo
        else
            local text, color
            if rec.kind == "spot" then
                local node = inst:GetAttribute("Node")
                local spot = SPOTS[node]
                local tier = spot and spot[2] or 0
                local emptyAt = tonumber(inst:GetAttribute("RREmptyUntil"))
                local left = emptyAt and math.ceil(emptyAt - workspace:GetServerTimeNow()) or 0
                local ready = left <= 0
                on = CFG.SpotESP and spot ~= nil
                    and tier >= (SPOT_MIN_TIER[CFG.SpotTier] or 3)
                    and (ready or not CFG.SpotReadyOnly)
                if on then
                    text = spot[1] .. "  ·  "
                        .. (ready and "READY" or string.format("%d:%02d", math.floor(left / 60), left % 60))
                    color = ready and TIER_COLORS[tier] or TEXT_DIM
                end
            elseif rec.kind == "power" then
                local alarm = inst:GetAttribute("RRAlarmOn") == true
                text = "POWER BOX" .. (alarm and "  ·  ALARM ON" or "")
                color = alarm and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(255, 200, 40)
                on = CFG.SecurityESP
            elseif rec.kind == "cam" then
                local lamp = inst:FindFirstChild("RRCamLamp")
                local liveCam = not (lamp and lamp.Transparency >= 1)
                text = liveCam and "CAMERA" or "CAMERA OFF"
                color = liveCam and Color3.fromRGB(255, 70, 70) or TEXT_DIM
                on = CFG.SecurityESP
            elseif rec.kind == "poi" then
                text = rec.poiName or "?"
                if rec.poiCash then
                    local cash = tonumber(inst:GetAttribute("RRVanCash")) or 0
                    text = text .. (cash > 0 and "  ·  " .. fmtMoney(cash) or "")
                end
                color = Color3.fromRGB(120, 200, 255)
                on = CFG.POIESP
            end
            if text then rec.base = text end
            if color then rec.color = color end
        end

        on = on and true or false
        if on and not rec.gui then buildLabel(inst, rec) end
        if not rec.gui then return end

        if rec.on ~= on then
            rec.on = on
            rec.gui.Enabled = on
            if rec.ring then rec.ring.Visible = on end
        end

        local maxD2 = rec.kind == "poi" and 6000 or CFG.LootDistance
        if rec.maxD ~= maxD2 then
            rec.maxD = maxD2
            rec.gui.MaxDistance = maxD2
        end

        if on and rec.base then
            local text = rec.base
            local c2, ad = cam(), rec.adornee
            if c2 and ad and ad.Parent then
                local d = (ad.Position - c2.CFrame.Position).Magnitude
                if d > maxD2 + 200 then return end
                text = text .. "  ·  " .. distText(d) .. "m"
            end
            if rec.text ~= text then
                rec.text = text
                rec.label.Text = text
            end
            if rec.color and rec.shownColor ~= rec.color then
                rec.shownColor = rec.color
                rec.label.TextColor3 = rec.color
                if rec.outline then rec.outline.Color = rec.color end
            end
        end
    end

    ---------------------------------------------------------------
    -- item panel factory (bag viewer / live inventory / player windows)
    ---------------------------------------------------------------
    local VIEW_COLS, VIEW_SLOT, VIEW_GAP = 6, 40, 4
    local VIEW_W = 16 + VIEW_COLS * VIEW_SLOT + (VIEW_COLS - 1) * VIEW_GAP

    local function itemDetail(item)
        local count = item.count > 1 and " ×" .. item.count or ""
        local hex = rarityColor(item.info and item.info.rarity):ToHex()
        return string.format('<font color="#%s"><b>%s</b></font>%s  ·  %s',
            hex, item.name, count, fmtMoney(item.value))
    end

    local function newItemPanel(spec)
        local interactive = spec.interactive
        local frame = dnew("Frame", {
            Name = spec.name, AnchorPoint = spec.anchor, Position = spec.position,
            Size = UDim2.fromOffset(VIEW_W, 200), BackgroundColor3 = BG,
            BackgroundTransparency = interactive and 0 or 0.08, BorderSizePixel = 0,
            Visible = false, ZIndex = 20, Parent = dalyGui,
        }, { corner(10), dnew("UIStroke", { Color = ACCENT_DIM, Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
        local scale = dnew("UIScale", { Parent = frame })
        local header = dnew("Frame", {
            Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = PANEL,
            BorderSizePixel = 0, ZIndex = 20, Parent = frame,
        }, { corner(10) })
        local title = dnew("TextLabel", {
            Size = UDim2.new(1, interactive and -130 or -100, 1, 0),
            Position = UDim2.fromOffset(10, 0), BackgroundTransparency = 1, Text = "",
            TextColor3 = TEXT, TextSize = 13, Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            RichText = true, ZIndex = 21, Parent = header,
        })
        local total = dnew("TextLabel", {
            Size = UDim2.fromOffset(84, 34),
            Position = UDim2.new(1, interactive and -122 or -92, 0, 0),
            BackgroundTransparency = 1, Text = "", TextColor3 = Color3.fromRGB(255, 213, 0),
            TextSize = 13, Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 21, Parent = header,
        })
        local sub = dnew("TextLabel", {
            Size = UDim2.new(1, -20, 0, 18), Position = UDim2.fromOffset(10, 36),
            BackgroundTransparency = 1, Text = "", TextColor3 = TEXT_DIM, TextSize = 11,
            Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 21, Parent = frame,
        })
        local grid = dnew(interactive and "ScrollingFrame" or "Frame", {
            Position = UDim2.fromOffset(8, 56), Size = UDim2.new(1, -16, 0, VIEW_SLOT),
            BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true,
            ZIndex = 21, Parent = frame,
        }, {
            dnew("UIGridLayout", {
                CellSize = UDim2.fromOffset(VIEW_SLOT, VIEW_SLOT),
                CellPadding = UDim2.fromOffset(VIEW_GAP, VIEW_GAP),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        if interactive then
            grid.ScrollBarThickness = TOUCH and 4 or 3
            grid.ScrollBarImageColor3 = ACCENT_DIM
            grid.CanvasSize = UDim2.new()
            grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
            grid.ScrollingDirection = Enum.ScrollingDirection.Y
        end
        local footer = dnew("TextLabel", {
            Size = UDim2.new(1, -20, 0, 22), Position = UDim2.new(0, 10, 1, -26),
            BackgroundTransparency = 1, Text = "", TextColor3 = TEXT_DIM, TextSize = 11,
            Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, RichText = true, ZIndex = 21, Parent = frame,
        })
        local empty = dnew("TextLabel", {
            Position = UDim2.fromOffset(8, 56), Size = UDim2.new(1, -16, 0, 50),
            BackgroundTransparency = 1, Text = "", TextColor3 = TEXT_DIM, TextSize = 12,
            TextWrapped = true, Font = Enum.Font.Gotham, Visible = false, ZIndex = 22, Parent = frame,
        })

        local api = {}
        if interactive then
            local s = TOUCH and 32 or 26
            dnew("TextButton", {
                Size = UDim2.fromOffset(s, s), Position = UDim2.new(1, -(s + 4), 0.5, -s / 2),
                BackgroundColor3 = PANEL_HI, AutoButtonColor = false, Text = "×",
                TextColor3 = TEXT, TextSize = 15, Font = Enum.Font.GothamBold,
                BorderSizePixel = 0, ZIndex = 22, Parent = header,
            }, { corner(7) }).Activated:Connect(function()
                if api.onClose then api.onClose() end
                frame.Visible = false
            end)
        end

        local function slot(item, order, more)
            local rc = rarityColor(item.info and item.info.rarity)
            local cell = dnew(interactive and "TextButton" or "Frame", {
                Name = "Slot", BackgroundColor3 = PANEL_HI, BorderSizePixel = 0,
                LayoutOrder = order, ZIndex = 22, Parent = grid,
            }, {
                corner(6),
                dnew("UIStroke", { Color = rc, Thickness = 1.5, Transparency = 0.15,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
            })
            if interactive then cell.AutoButtonColor = false; cell.Text = "" end
            if more then
                dnew("TextLabel", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "+" .. more,
                    TextColor3 = TEXT, TextSize = 13, Font = Enum.Font.GothamBold,
                    ZIndex = 23, Parent = cell,
                })
                return
            end
            local rect = item.info and item.info.rect
            local sheet = item.info and item.info.sheet
                or (type(LootData) == "table" and LootData.ICONS or nil)
            if type(rect) == "table" and rect[4] and sheet then
                dnew("ImageLabel", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1, -6, 1, -6), BackgroundTransparency = 1, Image = sheet,
                    ImageRectOffset = Vector2.new(rect[1], rect[2]),
                    ImageRectSize = Vector2.new(rect[3], rect[4]),
                    ScaleType = Enum.ScaleType.Fit, ZIndex = 23, Parent = cell,
                })
            else
                dnew("TextLabel", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1, -4, 1, -4), BackgroundTransparency = 1, Text = item.name,
                    TextColor3 = rc, TextScaled = true, TextWrapped = true,
                    Font = Enum.Font.GothamBold, ZIndex = 23, Parent = cell,
                }, { dnew("UITextSizeConstraint", { MaxTextSize = 9 }) })
            end
            if item.count > 1 then
                dnew("TextLabel", {
                    AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -2, 1, -1),
                    Size = UDim2.fromOffset(36, 11), BackgroundTransparency = 1,
                    Text = "×" .. (item.count >= 1000 and shortMoney(item.count):sub(2) or item.count),
                    TextColor3 = TEXT, TextStrokeTransparency = 0.3, TextSize = 10,
                    Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Right,
                    ZIndex = 24, Parent = cell,
                })
            end
            if interactive then
                cell.Activated:Connect(function() footer.Text = itemDetail(item) end)
                cell.MouseEnter:Connect(function() footer.Text = itemDetail(item) end)
            end
        end

        function api.fit()
            if not TOUCH then scale.Scale = 0.9; return end
            local c = cam()
            if not c then return end
            local vp = c.ViewportSize
            local h = frame.Size.Y.Offset
            local s = math.min(vp.Y * spec.heightShare / h, vp.X * 0.3 / VIEW_W, spec.phoneMax or 0.6)
            scale.Scale = math.clamp(s * 0.9, 0.4, 1)
        end

        function api.show(data)
            for _, ch in ipairs(grid:GetChildren()) do
                if ch.Name == "Slot" then ch:Destroy() end
            end
            local items = table.clone(data.items or {})
            table.sort(items, function(a, b) return a.value > b.value end)
            local cap = interactive and math.huge or spec.maxRows * VIEW_COLS
            for i, item in ipairs(items) do
                if i == cap and #items > cap then
                    slot(item, i, #items - cap + 1)
                    break
                end
                slot(item, i)
            end
            title.Text = data.title or ""
            total.Text = data.total or ""
            sub.Text = data.sub or ""
            empty.Visible = #items == 0
            empty.Text = data.emptyText or ""
            footer.Text = data.footer
                or (#items > 0 and interactive
                    and (TOUCH and "Tap an item for details" or "Hover an item for details") or "")
            local rows = math.clamp(math.ceil(#items / VIEW_COLS), 1, spec.maxRows)
            local h = rows * VIEW_SLOT + (rows - 1) * VIEW_GAP + (#items == 0 and 10 or 0)
            grid.Size = UDim2.new(1, -16, 0, h)
            if interactive then grid.CanvasPosition = Vector2.zero end
            frame.Size = UDim2.fromOffset(VIEW_W, 56 + h + 32)
            api.fit()
            frame.Visible = true
        end

        function api.hide() frame.Visible = false end
        api.frame = frame

        local held, startPos, startFrame
        header.InputBegan:Connect(function(i)
            if isPress(i) and not held and (not spec.canDrag or spec.canDrag()) then
                held, startPos, startFrame = i, i.Position, frame.Position
            end
        end)
        track(UIS.InputChanged:Connect(function(i)
            if isMoveOf(i, held) then
                local d = i.Position - startPos
                frame.Position = UDim2.new(startFrame.X.Scale, startFrame.X.Offset + d.X,
                    startFrame.Y.Scale, startFrame.Y.Offset + d.Y)
            end
        end))
        track(UIS.InputEnded:Connect(function(i)
            if isReleaseOf(i, held) then held = nil end
        end))

        return api
    end

    ---------------------------------------------------------------
    -- bag viewer + player windows
    ---------------------------------------------------------------
    local Viewer = newItemPanel({
        name = "BagViewer", anchor = Vector2.new(0.5, 0), position = UDim2.new(0.5, 0, 0, 60),
        maxRows = TOUCH and 3 or 4, heightShare = 0.42, phoneMax = 0.6, interactive = true,
    })

    local viewerBag, viewerKey
    local viewPlayer

    bagKey = function(inst)
        return tostring(BagInfo[inst]) .. "|" .. tostring(inst:GetAttribute("RROpenAt") ~= nil)
    end

    local function closeViewer()
        Viewer.hide()
        viewerBag, viewerKey = nil, nil
    end

    local function renderViewer()
        if not viewerBag then return end
        local info = BagInfo[viewerBag]
        viewerKey = bagKey(viewerBag)
        local bits = {}
        local role = viewerBag:GetAttribute("RRBagRole")
        if role then table.insert(bits, tostring(role)) end
        if info then table.insert(bits, #info.items .. " items") end
        if viewerBag:GetAttribute("RROpenAt") then
            table.insert(bits, "opened · some items may be taken")
        end
        Viewer.show({
            title = "BAG  ·  " .. (info and info.owner or "Unknown"),
            total = info and fmtMoney(info.total) or "",
            sub = table.concat(bits, "  ·  "),
            items = info and info.items or {},
            emptyText = info and "Empty bag"
                or "Contents unknown: this bag dropped before the script was running.",
        })
    end

    Viewer.onClose = function() viewerBag, viewerKey = nil, nil end

    openBagViewer = function(inst)
        if Viewer.frame.Visible and viewerBag == inst then return closeViewer() end
        viewPlayer = nil
        viewerBag = inst
        renderViewer()
    end

    local function playerSummary(player, mode, pre)
        local role = dalyRole(player)
        local name = string.format('<font color="#%s">%s</font>', roleColors[role]:ToHex(),
            player.DisplayName)

        if mode == "Carried" then
            local st = LootState[player]
            local items = st and st.items or {}
            local bagVal = st and st.bagValue or 0
            local gear = sumValue(items)
            local cash = tonumber(player:GetAttribute("RRDirtyCash")) or 0
            local bits = { role, #items .. " items", "bag " .. fmtMoney(bagVal),
                "gear " .. fmtMoney(gear - bagVal) }
            if cash > 0 then table.insert(bits, "cash " .. fmtMoney(cash)) end
            return {
                title = name .. "  ·  CARRIED", total = fmtMoney(gear + cash),
                sub = table.concat(bits, "  ·  "), items = items,
                emptyText = "Carrying nothing",
            }
        end

        local list = pre or playerList(player, mode)
        if mode == "Trunk" then
            local bits = { role, #list.items .. " in trunk" }
            if type(list.cargo) == "string" and list.cargo ~= "" then
                table.insert(bits, "cargo " .. cargoInfo(list.cargo))
            end
            return {
                title = name .. "  ·  TRUNK", total = fmtMoney(list.value),
                sub = table.concat(bits, "  ·  "), items = list.items,
                emptyText = "Trunk is empty",
            }
        end
        local bits = { role, #list.items .. " items in stash" }
        if list.cash > 0 then table.insert(bits, "cash " .. fmtMoney(list.cash)) end
        return {
            title = name .. "  ·  STASH", total = fmtMoney(list.value + list.cash),
            sub = table.concat(bits, "  ·  "), items = list.items, emptyText = "Stash is empty",
        }
    end

    local function showPlayerWindow()
        if not viewPlayer then return end
        if not viewPlayer.player.Parent then
            viewPlayer = nil
            Viewer.hide()
            return
        end
        local data = playerSummary(viewPlayer.player, viewPlayer.mode)
        local st = LootState[viewPlayer.player]
        local raw = st and st.raw or ""
        local raw2 = viewPlayer.mode ~= "Carried"
            and playerList(viewPlayer.player, viewPlayer.mode).raw or ""
        viewPlayer.key = raw .. "|" .. raw2 .. "|"
            .. tostring(viewPlayer.player:GetAttribute("RRDirtyCash"))
        Viewer.show(data)
    end

    local function openPlayerWindow(player, mode)
        if Viewer.frame.Visible and viewPlayer and viewPlayer.player == player
            and viewPlayer.mode == mode then
            viewPlayer = nil
            return Viewer.hide()
        end
        viewerBag, viewerKey = nil, nil
        viewPlayer = { player = player, mode = mode }
        showPlayerWindow()
    end

    ---------------------------------------------------------------
    -- live inventory panel
    ---------------------------------------------------------------
    local InvPanel = newItemPanel({
        name = "LiveInventory", anchor = Vector2.new(1, 0), position = UDim2.new(1, -12, 0, 150),
        maxRows = 3, heightShare = 0.3, phoneMax = 0.58, interactive = false,
        canDrag = function() return menuOpen end,
    })

    local invTarget, invKey, invSeenAt = nil, nil, 0

    local function pickInvTarget()
        local t = target
        if t and t.p and t.p.Parent and getCharacter(t.p) then return t.p end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local best, bestScore = nil, math.max(CFG.SilentFov or 0, 160)
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then
                local c, _, r = getCharacter(plr)
                local head = c and c:FindFirstChild("Head")
                if head and (not root or (r.Position - root.Position).Magnitude <= 2000) then
                    local d = screenDist(head.Position)
                    if d < bestScore then bestScore, best = d, plr end
                end
            end
        end
        return best
    end

    local function refreshInvPanel()
        if not CFG.LiveInventory then
            if InvPanel.frame.Visible then InvPanel.hide() end
            invTarget, invKey = nil, nil
            return
        end

        local t = pickInvTarget()
        if t then
            invTarget, invSeenAt = t, os.clock()
        elseif invTarget and (os.clock() - invSeenAt > 1.5 or not invTarget.Parent) then
            invTarget = nil
        end

        if not invTarget then
            if InvPanel.frame.Visible then InvPanel.hide() end
            invKey = nil
            return
        end

        local st = LootState[invTarget]
        local cash = tonumber(invTarget:GetAttribute("RRDirtyCash")) or 0
        local mode = CFG.LivePanelMode
        local isDeep = mode == "Stash" or mode == "Trunk"
        local deep = isDeep and playerList(invTarget, mode) or nil
        local key = tostring(invTarget) .. "|" .. tostring(st and st.raw) .. "|" .. cash
            .. "|" .. tostring(menuOpen) .. "|" .. mode .. "|" .. (deep and deep.raw or "")
        if key == invKey and InvPanel.frame.Visible then return end
        invKey = key

        local footerText = menuOpen and "Drag the header to move this panel" or ""

        if isDeep then
            local data = playerSummary(invTarget, mode, deep)
            data.footer = footerText
            InvPanel.show(data)
            return
        end

        local items = st and st.items or {}
        local bagVal = st and st.bagValue or 0
        local total = sumValue(items)
        local role = dalyRole(invTarget)
        local bits = { role, #items .. " items", "bag " .. fmtMoney(bagVal),
            "gear " .. fmtMoney(total - bagVal) }
        if cash > 0 then table.insert(bits, "cash " .. fmtMoney(cash)) end
        InvPanel.show({
            title = string.format('<font color="#%s">%s</font>%s', roleColors[role]:ToHex(),
                invTarget.DisplayName, target and target.p == invTarget and "  ·  LOCK" or ""),
            total = fmtMoney(total + cash),
            sub = table.concat(bits, "  ·  "),
            items = items,
            emptyText = "Carrying nothing",
            footer = footerText,
        })
    end

    ---------------------------------------------------------------
    -- tracking hooks
    ---------------------------------------------------------------
    track(menu:GetPropertyChangedSignal("Visible"):Connect(function()
        for _, rec in pairs(tracked) do
            if rec.hit and rec.gui then
                rec.hit.Visible = menuOpen
                rec.gui.Active = menuOpen
            end
        end
    end))

    local function hookLootFolder(inst)
        if inst.Name == "RRDeathBags" or inst.Name == "RRCargo" then
            for _, ch in ipairs(inst:GetChildren()) do trackLoot(ch) end
            track(inst.ChildAdded:Connect(trackLoot))
        end
    end

    for _, inst in ipairs(workspace:GetChildren()) do
        pcall(trackLoot, inst)
        pcall(hookLootFolder, inst)
    end
    track(workspace.ChildAdded:Connect(function(child)
        pcall(trackLoot, child)
        pcall(hookLootFolder, child)
    end))

    do
        local cs = game:GetService("CollectionService")
        local POI = {
            RRTrader = function(i) return "TRADER  ·  " .. prettyId(i:GetAttribute("Shop") or "shop") end,
            RRVault = function() return "VAULT" end,
            RRCargoVan = function() return "CARGO VAN" end,
            RRHeliTerminal = function() return "HELI TERMINAL" end,
            RRHoldingCell = function() return "HOLDING CELL" end,
        }
        local function handle(tag, inst)
            if tag == "RRLootNode" then
                if SPOTS[inst:GetAttribute("Node")] then trackLoot(inst, "spot") end
            elseif tag == "RRAlarmBox" then
                trackLoot(inst, "power")
            elseif tag == "RRCamera" then
                trackLoot(inst, "cam")
            elseif POI[tag] then
                trackLoot(inst, "poi")
                local rec = tracked[inst]
                if rec then
                    rec.poiName = POI[tag](inst)
                    rec.poiCash = tag == "RRCargoVan"
                end
            end
        end
        for _, tag in ipairs({ "RRLootNode", "RRAlarmBox", "RRCamera", "RRTrader", "RRVault",
            "RRCargoVan", "RRHeliTerminal", "RRHoldingCell" }) do
            for _, inst in ipairs(cs:GetTagged(tag)) do pcall(handle, tag, inst) end
            track(cs:GetInstanceAddedSignal(tag):Connect(function(i)
                pcall(handle, tag, i)
            end))
        end
    end

    local function nearestBag()
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local origin = root and root.Position or (cam() and cam().CFrame.Position)
        local best, bestD
        for inst, rec in pairs(tracked) do
            if rec.kind == "bag" and inst.Parent and BagInfo[inst] then
                local d = (inst.Position - origin).Magnitude
                if not bestD or d < bestD then bestD, best = d, inst end
            end
        end
        return best
    end

    ---------------------------------------------------------------
    -- main loot loop
    ---------------------------------------------------------------
    local LOOT_PER_FRAME = 40
    task.spawn(function()
        while dalyGui.Parent do
            local list = {}
            for inst in pairs(tracked) do list[#list + 1] = inst end
            for i, inst in ipairs(list) do
                local rec = tracked[inst]
                if rec then
                    if not inst.Parent or not inst:IsDescendantOf(workspace) then
                        untrackLoot(inst)
                    else
                        pcall(updateLootLabel, inst, rec)
                    end
                end
                if i % LOOT_PER_FRAME == 0 then task.wait() end
            end

            if Viewer.frame.Visible and viewerBag then
                if not viewerBag.Parent then closeViewer()
                elseif bagKey(viewerBag) ~= viewerKey then renderViewer() end
            end

            if Viewer.frame.Visible and viewPlayer then
                local st = LootState[viewPlayer.player]
                local raw = st and st.raw or ""
                local raw2 = viewPlayer.mode ~= "Carried"
                    and playerList(viewPlayer.player, viewPlayer.mode).raw or ""
                local p = viewPlayer.player
                if raw .. "|" .. raw2 .. "|" .. tostring(p:GetAttribute("RRDirtyCash")) ~= viewPlayer.key
                    or not p.Parent then
                    showPlayerWindow()
                end
            end

            pcall(pollInventories)
            pcall(refreshInvPanel)
            task.wait()
        end
    end)

    ---------------------------------------------------------------
    -- full bright
    ---------------------------------------------------------------
    local FB = { on = false, conns = {}, saved = {} }
    local LIGHTING = { Brightness = 2, ClockTime = 14, FogStart = 0, FogEnd = 100000,
        GlobalShadows = false, Ambient = Color3.fromRGB(150, 150, 150),
        OutdoorAmbient = Color3.fromRGB(150, 150, 150) }
    local ATM = { Density = 0, Haze = 0, Glare = 0 }

    local function fbApply(inst, props)
        local rec = {}
        FB.saved[inst] = rec
        for k, v in pairs(props) do
            local ok, orig = pcall(function() return inst[k] end)
            if ok then
                rec[k] = { orig = orig, value = v }
                pcall(function() inst[k] = v end)
            end
        end
        table.insert(FB.conns, inst.Changed:Connect(function(prop)
            local r = rec[prop]
            if r and inst[prop] ~= r.value then pcall(function() inst[prop] = r.value end) end
        end))
    end

    function FB.enable()
        if FB.on then return end
        FB.on = true
        local L = game:GetService("Lighting")
        fbApply(L, LIGHTING)
        local atm = L:FindFirstChildOfClass("Atmosphere")
        if atm then fbApply(atm, ATM) end
        table.insert(FB.conns, L.ChildAdded:Connect(function(ch)
            if FB.on and ch:IsA("Atmosphere") and not FB.saved[ch] then fbApply(ch, ATM) end
        end))
    end

    function FB.disable()
        if not FB.on then return end
        FB.on = false
        for _, c in ipairs(FB.conns) do pcall(function() c:Disconnect() end) end
        FB.conns = {}
        for inst, rec in pairs(FB.saved) do
            for k, r in pairs(rec) do pcall(function() inst[k] = r.orig end) end
        end
        FB.saved = {}
    end

    if CFG.Fullbright then pcall(FB.enable) end
    task.spawn(function()
        local last = nil
        while dalyGui.Parent do
            if CFG.Fullbright ~= last then
                last = CFG.Fullbright
                if CFG.Fullbright then pcall(FB.enable) else pcall(FB.disable) end
            end
            task.wait(0.25)
        end
    end)

    ---------------------------------------------------------------
    -- tabs: world / loot / inventory
    ---------------------------------------------------------------
    local pWorld = makePage("world")
    tab("world", "world")
    desc(pWorld, "map overlays: rob spots with ready timers, cameras and power boxes, traders and vaults, plus full bright.")
    section(pWorld, "rob spots")
    row(pWorld, "rob spots", "SpotESP", "labels every rob spot with its tier and cooldown timer.")
    choice(pWorld, "spot value", "SpotTier", { "High", "High + Mid" }, "high shows tier-3 spots only. high + mid adds tier 2.")
    row(pWorld, "only ready spots", "SpotReadyOnly", "hides spots that are still on cooldown.")
    section(pWorld, "security")
    row(pWorld, "cameras & power boxes", "SecurityESP", "marks live cameras and power boxes, red while the alarm is on.")
    section(pWorld, "map")
    row(pWorld, "traders / vault / van", "POIESP", "marks traders, the vault, the cargo van, heli terminal and holding cell.")
    section(pWorld, "lighting")
    row(pWorld, "full bright", "Fullbright", "flattens lighting so nothing hides in the dark. reverts when unloaded.")

    local pLoot = makePage("loot")
    tab("loot", "loot")
    desc(pLoot, "world loot labels and the death bag viewer.")
    section(pLoot, "loot labels")
    row(pLoot, "loot labels", "LootESP", "master switch for every loot label.")
    row(pLoot, "death bags", "LootBags", "yellow bag labels. click one with the menu open to see inside.")
    row(pLoot, "dropped items", "LootDropped", "items players dropped on death.")
    row(pLoot, "shop / house loot", "LootPlaced", "items placed in the world.")
    row(pLoot, "cargo", "LootCargo", "cargo crates and vans.")
    slider(pLoot, "min item value", "LootMinValue", 0, 20000, 0, "hides items worth less than this. uses real prices from the game's loot db.")
    slider(pLoot, "label distance", "LootDistance", 50, 3000, 0, "how far away labels still render.")
    section(pLoot, "what players carry")
    row(pLoot, "live inventory panel", "LiveInventory", "shows what the player nearest your crosshair is carrying. locks onto whoever silent aim has targeted.")
    choice(pLoot, "panel shows", "LivePanelMode", { "Carried", "Stash", "Trunk" }, "carried is their bag + gear live. stash and trunk read their saved storage.")
    section(pLoot, "death bag viewer")
    button(pLoot, "open nearest death bag", function()
        local bag = nearestBag()
        if bag then
            openBagViewer(bag)
        else
            showToast("no death bags right now")
        end
    end, "opens the closest bag without hunting for its label.")

    local pInv = makePage("inv")
    tab("inv", "inventory")
    desc(pInv, "everyone's inventory. click bag / trunk / stash to open that player's items.")
    local invList = dnew("Frame", {
        Position = UDim2.fromOffset(0, pageY[pInv] or 0), Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Parent = pInv,
    })
    dnew("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = invList })

    local invRows, invSig = {}, nil
    local function invMoney(v) return v > 0 and shortMoney(v) or "-" end

    local function invPill(parent, x, text, color, cb)
        local b = dnew("TextButton", {
            Size = UDim2.fromOffset(74, 26), Position = UDim2.new(1, x, 0.5, -13),
            BackgroundColor3 = PANEL_HI, AutoButtonColor = false, Text = text,
            TextColor3 = color, TextSize = 11, Font = Enum.Font.GothamBold,
            BorderSizePixel = 0, Parent = parent,
        }, { corner(6) })
        b.Activated:Connect(cb)
        return b
    end

    local function renderInvTab()
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then
                local st = LootState[p]
                local carried = (st and st.items and sumValue(st.items) or 0)
                    + (tonumber(p:GetAttribute("RRDirtyCash")) or 0)
                local trunk = playerList(p, "Trunk")
                local stash = playerList(p, "Stash")
                table.insert(list, { p = p, carried = carried, trunk = trunk.value,
                    stash = stash.value + stash.cash })
            end
        end
        table.sort(list, function(a, b) return a.carried > b.carried end)

        local parts = {}
        for _, e in ipairs(list) do
            parts[#parts + 1] = e.p.UserId .. ":" .. dalyRole(e.p) .. ":" .. e.carried
        end
        local sig = table.concat(parts, ",")
        if sig == invSig then return end
        invSig = sig

        for _, r in ipairs(invRows) do r:Destroy() end
        invRows = {}

        for _, e in ipairs(list) do
            local p = e.p
            local rowf = dnew("Frame", { Size = UDim2.new(1, 0, 0, 38),
                BackgroundColor3 = PANEL, BorderSizePixel = 0, Parent = invList },
                { corner(8) })
            dnew("TextLabel", { Size = UDim2.new(1, -250, 1, 0), Position = UDim2.fromOffset(10, 0),
                BackgroundTransparency = 1, Text = p.DisplayName,
                TextColor3 = roleColors[dalyRole(p)], TextSize = 11,
                Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, Parent = rowf })
            invPill(rowf, -230, "Bag " .. invMoney(e.carried), TEXT, function()
                openPlayerWindow(p, "Carried")
            end)
            invPill(rowf, -152, "Trunk " .. invMoney(e.trunk), TEXT, function()
                openPlayerWindow(p, "Trunk")
            end)
            invPill(rowf, -74, "Stash " .. invMoney(e.stash), TEXT, function()
                openPlayerWindow(p, "Stash")
            end)
            table.insert(invRows, rowf)
        end
    end

    task.spawn(function()
        while dalyGui.Parent do
            pcall(renderInvTab)
            task.wait(1)
        end
    end)

    ---------------------------------------------------------------
    -- teardown — chains into morvix's kill switch
    ---------------------------------------------------------------
    local function dalyUnload()
        pcall(FB.disable)
        for inst in pairs(tracked) do pcall(untrackLoot, inst) end
        pcall(function() Viewer.frame:Destroy() end)
        pcall(function() InvPanel.frame:Destroy() end)
        pcall(function() LootFolder:Destroy() end)
        pcall(function() dalyGui:Destroy() end)
    end

    local prevKill = getgenv().MorvixLiteKill
    getgenv().MorvixLiteKill = function()
        pcall(dalyUnload)
        if prevKill then pcall(prevKill) end
    end

    print("[morvix] daly world/loot/inventory wired in (real data)")
end
