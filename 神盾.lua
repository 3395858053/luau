pcall(setfpscap, 240)
if not LPH_OBFUSCATED then
    LPH_ATTRIBUTES=function(...) end
    VM=LPH_ATTRIBUTES
    NONE=LPH_ATTRIBUTES
end
local function launch()
    LPH_ATTRIBUTES(VM(NONE))
    local source=[====[
return function(outerObfuscated,outerEnv)
local E=outerEnv

if not game:IsLoaded() then game.Loaded:Wait() end

local RS = game:GetService("ReplicatedStorage")
local PL = game:GetService("Players")
local RN = game:GetService("RunService")
local US = game:GetService("UserInputService")
local GS = game:GetService("GuiService")
local LT = game:GetService("Lighting")
local LP = assert(PL.LocalPlayer, "ByCcat: LocalPlayer unavailable")
local NewInstance, SpawnTask, WaitTask = Instance.new, task.spawn, task.wait
local GetIdentity = getthreadidentity or getidentity
local SetIdentity = setthreadidentity or setidentity
local EntryIdentity
if type(GetIdentity)=="function" then
    local ok,value=pcall(GetIdentity)
    if ok then EntryIdentity=value end
end
local function inEntryScope(fn,...)
    local before
    if EntryIdentity~=nil and type(SetIdentity)=="function" and type(GetIdentity)=="function" then
        local ok,value=pcall(GetIdentity)
        if ok then before=value if before~=EntryIdentity then pcall(SetIdentity,EntryIdentity) end end
    end
    local result=table.pack(pcall(fn,...))
    if before~=nil and before~=EntryIdentity then pcall(SetIdentity,before) end
    if not result[1] then error(result[2],0) end
    return table.unpack(result,2,result.n)
end
local V2, V3 = Vector2.new, Vector3.new
local C3, U2 = Color3.fromRGB, UDim2.fromOffset
local clamp, floor, abs = math.clamp, math.floor, math.abs
local clock = os.clock
local min, max, atan2 = math.min, math.max, math.atan2
local K = {
    Esp = false, Box = true, Bone = true, Name = true, TeamText = false,
    Hp = true, HpText = true, Armor = true, Weapon = true, Icon = true,
    Distance = true, TeamCheck = true, Bots = true, Arrows = false,
    BoxStyle = "Corner", MaxDistance = 350, TextSize = 11, EspHz = 30,
    VisibleColor = C3(136, 239, 178), HiddenColor = C3(243, 113, 137),
    AllyColor = C3(104, 178, 245), TextColor = C3(242, 242, 242),
    LowColor = C3(244, 78, 91), MidColor = C3(248, 207, 103),
    HighColor = C3(107, 228, 151), ArmorColor = C3(100, 174, 244),
    Aim = false, Rage = false, RageFire = false, Track = false, Trigger = false,
    AimMouse = false, Hold = false, Part = "head", Fov = 150, AimDistance = 140,
    Smooth = 5, Visible = true, SkipDowned = true, RageWall = true,
    AimLead = false, AimMarker = true, RageReload = true,
    Infinite = false, NoRecoil = false, NoSpread = false,
    Third = false, ThirdDistance = 7, ThirdSide = 1.5, ThirdHeight = 0.5,
    BodyFF = false, BodyColor = C3(255,255,255),
    DropEsp = true, DropOutline = true, DropImage = true, DropEnemy = true, DropUnknown = true,
    DropDistance = 180, DropLimit = 24, DropColor = C3(255, 211, 119),
    AmmoEsp = false, AmmoDistance = 55,
    TrackPriority = "准心", TrackDistance = 140, TrackFov = 180,
    Prediction = true, TriggerDelay = 0.08, FireInterval = 0.12,
    Circle = true, Cross = false, CircleColor = C3(151, 246, 189),
    CrossColor = C3(240, 240, 240), FovOn = false, FovValue = 80,
    Bright = false, NoFog = false, Grade = false,
    Skin = false, SkinChoice = "原皮", Guard = true,
    Tracers = true, TracerColor = C3(136, 239, 178), TracerWidth = 0.12,
    Spin = false, SpinSpeed = 2.5, SpinMode = "固定",
    HitLog = true, HitSound = "Skeet", HitVolume = 0.6,
    AutoLevel = true, AutoCheckin = true, AutoMission = true, AutoEvent = true,
}

local E = _G
if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then E = env end
end
local previous = rawget(E, "ByCcat")
if type(previous) == "table" and type(previous.Unload) == "function" then
    if type(previous.Tasks)=="table" then
        for key in pairs(previous.Tasks) do if type(key)=="thread" then previous.Tasks[key]=nil end end
    end
    local ok, result = pcall(previous.Unload)
    assert(ok and result ~= false, "ByCcat: previous unload failed")
end
local S = {
    RuntimeMode="engine-loaded", Ready = false, Dead = false, Focus = true, Conns = {}, Binds = {},
    Id = game:GetService("HttpService"):GenerateGUID(false), Version = "2.14", Build = "native-worker-20261220",
    Drops = {}, DropDirty = true, SkinCardConns = {}, SkinModelConns = {}, Counters = {},
    Pool = {}, Snapshots = {}, ById = {}, Characters = {}, Modules = {}, Controls = {},
    Env = {}, Tasks = {}, Pending = {}, Hooks = {}, OwnFire = false, Vis = {},
    TaskErrors = {}, BotLives = {}, BotSerial = 0,
    SkinScanQueued = false, SkinGeneration = 0, SkinScanAt = 0,
    SkinOwners = setmetatable({}, {__mode="k"}),
    View = {Active=false,AttributeSet=false},
    Body = {Parts={},Saved=setmetatable({}, {__mode="k"}),Conns={},Dirty=true},
    TriggerUid = nil, TriggerAt = 0,
    Trails = {}, Sounds = {}, Logs = {}, Shots = {}, ShotQueue = {}, ConfirmSeen = {},
    Shot = false, Source = {}, Owner = {}, Guard = nil, SkinParts = {},
    LifeConns = {}, Killed = {}, LiveBullets = {}, ShotContexts = setmetatable({}, {__mode="k"}),
    AutoRelease = 0, AutoRetry = 0, AutoShots = 0, FireGeneration = 0, SkinSelections = {},
    AimSamples = {}, SkinItem = false, ShotTarget = nil, AutoTarget = nil,
    Gui = nil, Window = nil, Library = nil, Errors = {},
}
E.ByCcat = S
local M, CT = S.Modules, S.Controls
local guardOn, restoreSkin, restoreRage, restoreAim, restoreFx
local observe, trail, updateRageHook, updateAimHook, refreshSkinOptions
local cancelLanding, clearCombat, queueReward, refreshSkinCards, requestSkinScan, updateWeaponMods, restoreWeaponMods
local restoreView, restoreBody, updateView, bodyStep, clearAmmoDrops, restoreEsp
S.ConfigValues = K

local function connect(signal, fn)
    local c = signal:Connect(fn)
    S.Conns[#S.Conns + 1] = c
    return c
end

local function deferOwn(fn,delay,name)
    if S.Dead then return nil end
    local token={Cancelled=false,Started=false,At=clock()+(delay or 0),Run=fn,Name=name or "async"}
    S.Tasks[token]=true
    S.Pending[#S.Pending+1]=token
    return token
end
local function startTaskPump()
    if S.Pump then return end
    S.Pump=SpawnTask(function()
        while not S.Dead do
            local now=clock()
            for i=#S.Pending,1,-1 do
                local token=S.Pending[i]
                if token.Cancelled then
                    table.remove(S.Pending,i) S.Tasks[token]=nil
                elseif token.At<=now then
                    table.remove(S.Pending,i)
                    token.Thread=SpawnTask(function()
                        token.Started=true
                        if not token.Cancelled and not S.Dead then
                            local ok,err=xpcall(function() return token.Run() end,debug.traceback)
                            if not ok and not S.Dead then
                                local key=token.Name..":"..tostring(err):match("^[^\n]+")
                                local entry=S.TaskErrors[key]
                                if entry then entry.Count=entry.Count+1 entry.At=clock()
                                else
                                    S.TaskErrors[key]={Count=1,At=clock(),Trace=tostring(err)}
                                    warn("ByCcat task ["..token.Name.."]: "..tostring(err))
                                end
                            end
                        end
                        S.Tasks[token]=nil token.Run=nil
                    end)
                end
            end
            WaitTask(0.03)
        end
        S.Pending={}
    end)
end

local function notice(text)
    if S.Library and S.Window and not S.Window._destroyed then
        local ok = pcall(S.Library.Notify, S.Library, {
            Title = "ByCcat", Content = tostring(text), Type = "Warning", Duration = 4,
        })
        if ok then return end
    end
    warn("ByCcat: " .. tostring(text))
end

local function once(key, text)
    if S.Errors[key] then return end
    S.Errors[key] = true
    notice(text)
end

local function dep(key, path)
    local node = RS
    for part in path:gmatch("[^/]+") do
        node = node:FindFirstChild(part)
        assert(node, "ByCcat: missing " .. path)
    end
    assert(node:IsA("ModuleScript"), "ByCcat: not a module " .. path)
    local ok, value = pcall(require, node)
    assert(ok, "ByCcat: " .. key .. ": " .. tostring(value))
    assert(type(value) == "table", "ByCcat: invalid module " .. key)
    M[key] = value
    return value
end

local function releaseFire()
    if S.OwnFire and M.Tool then
        local ok, err=pcall(M.Tool.EndUse,S.Source)
        if not ok then once("release",err) end
    end
    S.OwnFire,S.FireTool,S.AutoSingle,S.AutoBurst=false,nil,false,false
    S.AutoRelease,S.AutoShots,S.AutoNext=0,0,nil
    S.AutoRetry=clock()+0.025
end

local function releaseShot()
    if not S.Shot then return end
    local ok, err = pcall(M.Cam.SetShotOffset, S.Owner, nil)
    if not ok then once("shotrelease", err) end
    S.Shot = false
end

local function restoreFov()
    local t = S.FovState
    if not t then return end
    pcall(function()
        if t.Camera.FieldOfView == t.Last then t.Camera.FieldOfView = t.Base end
    end)
    S.FovState = nil
end

local function restoreEnv()
    for _, t in ipairs(S.Env) do
        pcall(function()
            if t.Object[t.Key] == t.Last then t.Object[t.Key] = t.Base end
        end)
    end
    S.Env = {}
end

local function restoreGuard()
    K.Guard=false
    if S.Guard then S.Guard.Pass=true end
    return true
end

local function disconnect(c)
    if not c then return end
    pcall(function()
        if type(c)=="function" then c()
        elseif type(c.Disconnect)=="function" then c:Disconnect() end
    end)
end

local function installExport(object,key,run)
    local target=object[key]
    assert(type(target)=="function","ByCcat: missing function "..key)
    local h={Object=object,Key=key,Target=target,Original=target,Pass=false,Run=run}
    h.Entry=function(...)
       
        if h.Pass or S.Dead then return h.Original(...) end
        return h.Run(h.Original,...)
    end
    if type(hookfunction)=="function" then
        local ok,original=pcall(hookfunction,target,h.Entry)
        if ok and type(original)=="function" then h.Original,h.Mode=original,"function" end
    end
    if not h.Mode then
        local ok,err=pcall(function() object[key]=h.Entry end)
        assert(ok,"ByCcat: cannot hook "..key..": "..tostring(err))
        h.Mode="export"
        once("export:"..key,key.." 使用导出表接入，已有缓存引用可能不经过此入口")
    end
    S.Hooks[#S.Hooks+1]=h
    return h
end

local function restoreHooks()
    local restored=true
    for i=#S.Hooks,1,-1 do
        local h=S.Hooks[i]
        h.Pass=true
        local ok=true
        if h.Mode=="function" then
            ok=pcall(hookfunction,h.Target,h.Original)
        elseif h.Mode=="export" then
            ok=pcall(function() if h.Object[h.Key]==h.Entry then h.Object[h.Key]=h.Target end end)
        end
        if ok then table.remove(S.Hooks,i) else restored=false end
    end
    return restored
end

function S.Unload()
    if S.Dead then local a=restoreGuard() local b=restoreHooks() return a and b end
    S.Dead = true
    S.Ready = false
    K.Aim, K.Rage, K.Track, K.Trigger, K.Esp = false, false, false, false, false
    for _, name in ipairs(S.Binds) do pcall(RN.UnbindFromRenderStep, RN, name) end
    S.Binds = {}
    for _,c in ipairs(S.Conns) do disconnect(c) end
    for _,c in pairs(S.LifeConns) do disconnect(c) end
    S.LifeConns={}
    S.Conns = {}
    releaseFire()
    releaseShot()
    restoreFov()
    restoreEnv()
    local restored = restoreGuard()
    if restoreAim then restoreAim() end
    if restoreRage then restoreRage() end
    if restoreView then restoreView() end
    local hooksRestored=restoreHooks()
    restored=restored and hooksRestored
    if restoreSkin then restoreSkin() end
    if restoreWeaponMods then restoreWeaponMods() end
    if M.Cam and S.View.Installed then pcall(M.Cam.RemoveVisualLayer,"ByCcat.View."..S.Id) end
    if restoreBody then restoreBody() end
    if restoreFx then restoreFx() end
    if restoreEsp then restoreEsp() end
    for token in pairs(S.Tasks) do
        token.Cancelled=true
        local thread=token.Thread
        if not token.Started and type(thread)=="thread" and coroutine.status(thread)=="suspended" then
            pcall(task.cancel,thread)
        end
    end
    for _,c in ipairs(S.SkinCardConns) do disconnect(c) end
    for _,c in ipairs(S.SkinModelConns) do disconnect(c) end
    for _,e in pairs(S.Drops) do
        if e.Root then pcall(e.Root.Destroy,e.Root) end
        if e.Highlight then pcall(e.Highlight.Destroy,e.Highlight) end
    end
    if S.DropHost then pcall(S.DropHost.Destroy,S.DropHost) end
    S.Drops,S.SkinCardConns,S.SkinModelConns={},{},{}
    if clearAmmoDrops then clearAmmoDrops() end
    S.Tasks = {}
    if S.Grade then pcall(S.Grade.Destroy, S.Grade) S.Grade = nil end
    for _, item in pairs(S.Pool) do pcall(item.Root.Destroy, item.Root) end
    S.Pool, S.Snapshots, S.ById, S.Characters = {}, {}, {}, {}
    S.Config, S.Solution, S.FireTool = nil, nil, nil
    if S.Gui then pcall(S.Gui.Destroy, S.Gui) S.Gui = nil end
    local w = S.Window
    S.Window = nil
    if w and not w._destroyed then pcall(w.Destroy, w) end
    if restored and rawget(E, "ByCcat") == S then E.ByCcat = nil end
    return restored
end

local function start()
   
    local clock=os.clock
    dep("CM", "Client/System/Chickynoid/Core/ClientModule")
    dep("Life", "Client/Core/CombatLifeState")
    dep("Cam", "Client/Core/PlayerModule/CameraModule")
    dep("Tool", "Client/Core/ToolService")
    dep("TI", "Shared/Features/ToolItem")
    dep("BW", "Shared/Core/BoneWorld")
    dep("Roles", "Shared/Anim/Hero/RigRoles")
    dep("Profiles", "Config/weapon_profiles")
    dep("Names", "Config/weapon_display_names")
    dep("Icons", "Config/weapon_hud_icons")
    dep("Trajectory", "Shared/Features/Gun/Orig/BulletTrajectory")
    dep("WorldRay", "Client/System/Gun/WorldRay")
    dep("Generate", "Client/System/Chickynoid/Mods/clientmods/GenerateCommand")
    dep("Gun", "Client/System/Gun")
    dep("Bullet", "Client/System/Gun/Bullet")
    dep("Ballistics", "Shared/Features/Gun/Ballistics")
    dep("Visual", "Client/System/Gun/Visual")
    dep("Feedback", "Client/System/Gun/HitFeedback")
    dep("ViewModel", "Client/System/Gun/ViewModel")
    dep("Network", "Shared/Network")
    dep("Bus", "Shared/Core/Relay/Bus")
    dep("Transition", "Client/UI/Match/Transition")
    dep("Config", "Config")
    dep("MCol", "Shared/Features/MissionColumns")
    dep("ECol", "Shared/Features/EventColumns")
    dep("SkinAppearance", "Shared/Features/Gun/SkinAppearance")
    dep("Gunsmith", "Shared/Features/Gun/Gunsmith")
    dep("DroppedWeapons", "Client/System/Duel/DroppedWeapons")
    dep("Melee", "Shared/Features/Melee")
    dep("KnifeSkin", "Shared/Features/Melee/KnifeSkin")
    dep("MeleeView", "Client/System/Melee/ViewModel")
    dep("Enemy", "Shared/Features/Enemy")
    dep("BodyIdentity", "Client/System/Chickynoid/Core/BodyIdentity")
    dep("Perks", "Shared/Features/OperatorPerks")
    dep("Match", "Shared/Features/MatchState")
    dep("ModeTraits", "Shared/Features/ModeTraits")
    dep("Health", "Shared/Features/OrigHealth")
    dep("HeadData", "Shared/Features/Gun/HitPoseData")
    dep("Spread", "Shared/Features/Gun/Spread")
    dep("Recoil", "Client/System/Gun/Recoil")
    dep("GunState", "Shared/Features/Gun/State")
    dep("CameraInput", "Client/Core/PlayerModule/CameraModule/CameraInput")
    dep("Host", "Client/System/Handheld/FirstPersonHost")
    local themeNode=game:GetService("ReplicatedFirst"):FindFirstChild("UITheme")
    local themeOK,theme=pcall(function() return themeNode and require(themeNode) end)
    M.UITheme=themeOK and type(theme)=="table" and theme or {}
    assert(type(M.CM.GetCharacters) == "function", "ByCcat: GetCharacters changed")
    assert(type(M.Life.Get) == "function", "ByCcat: CombatLifeState changed")
    assert(type(M.Cam.SetShotOffset) == "function", "ByCcat: SetShotOffset changed")
    assert(type(M.Tool.BeginUse) == "function" and type(M.Tool.EndUse) == "function", "ByCcat: ToolService changed")

    local src = game:HttpGet("https://raw.githubusercontent.com/sixfourshi/Games/refs/heads/main/fip")
    local chunk, compileError = loadstring(src)
    assert(type(chunk) == "function", "ByCcat: UI compile: " .. tostring(compileError))
    local lib = chunk()
    assert(type(lib) == "table" and type(lib.CreateWindow) == "function", "ByCcat: invalid UI")
    S.Library = lib
    lib:SetDefaultTheme("Rose")
    local w = lib:CreateWindow({
        Name = "ByCcat v2.14", LoadingSubtitle = "QQ:1022506140", ToggleUIKeybind = "Insert",
        ConfigurationSaving = { Enabled = true, FolderName = "ByCcat", FileName = "default" },
        Home = false,
    })
    S.Window = w
    assert(w.Gui and w.Gui:IsA("ScreenGui"), "ByCcat: UI root changed")
    w:SetToggleButtonPlatform("Both")
    w:SetIgnoreFlags({"bc_Aim","bc_Track","bc_Rage","bc_RageFire","bc_Trigger","bc_Esp","bc_Guard","bc_Hold","bc_SkinChoice","bc_Infinite","bc_NoRecoil","bc_NoSpread","bc_Third","bc_BodyFF","bc_AmmoEsp"})
    connect(w.Gui.Destroying, function() if not S.Dead then S.Unload() end end)

    local function make(class, props)
        local o = inEntryScope(NewInstance,class)
        for k, v in pairs(props or {}) do if k ~= "Parent" then o[k] = v end end
        if props and props.Parent then o.Parent = props.Parent end
        return o
    end

    local PIXEL = Font.new("rbxassetid://12187371840", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    local gui = make("ScreenGui", {
        Name = "ByCcat.Overlay", IgnoreGuiInset = true, ResetOnSpawn = false,
        DisplayOrder = 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = LP:WaitForChild("PlayerGui"),
    })
    S.Gui = gui
    local function frame(parent, color)
        return make("Frame", {
            Parent = parent, BackgroundColor3 = color or C3(255, 255, 255),
            BorderSizePixel = 0, Visible = false, Size = U2(0, 0),
        })
    end
    local function label(parent)
        return make("TextLabel", {
            Parent = parent, BackgroundTransparency = 1, BorderSizePixel = 0,
            FontFace = PIXEL, TextSize = K.TextSize, Text = "",
            TextColor3 = K.TextColor, TextStrokeColor3 = C3(0, 0, 0),
            TextStrokeTransparency = 0.2, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, RichText = false, Visible = false,
        })
    end
    local function line(o, a, b, color, thickness)
        local size = S.Size
        local delta = b - a
        local lo, hi = 0, 1
        if size then
            local px = {-delta.X, delta.X, -delta.Y, delta.Y}
            local qx = {a.X, size.X-a.X, a.Y, size.Y-a.Y}
            for i = 1, 4 do
                local p, q = px[i], qx[i]
                if math.abs(p) < 0.0001 then
                    if q < 0 then o.Visible = false return end
                else
                    local t = q / p
                    if p < 0 then lo = max(lo,t) else hi = min(hi,t) end
                    if lo > hi then o.Visible = false return end
                end
            end
        end
        b, a = a + delta*hi, a + delta*lo
        local d = b-a
        local length = d.Magnitude
        o.Visible = length > 0.25
        if not o.Visible then return end
        o.AnchorPoint = V2(0.5,0.5)
        o.Position = U2(floor((a.X+b.X)*0.5)+0.5,floor((a.Y+b.Y)*0.5)+0.5)
        o.Size = U2(length,thickness or 1)
        o.Rotation = math.deg(atan2(d.Y,d.X))
        o.BackgroundColor3 = color
    end
    local function text(o,value,x,y,width,color,size)
        size = size or K.TextSize
        value = tostring(value)
        if o.Text ~= value then o.Text = value end
        o.TextColor3 = color or K.TextColor
        o.TextSize = size
        o.Position = U2(floor(x-width*0.5),floor(y))
        o.Size = U2(width,size+3)
        o.Visible = true
    end
    local R = M.Roles
    local roles = {
        R.head, R.neck, R.chest, R.spine2, R.pelvis,
        R.L.hip, R.L.knee, R.L.ankle, R.R.hip, R.R.knee, R.R.ankle,
        R.L.shoulder, R.L.elbow, R.L.wrist, R.R.shoulder, R.R.elbow, R.R.wrist,
    }
    local edges = {
        {R.head, R.neck}, {R.neck, R.chest}, {R.chest, R.spine2}, {R.spine2, R.pelvis},
        {R.pelvis, R.L.hip}, {R.L.hip, R.L.knee}, {R.L.knee, R.L.ankle},
        {R.pelvis, R.R.hip}, {R.R.hip, R.R.knee}, {R.R.knee, R.R.ankle},
        {R.chest, R.L.shoulder}, {R.L.shoulder, R.L.elbow}, {R.L.elbow, R.L.wrist},
        {R.chest, R.R.shoulder}, {R.R.shoulder, R.R.elbow}, {R.R.elbow, R.R.wrist},
    }
    local aimRoles = { head = R.head, chest = R.chest, pelvis = R.pelvis }
    local weaponMap, weaponCache = {}, {}
    for key, profile in pairs(M.Profiles) do
        if type(profile) == "table" and profile.itemId then
            weaponMap[profile.itemId] = {
                Name = M.Names[key] or profile.id or tostring(profile.itemId),
                Icon = M.Icons[key],
            }
        end
    end
    local function imageData(value)
        if type(value)=="number" then return "rbxassetid://"..string.format("%.0f",value) end
        if type(value)=="string" then
            return value:match("^%d+$") and "rbxassetid://"..value or value
        end
        if type(value)=="table" then
            local image=value.Image or value.image or value[1]
            local url=type(image)=="number" and "rbxassetid://"..string.format("%.0f",image) or image
            if type(url)=="string" then return url,value.RectOffset or value.ImageRectOffset,value.RectSize or value.ImageRectSize end
        end
        return ""
    end
    local function paintImage(object,value)
        local url,offset,size=imageData(value)
        if object.Image~=url then object.Image=url end
        object.ImageRectOffset=typeof(offset)=="Vector2" and offset or V2(0,0)
        object.ImageRectSize=typeof(size)=="Vector2" and size or V2(0,0)
        return url~=""
    end
    for _,id in ipairs(M.Melee.Ids or {}) do
        local row=M.Melee.Get(id)
        weaponMap[id]={Name=row and row.DisplayName or tostring(id),Icon=(M.UITheme.MeleeArt or {})[id]}
    end
    for id,info in pairs(weaponMap) do
        local gun=M.Config.Item and M.Config.Item.Gun and M.Config.Item.Gun[id]
        info.Picture=gun and gun.thumbnail or info.Icon
    end
    local function characters()
        return M.CM.characters or M.CM:GetCharacters() or {}
    end
    local function sameTeam(a,b)
        return a~=nil and b~=nil and a~=0 and a~="" and a~=false and a==b
    end
    local studsPerMeter = M.Trajectory.STUDS_PER_INCH * 39.37
    assert(studsPerMeter > 0, "ByCcat: invalid unit scale")
    local distCache={}
    local function distanceText(n)
        local key=floor(n / studsPerMeter + 0.5)
        local v=distCache[key]
        if not v then v=tostring(key).."m" distCache[key]=v end
        return v
    end
    local function weapon(encoded)
        if type(encoded) ~= "number" or encoded <= 0 then return nil end
        local index = encoded % 256
        if index == 0 or index == M.TI.UnknownIndex then return nil end
        if weaponCache[index] ~= nil then return weaponCache[index] or nil end
        local id = M.TI.IndexToId(index)
        if not id then weaponCache[index] = false return nil end
        local info = weaponMap[id] or { Name = tostring(id) }
        weaponCache[index] = info
        return info
    end
    local function project(cam, p)
        local q = cam:WorldToViewportPoint(p)
        if q.Z <= 0.01 or q.X ~= q.X or q.Y ~= q.Y then return nil end
        return V2(q.X, q.Y), q.Z
    end
    local Track={RootKey={},PreviewKeys={head={},chest={},pelvis={}},ExactKeys={head={},chest={},pelvis={}},Phase=0,Revisions={},Epoch=0,Stats={States=0,StateHits=0,BoneSamples=0,BoneHits=0,Projections=0,ScreenHits=0}}
    S.TrackStats=Track.Stats
    function Track.clear(t)
        for k in pairs(t) do t[k]=nil end
    end
    function Track.invalidate(uid)
        Track.Epoch=Track.Epoch+1
        Track.Revisions[uid]=(Track.Revisions[uid] or 0)+1
    end
    function Track.stamp(a)
        local r=a.Rec
        local body=r and r.characterModel
        local model=body and body.model
        local hero=body and body.origBodyPlayer and body.origBodyPlayer.hero
        local rig,def=hero and hero.rig,hero and hero.definition
        local bones=rig and rig.bones
        local fid=M.CM.localFrame or floor(clock()*240)
        local mapping=def and def.bone
        local sample=M.CM.hitSample
        local sampleTime,sampleFrac=sample and sample.time,sample and sample.frac
        local cd=r and r.characterData
        local head=bones and mapping and bones[mapping[R.head]]
        local chest=bones and mapping and bones[mapping[R.chest]]
        local pelvis=bones and mapping and bones[mapping[R.pelvis]]
        local revision=Track.Revisions[a.Uid] or 0
        if a.SampleRevision~=revision or a.SampleHead~=head or a.SampleChest~=chest or a.SamplePelvis~=pelvis
            or a.SampleRef~=sample or a.SampleNativeFrame~=(sample and sample.frame) or a.SampleExact~=(sample and sample.exact)
            or a.SampleHitFrame~=(r and r.hitFrame) or a.SamplePrev~=(r and r.hitPrev) or a.SampleLast~=(r and r.hitLast)
            or a.SampleTime~=sampleTime or a.SampleFrac~=sampleFrac or a.SampleAngle~=(cd and cd.angle)
            or a.SampleCrouch~=(cd and cd.crouched) or a.SampleDown~=(cd and cd.downed) or a.SampleFrame~=fid or a.SamplePhase~=Track.Phase or a.SampleRecord~=r or a.SampleBody~=body
            or a.SampleModel~=model or a.SamplePosition~=(r and r.position) or a.SampleRig~=rig or a.SampleDef~=def
            or a.SampleRigBones~=bones or a.SampleMapping~=mapping then
            a.SampleVersion=(a.SampleVersion or 0)+1
            a.SampleRevision,a.SampleHead,a.SampleChest,a.SamplePelvis=revision,head,chest,pelvis
            a.SampleRef,a.SampleNativeFrame,a.SampleExact=sample,sample and sample.frame,sample and sample.exact
            a.SampleHitFrame,a.SamplePrev,a.SampleLast=r and r.hitFrame,r and r.hitPrev,r and r.hitLast
            a.SampleFrame,a.SamplePhase,a.SampleRecord,a.SampleBody=fid,Track.Phase,r,body
            a.SampleTime,a.SampleFrac,a.SampleAngle=sampleTime,sampleFrac,cd and cd.angle
            a.SampleCrouch,a.SampleDown=cd and cd.crouched,cd and cd.downed
            a.SampleModel,a.SamplePosition,a.SampleRig,a.SampleDef=model,r and r.position,rig,def
            a.SampleRigBones,a.SampleMapping=bones,mapping
            if not a.BoneVersions then
                a.Bones={} a.Frames={} a.BoneRefs={} a.BoneVersions={}
                a.Projected={} a.ProjectedPositions={} a.ProjectedVersions={}
                a.TargetPoints={} a.TargetPointVersions={}
            end

        end
        return bones,mapping
    end
    function Track.get(a,role)
        local bones,mapping=a.SampleRigBones,a.SampleMapping
        local index=mapping and mapping[role]
        local b=index and bones and bones[index]
        local known=a.Bones[role]
        if a.BoneVersions[role]==a.SampleVersion and known~=nil and a.BoneRefs[role]==(b or false) and (not b or b.Parent) then
            Track.Stats.BoneHits=Track.Stats.BoneHits+1
            return known or nil,a.Frames[role] or nil,b
        end
        a.BoneRefs[role]=b or false
        a.BoneVersions[role]=a.SampleVersion
        local point,cf
        if b and b.Parent then
            cf=M.BW.BoneFrame(b)
            Track.Stats.BoneSamples=Track.Stats.BoneSamples+1
            if typeof(cf)=="CFrame" then
                local p=cf.Position
                local d=p-a.Rec.position
                if p.X-p.X==0 and p.Y-p.Y==0 and p.Z-p.Z==0 and d:Dot(d)<196 then point=p end
            end
        end
        a.Bones[role]=point or false a.Frames[role]=point and cf or false
        return point,point and cf or nil,b
    end
    function Track.bone(a,role)
        Track.stamp(a)
        return Track.get(a,role)
    end
    function Track.camera(a,cam)
        local view,vs=cam.CFrame,cam.ViewportSize
        if a.ScreenCamera~=cam or a.ScreenView~=view or a.ScreenWidth~=vs.X or a.ScreenHeight~=vs.Y or a.ScreenFov~=cam.FieldOfView then
            a.ScreenVersion=(a.ScreenVersion or 0)+1
            a.ScreenCamera,a.ScreenView,a.ScreenWidth,a.ScreenHeight,a.ScreenFov=cam,view,vs.X,vs.Y,cam.FieldOfView
        end
    end
    function Track.rawProject(a,key,p,cam)
        local q=a.Projected[key]
        if q~=nil and a.ProjectedVersions[key]==a.ScreenVersion and a.ProjectedPositions[key]==p then Track.Stats.ScreenHits=Track.Stats.ScreenHits+1
        else
            q=cam:WorldToViewportPoint(p)
            a.Projected[key],a.ProjectedPositions[key],a.ProjectedVersions[key]=q,p,a.ScreenVersion
            Track.Stats.Projections=Track.Stats.Projections+1
        end
        return q
    end
    function Track.project(a,key,p,cam)
        Track.stamp(a) Track.camera(a,cam)
        return Track.rawProject(a,key,p,cam)
    end
    function Track.screenReady(a,role,cam)
        local p,cf,b=Track.get(a,role)
        if not p then return nil,nil,nil,b end
        local q=Track.rawProject(a,role,p,cam)
        if q.Z>.01 and q.X-q.X==0 and q.Y-q.Y==0 then return q.X,q.Y,q.Z,b,p end
        return nil,nil,q.Z,b,p
    end
    function Track.screen(a,role,cam)
        Track.stamp(a) Track.camera(a,cam)
        return Track.screenReady(a,role,cam)
    end
    local function bone(a,role)
        return Track.bone(a,role)
    end
    local function boneScreen(a,role,cam)
        local x,y=Track.screen(a,role,cam)
        if x then return V2(x,y) end
    end
    local function clear(t)
        for key in pairs(t) do t[key] = nil end
    end
    local function dropEsp(uid)
        local e=S.Pool[uid]
        if e then e.Root:Destroy() S.Pool[uid]=nil end
        S.Vis[uid]=nil
        local a=S.ById[uid]
        if a then clear(a.Bones) clear(a.Screen) a.Dead=true a.Alive=false end
    end
    local function isBot(uid)
        local pd=(M.CM.playerDataByUserId or {})[uid]
        return M.Enemy.IsBotId(uid) or pd and (pd.isBot==true or pd.bot==true) or false
    end
    local function botMaximum(uid)
        local base=M.Config.Player and M.Config.Player.System and M.Config.Player.System.HP
        local estimated=false
        if type(base)~="number" or base<=0 then base=100 estimated=true end
        local pd=(M.CM.playerDataByUserId or {})[uid]
        local ok,maximum=pcall(function()
            local mode=M.ModeTraits.Get(M.Match.Mode())
            if pd and pd.characterId and mode and mode.operatorPerks then
                local perks=M.Perks.ResolveIds(M.Perks.Of(pd.characterId,mode.perkVariant))
                return M.Perks.MaxHealth(perks,base)
            end
            return base
        end)
        return ok and type(maximum)=="number" and maximum>0 and maximum or base,estimated
    end
    local function readLife(uid,rec)
        local real=M.Life.Get(uid)
        if real then return real end
        if not isBot(uid) then return nil end
        rec=rec or characters()[uid]
        local cm=rec and rec.characterModel
        if not cm then return nil end
        local state=S.BotLives[uid]
        if not state or state.Body~=cm or state.Record~=rec or state.Model~=cm.model then
            S.BotSerial=S.BotSerial+1
            local maximum,baseGuess=botMaximum(uid)
            state={Body=cm,Model=cm.model,Record=rec,session=-S.BotSerial,life=S.BotSerial,phase="Alive",hitPoints=maximum,
                maxHitPoints=maximum,armor=0,maxArmor=0,Estimated=true,BaseGuess=baseGuess,
                Regen=M.Health.New(),ReadAt=0}
            S.BotLives[uid]=state
            S.Killed[uid]=nil
        end
        if cm.corpseOwned or cm.destroyed or cm.ragdollLatched then state.phase="Dead" state.hitPoints=0 end
        if state.phase=="Alive" and clock()-state.ReadAt>0.045 then
            state.ReadAt=clock()
            local old=state.hitPoints
            state.hitPoints=M.Health.Advance(state.Regen,old,state.maxHitPoints,floor(clock()*1000))
            if state.hitPoints~=old then state.Estimated=true end
        end
        return state
    end
    local function confirmBot(message,pellet)
        local uid=message.targetUserId
        if type(uid)~="number" or not isBot(uid) then return end
        if type(message.surface)~="number" or message.surface<=0 then return end
        local rec=characters()[uid]
        local state=readLife(uid,rec)
        if not state or not state.Body or state.Body~=(rec and rec.characterModel) then return end
        if pellet and pellet.Session~=nil and (pellet.Session~=state.session or pellet.Life~=state.life) then return end
        if type(message.hitPoints)=="number" then
            state.hitPoints=max(0,message.hitPoints)
            state.maxHitPoints=max(state.maxHitPoints,state.hitPoints)
            state.Estimated=false state.ConfirmedAt=clock()
            M.Health.Damage(state.Regen,floor(clock()*1000))
        end
        if type(message.armor)=="number" then state.armor=max(0,message.armor) state.maxArmor=max(state.maxArmor,state.armor) end
        if message.willKill or state.hitPoints<=0 then state.phase="Dead" end
        Track.invalidate(uid)
    end

    local function killed(uid,session,lifeId)
        if type(uid)~="number" or uid==LP.UserId then return end
        Track.invalidate(uid)
        local life=readLife(uid)
        if session~=nil and (not life or life.session~=session or life.life~=lifeId) then return end
        S.Killed[uid]={Session=life and life.session,Life=life and life.life,At=clock()}
        if isBot(uid) and life and life.Body then life.phase="Dead" life.hitPoints=0 end
        dropEsp(uid)
        if S.ShotTarget==uid then S.ShotTarget=nil end
        if S.AutoTarget==uid then releaseFire() S.AutoTarget=nil end
    end
    local function live(uid,rec,state,visualOnly,known)
        if type(rec)~="table" or typeof(rec.position)~="Vector3" then return false end
        if not known then state=state or readLife(uid,rec) end
        local cm=rec.characterModel
        if cm and (cm.corpseOwned==true or cm.destroyed==true or cm.ragdollLatched==true) then return false end
        local k=S.Killed[uid]
        if k then
            if state and k.Session~=nil and (k.Session~=state.session or k.Life~=state.life) then
                S.Killed[uid]=nil
            elseif k.Session~=nil or clock()-k.At<2 then return false
            else S.Killed[uid]=nil end
        end
        if state then return state.phase=="Alive" and (state.hitPoints or 0)>0 end
        if not visualOnly or not cm or not cm.model or not cm.model.Parent then return false end
        local cd=rec.characterData
        local hp=cd and (cd.hitPoints or cd.health)
        return type(hp)~="number" or hp>0
    end
    local function watchLife(uid)
        if S.LifeConns[uid] then return end
        S.LifeConns[uid]=M.Life.Observe(uid,function(state,previous)
            if S.Dead then return end
            Track.invalidate(uid)
            if previous and state and (previous.session~=state.session or previous.life~=state.life) then
                S.Killed[uid]=nil
                dropEsp(uid)
            end
            if not state and isBot(uid) then return end
            if not state or state.phase~="Alive" or (state.hitPoints or 0)<=0 then
                dropEsp(uid)
                if uid==LP.UserId then
                    if clearCombat then clearCombat() else releaseFire() releaseShot() end
                    if restoreSkin then restoreSkin() end
                elseif S.AutoTarget==uid then
                    releaseFire()
                    S.AutoTarget=nil
                end
            end
        end)
    end
    watchLife(LP.UserId)
    connect(M.Network.reliable("KillFeed").OnClientEvent,function(data)
        if not S.Dead and type(data)=="table" then killed(data.victimId) end
    end)
    connect(M.Network.reliable("KillNotice").OnClientEvent,function(data)
        if not S.Dead and type(data)=="table" then killed(data.userId) end
    end)

    function Track.state(a,cam,current)
        local rec=current or characters()[a.Uid]
        if type(rec)~="table" or typeof(rec.position)~="Vector3" then a.Alive,a.Dead=false,true return nil,nil,false,false end
        local body=rec.characterModel
        local model=body and body.model
        local fid=M.CM.localFrame or floor(clock()*240)
        local rev=Track.Revisions[a.Uid] or 0
        if a.StateFrame~=fid or a.StateRecord~=rec or a.StateBody~=body
            or a.StateModel~=model or a.StateRevision~=rev then
            a.Rec=rec
            a.Life=readLife(a.Uid,rec)
            a.StateFrame,a.StateRecord,a.StateBody=fid,rec,body
            a.StateModel,a.StateRevision=model,rev
            Track.Stats.States=Track.Stats.States+1
        else Track.Stats.StateHits=Track.Stats.StateHits+1 end
        local pd=M.CM.playerDataByUserId or {}
        local own,data=pd[LP.UserId],pd[a.Uid]
        local cd=rec.characterData
        a.Data,a.Team=data,data and data.team
        a.Ally=sameTeam(own and own.team,a.Team)
        a.Down=cd and (cd.downed or 0)>0 or false
        a.Invincible=data and data.invincible==true or false
        if a.Bot==nil then a.Bot=isBot(a.Uid) end
        local eye=cam and cam.CFrame.Position
        if cam and (a.DistanceCamera~=cam or a.DistanceEye~=eye or a.DistancePosition~=rec.position) then
            a.Distance=(rec.position-eye).Magnitude
            a.DistanceCamera,a.DistanceEye,a.DistancePosition=cam,eye,rec.position
        end
        a.Alive=live(a.Uid,rec,a.Life,true,true) a.Dead=not a.Alive
        return rec,a.Life,a.Alive,a.Alive and a.Life~=nil
    end
    local function gather(cam)
        local now=clock()
        local cs=characters()
        S.Characters=type(cs)=="table" and cs or {}
        local out,byId,seen=S.Snapshots,S.ById,S.RosterSeen or {}
        S.RosterSeen=seen clear(seen) clear(out)
        for uid,rec in pairs(S.Characters) do
            if type(uid)=="number" and uid~=LP.UserId and type(rec)=="table" and typeof(rec.position)=="Vector3" then
                seen[uid]=true
                local a=byId[uid]
                if not a then a={Uid=uid,Bones={},Screen={}} byId[uid]=a end
                watchLife(uid)
                local bot=a.Bot
                Track.state(a,cam,rec)
                if a.NameAt==nil or bot~=a.Bot or now-a.NameAt>2 then
                    local player=not a.Bot and PL:GetPlayerByUserId(uid)
                    a.Name=player and player.DisplayName or a.Data and a.Data.name or a.Bot and "BOT" or tostring(uid)
                    a.NameAt=now
                end
                local cd,cm=rec.characterData,rec.characterModel
                a.Weapon=weapon(cd and cd.toolItem or cm and cm.remoteToolItem)
                out[#out+1]=a
            end
        end
        for uid in pairs(byId) do
            if not seen[uid] then
                dropEsp(uid)
                Track.Epoch=Track.Epoch+1
                byId[uid],S.Killed[uid],S.BotLives[uid],Track.Revisions[uid]=nil,nil,nil,nil
                local c=S.LifeConns[uid]
                if c then disconnect(c) S.LifeConns[uid]=nil end
            end
        end
        S.GatherAt=now
        return out
    end
    local Cover={Stats={Rays=0,Blocks=0,Paths=0}}
    S.CoverStats=Cover.Stats
    function Cover.origin(cam)
        if K.Third and S.View.Active and S.View.Eye then return S.View.Eye.Position end
        local _,origin=M.Cam.GetShotRay()
        if typeof(origin)=="Vector3" then return origin end
        return cam.CFrame.Position
    end
    local function visible(a,pos,origin)
        if typeof(origin)~="Vector3" or typeof(pos)~="Vector3" then return false end
        local d=pos-origin
        if d:Dot(d)<.000001 then return true end
        Cover.Stats.Rays=Cover.Stats.Rays+1
        local hit=M.WorldRay.Cast(origin,pos)
        if not hit then return true end
        local model=a.Rec.characterModel and a.Rec.characterModel.model
        if model and hit.Instance and (hit.Instance==model or hit.Instance:IsDescendantOf(model)) then return true end
        if typeof(hit.Position)=="Vector3" then
            local along=(hit.Position-origin):Dot(d)/d:Dot(d)
            if along>=1 and (hit.Position-pos).Magnitude<.025 then return true end
        end
        Cover.Stats.Blocks=Cover.Stats.Blocks+1
        return false
    end
    function Cover.path(a,origin,point,solution)
        if not solution or not solution.Path then return visible(a,point,origin) end
        local tr,flight=solution.Path,solution.Flight
        local points,tick=tr.points,tr.tick
        if type(points)~="table" or type(tick)~="number" or tick<=0 then return false end
        Cover.Stats.Paths=Cover.Stats.Paths+1
        local distances=tr.distances
        local steps=min(#points-1,math.ceil(flight/tick))
        for i=1,steps do
            local p,q=points[i],points[i+1]
            local fraction=clamp((flight-(i-1)*tick)/tick,0,1)
            if fraction<1 then q=p+(q-p)*fraction end
            local hit=M.WorldRay.Cast(p,q)
            if hit then
                local model=a.Rec.characterModel and a.Rec.characterModel.model
                local own=model and hit.Instance and (hit.Instance==model or hit.Instance:IsDescendantOf(model))
                if not own then
                    local travelled=distances and distances[i] or (i-1)*tick
                    if distances and distances[i+1] then travelled=travelled+(distances[i+1]-distances[i])*fraction end
                    local pen=solution.Pen
                    if not pen or not M.Trajectory.PenetrationAt(pen,travelled) then Cover.Stats.Blocks=Cover.Stats.Blocks+1 return false end
                end
            end
        end
        return steps>0
    end
    local function center(cam,mouse)
        if mouse and US.MouseEnabled then
            local p = US:GetMouseLocation()
            if type(GS.GetGuiInset)=="function" then
                local ok,inset=pcall(GS.GetGuiInset,GS)
                if ok and typeof(inset)=="Vector2" then p=p-inset end
            end
            return V2(clamp(p.X,0,cam.ViewportSize.X),clamp(p.Y,0,cam.ViewportSize.Y))
        end
        return cam.ViewportSize*0.5
    end
    local AC={Candidates={},Count=0,Names={head="Head",chest="Torso",pelvis="Pelvis"},
        Stats={Selections=0,Solves=0,Builds=0,CacheHits=0,Rejected=0},Points={"head","chest","pelvis"}}
    S.AimStats=AC.Stats
    function AC.finite(v)
        return typeof(v)=="Vector3" and v.X-v.X==0 and v.Y-v.Y==0 and v.Z-v.Z==0
    end
    function AC.pose(a,ready)
        local rec=a.Rec
        local cm=rec.characterModel
        local fid=M.CM.localFrame or floor(clock()*240)
        local sample=M.CM.hitSample
        local cd=rec.characterData
        -- Native pose validity follows the CM sample (frame/frac/exact/hit interpolation), not the render phase.
        if a.PoseFrame~=fid or a.PoseSample~=sample or a.PoseSampleTime~=(sample and sample.time) or a.PoseSampleFrac~=(sample and sample.frac)
            or a.PoseSampleFrame~=(sample and sample.frame) or a.PoseSampleExact~=(sample and sample.exact)
            or a.PoseHitFrame~=(rec.hitFrame) or a.PosePrev~=(rec.hitPrev) or a.PoseLast~=(rec.hitLast)
            or a.PoseRecord~=rec or a.PoseBody~=cm or a.PoseModel~=(cm and cm.model) or a.PosePosition~=rec.position
            or a.PoseAngle~=(cd and cd.angle) or a.PoseCrouch~=(cd and cd.crouched) or a.PoseDown~=(cd and cd.downed) then
            a.PoseFrame,a.PoseSample,a.PoseRecord,a.PoseBody,a.PosePosition=fid,sample,rec,cm,rec.position
            a.PoseSampleTime,a.PoseSampleFrac,a.PoseSampleFrame,a.PoseSampleExact=sample and sample.time,sample and sample.frac,sample and sample.frame,sample and sample.exact
            a.PoseHitFrame,a.PosePrev,a.PoseLast=rec.hitFrame,rec.hitPrev,rec.hitLast
            a.PoseModel=cm and cm.model
            a.PoseAngle,a.PoseCrouch,a.PoseDown=cd and cd.angle,cd and cd.crouched,cd and cd.downed
            local ok,pos,stance,yaw=pcall(M.Bullet.PoseOf,rec)
            a.HitPosition=ok and AC.finite(pos) and pos or rec.position
            a.HitStance=ok and stance or M.Ballistics.StanceOf(rec.characterData and rec.characterData.crouched,rec.characterData and rec.characterData.downed)
            a.HitYaw=ok and type(yaw)=="number" and yaw-yaw==0 and yaw or 0
            a.HitFrame=CFrame.new(a.HitPosition)*CFrame.Angles(0,a.HitYaw,0)
            a.HitPose,a.HitParts=nil,nil
            if ok and AC.finite(pos) then
                local poseOK,pose=pcall(M.Bullet.HitPoseOf,rec,pos)
                if poseOK and type(pose)=="table" then a.HitPose=pose end
            end
            a.CollisionPoints=a.CollisionPoints or {}
            clear(a.CollisionPoints)
        end
        return a.HitPose
    end
    function AC.part(a,part)
        local pose=AC.pose(a,true)
        if not pose then return end
        local wanted=AC.Names[part] or "Head"
        if wanted=="Head" and type(pose.Head)=="function" then
            local ok,head=pcall(pose.Head,pose)
            if ok and head and AC.finite(head.center) then return head end
        end
        if a.HitParts==nil then
            local ok,parts=pcall(pose.Parts,pose)
            a.HitParts=ok and type(parts)=="table" and parts or false
        end
        for _,p in ipairs(a.HitParts or {}) do
            if p.name==wanted and AC.finite(p.center) then return p end
        end
    end
    function AC.bonePoint(a,part)
        local point,frame=Track.get(a,aimRoles[part] or R.head)
        if part=="head" and point then
            local cm=a.Rec.characterModel
            local hero=cm and cm.origBodyPlayer and cm.origBodyPlayer.hero
            local def=hero and hero.definition
            local data=def and M.HeadData[def.id]
            if data and AC.finite(data.center) then
                local i=def.bone and def.bone[R.head]
                local b=i and hero.rig and hero.rig.bones and hero.rig.bones[i]
                if b and b.Parent then
                    if frame then point=frame:PointToWorldSpace(data.center) end
                end
            end
        end
        return AC.finite(point) and point or nil
    end
    local function eligible(a,limit)
        local rec,life,visual,combat=Track.state(a,workspace.CurrentCamera)
        return combat and not a.Invincible and not a.Ally and (K.Bots or not a.Bot)
            and (not K.SkipDowned or not a.Down) and a.Distance<=limit*studsPerMeter
    end
    function AC.frame(a)
        Track.stamp(a)
    end
    function AC.preview(a,part,ready)
        if not ready then AC.frame(a) end
        local point=AC.bonePoint(a,part)
        if point then return point end
        local cd=a.Rec.characterData
        local stance=M.Ballistics.StanceOf(cd and cd.crouched,cd and cd.downed)
        local boxes=M.Ballistics.BoxesOf(stance)
        local box=part=="head" and boxes.head or boxes.body
        return box and a.Rec.position+box.offset or nil
    end
    local function pointOf(a,part,collision,ready)
        part=part or "head"
        local rec=a.Rec
        if not ready then AC.frame(a) end
        local key=(collision and "hit:" or "shown:")..part
        local cached=a.TargetPoints[key]
        if cached~=nil and a.TargetPointVersions[key]==a.SampleVersion then return cached or nil end
        local point
        if not collision and part=="head" then point=AC.bonePoint(a,part) end
        if not point then
            local shape=AC.part(a,part)
            if shape then
                -- Native HitPose centers are root-local, not world positions.
                point=a.HitFrame:PointToWorldSpace(shape.center)
                if not collision then point=point+(rec.position-a.HitPosition) end
            end
        end
        if not point then
            point=AC.bonePoint(a,part)
            if point and collision then
                AC.pose(a,true)
                point=point+(a.HitPosition-rec.position)
            end
        end
        if not point then
            AC.pose(a,true)
            local boxes=M.Ballistics.BoxesOf(a.HitStance)
            local box=part=="head" and boxes.head or boxes.body
            if box and AC.finite(box.offset) then
                point=(collision and a.HitPosition or rec.position)+box.offset
            end
        end
        if not AC.finite(point) then point=nil end
        a.TargetPoints[key]=point or false
        a.TargetPointVersions[key]=a.SampleVersion
        return point
    end
    local function sight(a,pos,origin,checkActors)
        if not visible(a,pos,origin) then return false end
        if not checkActors then return true end
        local delta=pos-origin
        local length=delta.Magnitude
        if length<0.001 then return false end
        local dir=delta.Unit
        for uid,rec in pairs(characters()) do
            if uid~=a.Uid and uid~=LP.UserId and type(rec)=="table" and typeof(rec.position)=="Vector3" then
                local cm=rec.characterModel
                local offset=rec.position-origin
                local along=offset:Dot(dir)
                if not (cm and (cm.corpseOwned or cm.destroyed)) and along>0 and along<length
                    and offset:Dot(offset)-along*along<36 then
                    local other=S.ById[uid]
                    local p,stance,yaw,pose
                    if other and other.Rec==rec then
                        pose=AC.pose(other) p,stance,yaw=other.HitPosition,other.HitStance,other.HitYaw
                    else p,stance,yaw=M.Bullet.PoseOf(rec) pose=M.Bullet.HitPoseOf(rec,p) end
                    local hit=M.Ballistics.CastPlayer(origin,dir,0,length,p,stance,yaw,pose)
                    if hit and hit.dist<length-0.15 then return false end
                end
            end
        end
        return true
    end
    function AC.selected(a,p)
        local c=AC.PickCache
        c.Actor,c.Point,c.Record,c.Position=a,p,a.Rec,a.Rec.position
        c.Body=a.Rec.characterModel c.Model=c.Body and c.Body.model
        c.Velocity,c.Version=a.Rec.velocityEstimate,a.SampleVersion
        return a,p
    end
    function AC.sort(a,b)
        if a.Score==b.Score then return a.Tie<b.Tie end
        return a.Score<b.Score
    end
    local function pick(cam,radius,checkVisible,priority,limit,mouse,part,collision,shotOrigin)
        local centerPoint=center(cam,mouse)
        local origin=shotOrigin or Cover.origin(cam)
        local cached=AC.PickCache
        local now=clock()
        local frame=M.CM.localFrame or floor(now*240)
        local sample=M.CM.hitSample
        if cached and cached.Origin==origin and cached.Frame==frame and cached.Phase==Track.Phase and cached.Epoch==Track.Epoch
            and cached.Camera==cam and cached.View==cam.CFrame and cached.Fov==cam.FieldOfView
            and cached.Width==cam.ViewportSize.X and cached.Height==cam.ViewportSize.Y
            and cached.Sample==sample and cached.SampleTime==(sample and sample.time)
            and cached.SampleFrac==(sample and sample.frac) and cached.SampleFrame==(sample and sample.frame)
            and cached.SampleExact==(sample and sample.exact) and cached.Part==part and cached.Collision==collision
            and cached.Radius==radius and cached.Check==checkVisible and cached.Priority==priority and cached.Limit==limit
            and cached.CX==centerPoint.X and cached.CY==centerPoint.Y and now-cached.At<.008 then
            local a=cached.Actor
            if a and eligible(a,limit) then
                Track.stamp(a)
                if a.SampleVersion==cached.Version and a.Rec==cached.Record and a.Rec.position==cached.Position
                    and a.Rec.characterModel==cached.Body and (not cached.Body or cached.Body.model==cached.Model)
                    and a.Rec.velocityEstimate==cached.Velocity
                    and (not checkVisible or sight(a,cached.Point,origin,true)) then
                    AC.Stats.SelectionHits=(AC.Stats.SelectionHits or 0)+1
                    return a,cached.Point
                end
            end
        end
        local result=cached or {}
        result.Origin=origin
        result.Frame,result.Phase,result.Epoch=frame,Track.Phase,Track.Epoch
        result.Camera,result.View,result.Part,result.Collision=cam,cam.CFrame,part,collision
        result.Fov,result.Width,result.Height=cam.FieldOfView,cam.ViewportSize.X,cam.ViewportSize.Y
        result.Sample,result.SampleTime,result.SampleFrac=sample,sample and sample.time,sample and sample.frac
        result.SampleFrame,result.SampleExact=sample and sample.frame,sample and sample.exact
        result.Radius,result.Check,result.Priority,result.Limit=radius,checkVisible,priority,limit
        result.CX,result.CY,result.At=centerPoint.X,centerPoint.Y,now
        result.Actor,result.Point=nil,nil
        AC.PickCache=result
        local candidates=AC.Candidates
        local vs=cam.ViewportSize
        local fov=type(cam.FieldOfView)=="number" and cam.FieldOfView or 80
        local pixels=vs.Y/(2*math.tan(math.rad(clamp(fov,1,120))*.5))
        local count=0
        for _,actor in ipairs(S.Snapshots) do
            if eligible(actor,limit) then
                Track.stamp(actor) Track.camera(actor,cam)
                local coarse=Track.rawProject(actor,Track.RootKey,actor.Rec.position,cam)
                local pad=coarse.Z>.01 and max(24,pixels*14/coarse.Z) or math.huge
                local dx,dy=coarse.X-centerPoint.X,coarse.Y-centerPoint.Y
                local near=coarse.Z>-14 and dx*dx+dy*dy<=(radius+pad)^2
                local point=near and AC.preview(actor,part,true)
                local shown=point and Track.rawProject(actor,Track.PreviewKeys[part] or Track.PreviewKeys.head,point,cam)
                if shown and shown.Z<=.01 then shown=nil end
                if shown then
                    local dx,dy=shown.X-centerPoint.X,shown.Y-centerPoint.Y
                    local squared=dx*dx+dy*dy
                    if squared<=radius*radius then
                        local score=priority=="距离" and actor.Distance or priority=="血量" and
                            (actor.Life and actor.Life.hitPoints or math.huge) or squared
                        count=count+1
                        local row=candidates[count]
                        if not row then row={} candidates[count]=row end
                        row.Actor,row.Point,row.Score,row.Tie=actor,point,score,squared
                    end
                end
            end
        end
        for i=#candidates,count+1,-1 do candidates[i]=nil end
        table.sort(candidates,AC.sort)
        for i=1,count do
            local row=candidates[i]
            local exact=pointOf(row.Actor,part,collision,true)
            local q=exact and Track.rawProject(row.Actor,Track.ExactKeys[part] or Track.ExactKeys.head,exact,cam)
            if q and q.Z<=.01 then q=nil end
            local dx,dy=q and q.X-centerPoint.X or math.huge,q and q.Y-centerPoint.Y or math.huge
            if exact and dx*dx+dy*dy<=radius*radius then
                if not checkVisible or sight(row.Actor,exact,origin,true) then return AC.selected(row.Actor,exact) end
                if part=="head" then
                    for j=2,3 do
                        local p=pointOf(row.Actor,AC.Points[j],collision,true)
                        if p and sight(row.Actor,p,origin,true) then return AC.selected(row.Actor,p) end
                    end
                end
            end
        end
    end
    local function holdConfig(tool,now,fresh)
        if not tool or type(tool.GetHoldConfig)~="function" then return nil end
        local state=tool.clientState
        local c=S.Config
        local item=state and state.itemId
        local loadout=state and state.loadoutCode
        local layer=state and state.layer
        local skin=state and state.skinId
        local epoch=state and state.gunStateEpoch
        if not fresh and c and c.Tool==tool and c.State==state and c.Item==item and c.Loadout==loadout
            and c.Layer==layer and c.Skin==skin and c.Epoch==epoch and c.Base==tool._cfg and now-c.At<.1 then return c.Value end
        local ok,cfg=pcall(tool.GetHoldConfig,tool)
        if not ok or type(cfg)~="table" or type(cfg.orig)~="table" then return nil end
        c=c or {}
        c.Tool,c.State,c.Item,c.Loadout,c.Layer,c.Skin,c.Epoch=tool,state,item,loadout,layer,skin,epoch
        c.Base,c.At,c.Value=tool._cfg,now,cfg
        S.Config=c
        return cfg
    end
    local function weaponFireTime(cfg)
        local orig=cfg and cfg.orig
        local ms=orig and orig.fire and orig.fire.fireTimeMs
        if type(ms)=="number" and ms>0 then return ms/1000 end
        if cfg and type(cfg.fireInterval)=="number" and cfg.fireInterval>0 then return cfg.fireInterval end
        return max(K.FireInterval,0.05)
    end
    local function recordAutoShot(tool,cfg)
        if not S.OwnFire or S.FireTool~=tool then return end
        local now=clock()
        S.AutoShotAt,S.FireGeneration=now,S.FireGeneration+1
        S.AutoShots=(S.AutoShots or 0)+1
        S.AutoNext=now+max(weaponFireTime(cfg),K.FireInterval)
        if S.AutoSingle or S.AutoBurst and S.AutoShots>=(S.AutoBurstCount or 1) then S.AutoRelease=now end
    end
    function AC.velocity(rec)
        local v=rec.velocityEstimate
        if not AC.finite(v) or v:Dot(v)>(max(180,studsPerMeter*100))^2 then return V3(0,0,0) end
        return v
    end
    local function solve(a, point, tool, origin, now, force)
       
        if not force and not K.Prediction then return point end
        if not AC.finite(point) or not AC.finite(origin) then return nil end
        local cfg=holdConfig(tool,now,true)
        local orig=cfg and cfg.orig
        local b=orig and orig.ballistics
        if not b or type(b.muzzleVelocity)~="number" then AC.Stats.Reason="NoBallistics" return nil end
        local velocity=AC.velocity(a.Rec)
        local speed=b.muzzleVelocity*(b.muzzleVelocityScale or 1)*studsPerMeter
        local lifetime=(b.lifeTimeMs or 3000)/1000
        local relative=point-origin
        local range=relative.Magnitude
        if speed<=0 or range<.001 or range~=range then AC.Stats.Reason="InvalidRange" return nil end
        local limit=M.Trajectory.MAX_DISTANCE
        if type(limit)=="number" and range>limit+.01 then AC.Stats.Reason="BeyondRange" AC.Stats.Rejected=AC.Stats.Rejected+1 return nil end
        local old=S.Solution
        local tolerance=force and .12 or K.Part=="head" and .16 or .30
        if old and old.Record==a.Rec and old.Body==a.Rec.characterModel and old.Model==(a.Rec.characterModel and a.Rec.characterModel.model) and old.Tool==tool and old.Orig==orig
            and old.Muzzle==b.muzzleVelocity and old.Scale==b.muzzleVelocityScale and old.Gravity==b.gravityScale
            and old.Lifetime==b.lifeTimeMs and old.RangeLimit==b.maxRangeOverrideInches and old.Part==(force and "head" or K.Part) and old.Miss<=tolerance and old.Trajectory==M.Trajectory
            and now-old.At<.020 and (old.Origin-origin).Magnitude<.08 and (old.Target-point).Magnitude<.08
            and (old.Velocity-velocity).Magnitude<.25 then
            AC.Stats.CacheHits=AC.Stats.CacheHits+1
            AC.Stats.Miss,AC.Stats.Flight,AC.Stats.Reason=old.Miss,old.Flight,"Cached"
            return old.Point
        end
        -- A finite-speed intercept is the initial guess, not a distance-only snap.
        local aa=velocity:Dot(velocity)-speed*speed
        local bb=2*relative:Dot(velocity)
        local cc=relative:Dot(relative)
        local t=range/speed
        local disc=bb*bb-4*aa*cc
        if disc>=0 and abs(aa)>1e-8 then
            local root=math.sqrt(disc)
            local t1,t2=(-bb-root)/(2*aa),(-bb+root)/(2*aa)
            if t1>0 and t2>0 then t=min(t1,t2) elseif t1>0 then t=t1 elseif t2>0 then t=t2 end
        end
        local horizon=min(lifetime,max(.1,t*2+.1))
        local aim=point+velocity*t
        local residual,flight,iterations=math.huge,0,0
        local path
        AC.Stats.Solves=AC.Stats.Solves+1
        for iteration=1,6 do
            local delta=aim-origin
            if delta.Magnitude<.001 then return nil end
            local tr=M.Trajectory.Build(cfg,origin,delta.Unit,horizon)
            path=tr
            AC.Stats.Builds=AC.Stats.Builds+1
            local points=tr and tr.points
            local tick=tr and tr.tick
            if type(points)~="table" or type(tick)~="number" or tick<=0 then AC.Stats.Reason="InvalidTrajectory" return nil end
            local best,ex,ey,ez,bestTime
            local maxFrame=min(#points-1,tr.maxFrame or #points-1)
            for i=1,maxFrame do
                local p,q=points[i],points[i+1]
                local at=(i-1)*tick
                local rx,ry,rz=p.X-point.X-velocity.X*at,p.Y-point.Y-velocity.Y*at,p.Z-point.Z-velocity.Z*at
                local dx,dy,dz=q.X-p.X-velocity.X*tick,q.Y-p.Y-velocity.Y*tick,q.Z-p.Z-velocity.Z*tick
                local den=dx*dx+dy*dy+dz*dz
                local u=den>1e-10 and clamp(-(rx*dx+ry*dy+rz*dz)/den,0,1) or 0
                local x,y,z=rx+dx*u,ry+dy*u,rz+dz*u
                local squared=x*x+y*y+z*z
                if not best or squared<best then best,ex,ey,ez,bestTime=squared,-x,-y,-z,at+u*tick end
            end
            if not best then AC.Stats.Reason="EmptyTrajectory" return nil end
            residual,flight,iterations=math.sqrt(best),bestTime,iteration
            if residual<.025 then break end
            if iteration<6 then aim=aim+V3(ex,ey,ez) end
        end
        AC.Stats.Miss,AC.Stats.Flight,AC.Stats.Iterations=residual,flight,iterations
        if residual>tolerance or flight>lifetime then
            AC.Stats.Reason="NoIntercept" AC.Stats.Rejected=AC.Stats.Rejected+1 return nil
        end
        AC.Stats.Reason="Solved"
        local penOK,pen=pcall(M.Trajectory.TraceWorld,path,M.WorldRay.Cast)
        if not penOK then pen=nil end
        S.Solution={Uid=a.Uid,Record=a.Rec,Body=a.Rec.characterModel,Model=a.Rec.characterModel and a.Rec.characterModel.model,Tool=tool,Orig=orig,Trajectory=M.Trajectory,Part=force and "head" or K.Part,
            At=now,Origin=origin,Target=point,Velocity=velocity,Point=aim,Flight=flight,Miss=residual,Path=path,Pen=pen,
            Muzzle=b.muzzleVelocity,Scale=b.muzzleVelocityScale,Gravity=b.gravityScale,Lifetime=b.lifeTimeMs,RangeLimit=b.maxRangeOverrideInches}
        return aim
    end
    local function aimAt(cam,point,dt,instant,actor)
        local base=type(M.Cam.GetAimCFrame)=="function" and M.Cam.GetAimCFrame() or cam.CFrame
        local current=base.LookVector
        local yaw,pitch=atan2(-current.X,-current.Z),math.asin(clamp(current.Y,-1,1))
        local localPosition=base:PointToObjectSpace(cam.CFrame.Position)
        local visual=base.Rotation:ToObjectSpace(cam.CFrame.Rotation):Inverse()
        local target=current
        for _=1,5 do
            local candidate=CFrame.lookAt(base.Position,base.Position+target)
            local origin=candidate:PointToWorldSpace(localPosition)
            if (point-origin).Magnitude<0.001 then return end
            target=(CFrame.lookAt(origin,point).Rotation*visual).LookVector
        end
        local ty,tp=atan2(-target.X,-target.Z),math.asin(clamp(target.Y,-1,1))
        local alpha=instant and 1 or 1-math.exp(-clamp(dt,0,0.1)*60/max(K.Smooth,1))
        local dy=(ty-yaw+math.pi)%(2*math.pi)-math.pi
        local now=clock()
        local prior=S.AimFilter
        local model=actor and actor.Rec.characterModel and actor.Rec.characterModel.model
        local life=actor and actor.Life
        local feedYaw,feedPitch=0,0
        if not instant and prior and actor and prior.Uid==actor.Uid and prior.Record==actor.Rec
            and prior.Model==model and prior.Camera==cam and prior.Session==(life and life.session)
            and prior.Life==(life and life.life) then
            local elapsed=now-prior.At
            if elapsed>.0001 and elapsed<=.1 then
                local change=(ty-prior.Yaw+math.pi)%(2*math.pi)-math.pi
                local changePitch=tp-prior.Pitch
                if abs(change)<.2 and abs(changePitch)<.2 then
                    local scale=clamp(dt/elapsed,0,2)
                    feedYaw,feedPitch=change*scale,changePitch*scale
                end
            end
        end
        S.AimFilter={Uid=actor and actor.Uid,Record=actor and actor.Rec,Model=model,Camera=cam,
            Session=life and life.session,Life=life and life.life,At=now,Yaw=ty,Pitch=tp}
        yaw=yaw+dy*alpha+feedYaw*(1-alpha)
        pitch=clamp(pitch+(tp-pitch)*alpha+feedPitch*(1-alpha),-1.483529864,1.483529864)
        M.Cam.SetAimLookVector(V3(-math.sin(yaw)*math.cos(pitch),math.sin(pitch),-math.cos(yaw)*math.cos(pitch)))
        S.AimWorld=point
    end
    local function aimPoint(a,origin,wall)
        for _,part in ipairs({"head","chest","pelvis"}) do
            local p=pointOf(a,part,true)
            if p and (not wall or sight(a,p,origin,true)) then return p end
        end
        return nil
    end
    local function paused()
        return not S.Ready or not S.Focus or US:GetFocusedTextBox() ~= nil
            or GS.MenuIsOpen or w._destroyed or w.Open and not w.Minimized
    end
    local Spin={}
    S.SpinStats={Commands=0,Active=false}
    function Spin.apply(command)
        local stats=S.SpinStats
        if not K.Spin or paused() then Spin.At=nil stats.Active=false return end
        local life=M.Life.Get(LP.UserId)
        if not life or life.phase~="Alive" then Spin.At=nil stats.Active=false return end
        local cd=characters()[LP.UserId]
        local state=M.CM.localChickynoid and M.CM.localChickynoid.simulation
        state=state and state.state
        if state and (state.dead and state.dead>0 or state.frozen and state.frozen>0 or state.origMantleActive==1) then
            Spin.At=nil stats.Active=false return
        end
        local now=clock()
        if not Spin.At or Spin.Session~=life.session or Spin.Life~=life.life then
            Spin.Angle=type(command.mantleYaw)=="number" and command.mantleYaw or cd and cd.characterData and cd.characterData.angle or 0
            Spin.At,Spin.Session,Spin.Life=now,life.session,life.life
        end
        local elapsed=clamp(now-Spin.At,0,.1)
        Spin.At=now
        local sign=K.SpinMode=="反向" and -1 or 1
        Spin.Angle=(Spin.Angle+sign*clamp(tonumber(K.SpinSpeed) or 2.5,0,12)*math.pi*2*elapsed)%(math.pi*2)
        command.shiftLock=1
        command.mantleYaw=Spin.Angle
        stats.Angle,stats.Active,stats.Commands=Spin.Angle,true,stats.Commands+1
    end
    local function correctedAim(original,self,...)
        local result
        local third=K.Third and S.View.Active and S.View.Eye and type(self)=="table" and (self==M.Generate or self.client==M.CM)
        if third then
            result=table.pack(pcall(function(...)
                local camera=workspace.CurrentCamera
                local frame=M.Cam.GetFrame()
                local eye=S.View.Eye
                if camera and frame and frame.presentationCFrame and S.View.LastCamera==camera then
                    local endpoint=camera.CFrame.Position+camera.CFrame.LookVector*2000
                    local hit=M.WorldRay.Cast(camera.CFrame.Position,endpoint)
                    if hit and typeof(hit.Position)=="Vector3" then endpoint=hit.Position end
                    if (endpoint-eye.Position):Dot(camera.CFrame.LookVector)<=0.01 then
                        endpoint=eye.Position+camera.CFrame.LookVector*2000
                        hit=M.WorldRay.Cast(eye.Position,endpoint)
                        if hit and typeof(hit.Position)=="Vector3" then endpoint=hit.Position end
                    end
                    if (endpoint-eye.Position).Magnitude>0.01 then
                        S.Shot=true
                        M.Cam.SetShotOffset(S.Owner,frame.presentationCFrame:ToObjectSpace(CFrame.lookAt(eye.Position,endpoint)))
                    end
                end
                return original(self,...)
            end,...))
            releaseShot()
            if not result[1] then error(result[2],0) end
            local values={n=result.n-1}
            for i=2,result.n do values[i-1]=result[i] end
            result=values
        else result=table.pack(original(self,...)) end
        local command=result[1]
        if type(command)~="table" or type(self)~="table" or self~=M.Generate and self.client~=M.CM then return table.unpack(result,1,result.n) end
        S.ShotTarget=nil
        Spin.apply(command)
        if not (K.Track or K.Rage) or (command.f~=1 and command.fireIntent~=1) or paused() then return table.unpack(result,1,result.n) end
        AC.Stats.Reason="Searching" AC.Stats.TraceReady=false
        local origin=command.fo
        if typeof(origin)~="Vector3" then return table.unpack(result,1,result.n) end
        local cam=workspace.CurrentCamera
        local own=M.Life.Get(LP.UserId)
        local tool=M.Tool.GetSelectedTool()
        if not cam or not own or own.phase~="Alive" or not tool or not tool.isGun then return table.unpack(result,1,result.n) end
        local now=clock()
        if now-(S.GatherAt or 0)>0.025 then gather(cam) end
        local wall=not K.Rage or K.RageWall
        local a=pick(cam,K.TrackFov,wall,K.TrackPriority,K.TrackDistance,false,"head",true,origin)
        if not a then AC.Stats.Reason="NoTarget" return table.unpack(result,1,result.n) end
        local target=aimPoint(a,origin,wall)
        if not target then AC.Stats.Reason="NoHitPose" return table.unpack(result,1,result.n) end
        local point=target and solve(a,target,tool,origin,now,true)
        AC.Stats.Target=a.Uid AC.Stats.Origin=origin AC.Stats.TargetPoint=target
        AC.Stats.Selections=AC.Stats.Selections+1
        local state=readLife(a.Uid,a.Rec)
        if not point or not state or not live(a.Uid,a.Rec,state) then return table.unpack(result,1,result.n) end
        if wall and not Cover.path(a,origin,point,S.Solution) then AC.Stats.Reason="CoveredPath" return table.unpack(result,1,result.n) end
        local cameraFrame=M.Cam.GetFrame()
        if not cameraFrame or not cameraFrame.presentationCFrame then AC.Stats.Reason="NoCameraFrame" return table.unpack(result,1,result.n) end
        local traceOK,trace=pcall(function()
            local offset=cameraFrame.presentationCFrame:ToObjectSpace(CFrame.lookAt(origin,point))
            S.Shot=true
            M.Cam.SetShotOffset(S.Owner,offset)
            local data=table.create(14,0)
            return M.Cam.CaptureAimTrace(data) and data or nil
        end)
        releaseShot()
        if not traceOK or not trace then AC.Stats.Reason="AimTraceFailed" return table.unpack(result,1,result.n) end
        command.aimTrace=trace
        S.ShotTarget=a.Uid
        S.AimSamples[#S.AimSamples+1]={Uid=a.Uid,Session=state.session,Life=state.life,Origin=origin,Aim=point,At=now,Tool=tool}
        while #S.AimSamples>32 or S.AimSamples[1] and now-S.AimSamples[1].At>0.25 do table.remove(S.AimSamples,1) end
        command.fa=point
        AC.Stats.CommandPoint=point AC.Stats.TraceReady=true AC.Stats.At=now
        S.Counters.LocalCommands=(S.Counters.LocalCommands or 0)+1
        return table.unpack(result,1,result.n)
    end
    updateAimHook=function()
        if (K.Track or K.Rage or K.Third or K.Spin) and not S.AimHook then
            S.AimHook=installExport(M.Generate,"GenerateCommand",correctedAim)
        end
    end
    restoreAim=function()
        S.ShotTarget=nil
        S.Spin=nil
        S.AimSamples={}
        releaseShot()
    end

    local hitEvent=M.Network.unordered("GunHitReport")
    S.TrailDone=setmetatable({},{__mode="k"})
    S.ReportOnce={}
    cancelLanding=function(b,state)
        if not state or not state.Event or not b.events then return end
        for i=#b.events,1,-1 do if b.events[i]==state.Event then table.remove(b.events,i) end end
        state.Event=nil
    end
    clearCombat=function()
        releaseFire()
        releaseShot()
        S.ShotTarget,S.AutoTarget,S.TriggerUid,S.Solution=nil,nil,nil,nil
        S.AimFilter=nil
        S.Spin=nil
        if S.AimStats then S.AimStats.Target=nil S.AimStats.TraceReady=false end
        S.AimSamples={}
        for b,state in pairs(S.LiveBullets) do cancelLanding(b,state) end
        S.LiveBullets={}
    end
    restoreRage=function()
        clearCombat()
        S.ShotContexts=setmetatable({},{__mode="k"})
    end
    local function reportDispatch(original,self,shotKey,pelletIndex,...)
        if self~=hitEvent then return original(self,shotKey,pelletIndex,...) end
        local shot=S.Shots[tostring(shotKey)]
        local pellet=shot and shot.Pellets[pelletIndex]
        if pellet then
            pellet.Reported=true
            S.Counters.NativeReports=(S.Counters.NativeReports or 0)+1
            S.Counters.Reports=(S.Counters.Reports or 0)+1
        end
        return original(self,shotKey,pelletIndex,...)
    end
    local function recordFire(tool,cfg,command)
        local now=clock()
        local ctx={Tool=tool,Cfg=cfg,At=now,Rage=K.Rage,Fired=false,Command=command}
        if type(command)~="table" then return ctx end
        local origin,aim=command.fo,command.fa
        if typeof(origin)=="Vector3" and typeof(aim)=="Vector3" then
            local best,bestScore
            for i=#S.AimSamples,1,-1 do
                local sample=S.AimSamples[i]
                if now-sample.At>0.25 then break end
                if sample.Tool==tool then
                    local score=(sample.Origin-origin).Magnitude+(sample.Aim-aim).Magnitude
                    if bestScore==nil or score<bestScore then best,bestScore=sample,score end
                end
            end
            if best and bestScore<0.6 then ctx.Uid,ctx.Session,ctx.Life=best.Uid,best.Session,best.Life end
        end
        S.ShotContexts[command]=ctx
        return ctx
    end
    local function ended(b,hit,dir)
        if S.Dead or not b or type(hit)~="table" then return end
        S.Counters.Predicted=(S.Counters.Predicted or 0)+1
        local shot=S.Shots[tostring(b.shotKey)]
        if not shot then return end
        local pellet=shot and shot.Pellets[b.pelletIndex]
        if pellet then pellet.Location,pellet.Endpoint=hit.location,hit.position end
        if K.Tracers and typeof(hit.position)=="Vector3" then trail(b,hit.position,true) end
    end
    local function shotDispatch(original,tool,cfg,command,empty)
        if type(command)~="table" or not tool or not tool.isGun or tool~=M.Tool.GetSelectedTool()
            or command.shotKey==nil and command.localFrame==nil or tool.client and tool.client~=M.CM
            or not (K.Rage or K.Tracers or K.Track or K.RageFire or K.NoSpread or K.HitLog or K.HitSound~="None") then
            return original(tool,cfg,command,empty)
        end
        local ok,err=pcall(recordFire,tool,cfg,command)
        if not ok then once("shot",err) end
        local result=table.pack(pcall(original,tool,cfg,command,empty))
        S.ShotContexts[command]=nil
        if not result[1] then error(result[2],0) end
        return table.unpack(result,2,result.n)
    end
    local function localBullet(b,cfg,command,origin,direction,pelletIndex,ctx)
        S.Counters.LocalBullets=(S.Counters.LocalBullets or 0)+1
        if not ctx.Fired then
            ctx.Fired=true recordAutoShot(ctx.Tool,cfg)
            AC.Stats.LastBulletKey=b.shotKey AC.Stats.LastSpread=command.gunSpreadDeg
            local requested=AC.finite(command.fa) and command.fa-origin
            if requested and requested.Magnitude>.001 and AC.finite(direction) and direction.Magnitude>.001 then
                AC.Stats.LastRayErrorDegrees=math.deg(math.acos(clamp(requested.Unit:Dot(direction.Unit),-1,1)))
            end
            if ctx.Uid and K.Rage then
                ctx.State=readLife(ctx.Uid)
                ctx.Record=characters()[ctx.Uid]
            end
        end
        observe(b,cfg,command,origin,ctx)
        if ctx.Uid and K.Rage and ctx.State and live(ctx.Uid,ctx.Record,ctx.State,false,true)
            and ctx.State.session==ctx.Session and ctx.State.life==ctx.Life then
            S.LiveBullets[b]={Uid=ctx.Uid,Session=ctx.Session,Life=ctx.Life,Created=clock(),Tool=ctx.Tool}
        end
        if K.Tracers then trail(b,nil,false) end
    end
    local function bulletDispatch(original,cfg,command,origin,direction,pelletIndex)
        local b=original(cfg,command,origin,direction,pelletIndex)
        local ctx=type(command)=="table" and S.ShotContexts[command]
        if not ctx or ctx.Tool~=M.Tool.GetSelectedTool() or not b or not b.active then return b end
        local ok,err=pcall(localBullet,b,cfg,command,origin,direction,pelletIndex,ctx)
        if not ok then once("bullet",err) end
        return b
    end
    local function predictDispatch(original,b,hit,dir)
        local result=table.pack(original(b,hit,dir))
        local ok,err=pcall(ended,b,hit,dir)
        if not ok then once("impactfx",err) end
        return table.unpack(result,1,result.n)
    end
    updateRageHook=function()
        local needed=K.Rage or K.Track or K.Trigger or K.Tracers or K.HitLog or K.HitSound~="None"
        if needed and not S.BulletHook then
            S.ReportHook=installExport(hitEvent,"FireServer",reportDispatch)
            S.OnShotHook=installExport(M.Gun,"OnShot",shotDispatch)
            S.PredictHook=installExport(M.Feedback,"Predict",predictDispatch)
            S.BulletHook=installExport(M.Bullet,"Fire",bulletDispatch)
        end
    end
    local function nearerCharacter(chars,uid,p,dir,radius,length,hit,pen,dist0)
        for otherUid,other in pairs(chars) do
            if otherUid~=uid and otherUid~=LP.UserId and type(other)=="table" and typeof(other.position)=="Vector3" then
                local cm=other.characterModel
                if not cm or not (cm.corpseOwned or cm.destroyed) then
                    local v=other.position-p
                    local along=v:Dot(dir)
                    if along>=-8 and along<=hit.dist+8 and v:Dot(v)-along*along<100 then
                        local pos,stance,yaw=M.Bullet.PoseOf(other)
                        local pose=M.Bullet.HitPoseOf(other,pos)
                        local otherHit=M.Ballistics.CastPlayer(p,dir,radius,length,pos,stance,yaw,pose,hit.dist)
                        if otherHit and otherHit.dist<hit.dist and M.Ballistics.PenetrationAt(pen,dist0+otherHit.dist) then return true end
                    end
                end
            end
        end
        return false
    end
    local function landingStep(dt)
        if S.Dead or not next(S.LiveBullets) then return end
        local now=clock()
        for bullet,state in pairs(S.LiveBullets) do
            if not K.Rage or not bullet.active or bullet.finalAt~=nil
                or now-(state.Created or now)>max(4,(bullet.trajectory and bullet.trajectory.lifetime or 3)+1) then
                S.LiveBullets[bullet]=nil
            end
        end
    end

    local function triggerTarget(cam)
        local target,origin=M.Cam.GetShotRay()
        local delta=target-origin
        local length=delta.Magnitude
        if length<.001 then return nil end
        local direction=delta/length
        local best,bestDistance=nil,K.AimDistance*studsPerMeter
        for _,actor in ipairs(S.Snapshots) do
            if eligible(actor,K.AimDistance) then
                local pose=AC.pose(actor)
                local pos,stance,yaw=actor.HitPosition,actor.HitStance,actor.HitYaw
                local hit=M.Ballistics.CastPlayer(origin,direction,0,bestDistance,pos,stance,yaw,pose,bestDistance)
                if hit and hit.dist<bestDistance and AC.finite(hit.position)
                    and sight(actor,hit.position,origin,true) then best,bestDistance=actor,hit.dist end
            end
        end
        return best
    end
    local function pulse(tool,now)
        local cfg=holdConfig(tool,now)
        if not cfg or not cfg.orig then releaseFire() return end
        local tm=tool.toolModule
        local usable=not tm or type(tm.CanUseTool)~="function" or tm:CanUseTool()
        if not usable or M.Tool.IsExtraHeld() then
            if S.OwnFire then releaseFire() end
            return
        end
        local ammo=tool.clientState and tool.clientState.ammo
        if type(ammo)=="number" and ammo<=0 and not cfg.infiniteAmmo and not K.Infinite then
            if S.OwnFire then releaseFire() end
            return
        end
        if S.OwnFire and S.FireTool~=tool then releaseFire() end
        if S.OwnFire then
            if (S.AutoSingle or S.AutoBurst) and now>=S.AutoRelease then
                local nextShot=S.AutoNext or now
                releaseFire()
                S.AutoRetry=max(nextShot,now+0.025)
            end
            return
        end
        if now<S.AutoRetry then return end
        local single=M.Gunsmith.IsSingleShot(cfg.orig)
        local burst=not single and cfg.orig.fireType==2
        local interval=weaponFireTime(cfg)
        local count=burst and max(1,cfg.orig.burstCount or 1) or 1
        S.OwnFire,S.FireTool,S.AutoSingle,S.AutoBurst=true,tool,single,burst
        S.AutoBurstCount,S.AutoShots=count,0
        S.AutoRelease=single and now+max(0.3,interval*1.2) or burst and now+max(0.3,interval*(count+1)) or math.huge
        S.AutoNext=now+max(interval,K.FireInterval)
        local ok,value=pcall(M.Tool.BeginUse,S.Source)
        if not ok or value~=true or M.Tool.GetSelectedTool()~=tool then
            releaseFire()
            S.AutoRetry=now+0.1
            if not ok then once("fire",value) end
        end
    end

    local WMods={Cache=setmetatable({},{__mode="k"}),Layers=setmetatable({},{__mode="k"})}
    function WMods.clone(value)
        local copy={} for key,item in pairs(value or {}) do copy[key]=item end return copy
    end
    function WMods.localTool(tool)
        return type(tool)=="table" and tool==M.Tool.GetSelectedTool() and tool.isGun
            and (tool.client==nil or tool.client==M.CM)
    end
    function WMods.localState(state,timers)
        local tool=M.Tool.GetSelectedTool()
        return WMods.localTool(tool) and (tool.clientState==state or tool.timers~=nil and tool.timers==timers)
    end
    function WMods.tuned(cfg)
        if not K.Infinite or type(cfg)~="table" or type(cfg.orig)~="table" then return cfg end
        local copy=WMods.Cache[cfg]
        if not copy then copy={} WMods.Cache[cfg]=copy end
        clear(copy)
        for key,value in pairs(cfg) do copy[key]=value end
        copy.infiniteAmmo=true
        copy.orig=cfg.orig
        return copy
    end
    function WMods.stateStep(original,state,timers,cfg,...)
        if WMods.localState(state,timers) then cfg=WMods.tuned(cfg) end
        return original(state,timers,cfg,...)
    end
    function WMods.directions(original,cfg,command,origin,forward)
        if K.NoSpread and S.ShotContexts[command] then
            local copy=WMods.clone(command)
            copy.gunSpreadDeg=0
            return original(cfg,copy,origin,forward)
        end
        return original(cfg,command,origin,forward)
    end
    function WMods.zeroAngles(value)
        if type(value)~="table" then return value end
        local copy=WMods.clone(value)
        for _,key in ipairs({"pitch","yaw","roll"}) do if type(copy[key])=="number" then copy[key]=0 end end
        return copy
    end
    function WMods.inject(original,rotation,...)
        if K.NoRecoil and WMods.localTool(M.Tool.GetSelectedTool()) then return end
        return original(rotation,...)
    end
    function WMods.frame(original,...)
        local value=original(...)
        if K.NoRecoil and WMods.localTool(M.Tool.GetSelectedTool()) and type(value)=="table" then
            local copy=WMods.clone(value)
            copy.gunAngles=WMods.zeroAngles(value.gunAngles)
            return copy
        end
        return value
    end
    function WMods.roll(original,...)
        if K.NoRecoil and WMods.localTool(M.Tool.GetSelectedTool()) then return nil end
        return original(...)
    end
    function WMods.addLayer(original,name,order,fn)
        if name=="GunRecoilRoll" and type(fn)=="function" then
            local raw=fn
            fn=function(...) return WMods.roll(raw,...) end
            S.RecoilLayerReady=true
        end
        return original(name,order,fn)
    end
    function WMods.captureLayer()
        local values
        local getter=getupvalues or debug and debug.getupvalues
        local target=S.LayerHook and S.LayerHook.Original or M.Cam.AddVisualLayer
        if type(getter)=="function" then
            local ok,result=pcall(getter,target)
            if ok and type(result)=="table" then values=result end
        elseif debug and type(debug.getupvalue)=="function" then
            values={}
            for i=1,24 do
                local ok,name,value=pcall(debug.getupvalue,target,i)
                if not ok or name==nil then break end
                values[i]=value~=nil and value or name
            end
        end
        for _,list in pairs(values or {}) do
            if type(list)=="table" then
                for _,layer in pairs(list) do
                    if type(layer)=="table" and rawget(layer,"name")=="GunRecoilRoll"
                        and type(rawget(layer,"fn"))=="function" and not WMods.Layers[layer] then
                        WMods.Layers[layer]=installExport(layer,"fn",WMods.roll)
                        S.RecoilLayerReady=true
                    end
                end
            end
        end
    end
    updateWeaponMods=function()
        S.Config=nil
        if not S.WeaponHooks and (K.Infinite or K.NoRecoil or K.NoSpread) then
            S.WeaponHooks={}
            for _,entry in ipairs({
                {M.GunState,"step",WMods.stateStep},{M.Spread,"ShotDirections",WMods.directions},
                {M.CameraInput,"injectRotation",WMods.inject},{M.Recoil,"GetPresentationFrame",WMods.frame},
            }) do S.WeaponHooks[#S.WeaponHooks+1]=installExport(entry[1],entry[2],entry[3]) end
            S.LayerHook=installExport(M.Cam,"AddVisualLayer",WMods.addLayer)
        end
        if K.NoRecoil and not S.RecoilLayerReady then WMods.captureLayer() end
    end
    restoreWeaponMods=function()
        K.Infinite,K.NoRecoil,K.NoSpread=false,false,false
        S.Config=nil WMods.Cache={}
    end
    local function autoReload(tool,now)
        if not K.Rage or not K.RageReload or not WMods.localTool(tool) then return false end
        local cfg=holdConfig(tool,now)
        local state=tool.clientState
        if not cfg or not state or cfg.infiniteAmmo or K.Infinite then return false end
        if type(state.ammo)~="number" or state.ammo>0 then return false end
        releaseFire()
        if state.reloading==1 then return true end
        if type(tool.GetReserveAmmo)=="function" then
            local ok,reserve=pcall(tool.GetReserveAmmo,tool)
            if ok and type(reserve)=="number" and reserve<=0 and not state.infiniteReserve then return true end
        end
        if S.ReloadTool~=tool then S.ReloadTool,S.ReloadAt=tool,-math.huge end
        if now-(S.ReloadAt or 0)<0.9 then return true end
        S.ReloadAt=now
        local ok,err=pcall(M.Bus.emit,"GunReloadRequest")
        if not ok then once("autoreload",err) else S.Counters.Reloads=(S.Counters.Reloads or 0)+1 end
        return true
    end

    local Look={Name="ByCcat.View."..S.Id}
    function Look.character()
        local cm=M.CM.characterModel
        local model=cm and not cm.destroyed and not cm.corpseOwned and cm.model
        if model and model.Parent then return model end
    end
    function Look.setAttribute(value)
        local view=S.View
        if not view.AttributeSet then
            view.Attribute=LP:GetAttribute("StudioThirdPerson")
            view.AttributeSet=true
        end
        view.Forced=value
        if LP:GetAttribute("StudioThirdPerson")~=value then LP:SetAttribute("StudioThirdPerson",value) end
    end
    restoreView=function()
        local view=S.View
        view.Active=false
        if view.AttributeSet then
            if LP:GetAttribute("StudioThirdPerson")==view.Forced then LP:SetAttribute("StudioThirdPerson",view.Attribute) end
            view.AttributeSet=false view.Attribute=nil view.Forced=nil
        end
        local camera=workspace.CurrentCamera
        if camera and view.LastCamera==camera and view.Last and camera.CFrame==view.Last then camera.CFrame=view.Base end
        view.Model,view.Eye,view.Offset,view.Distance,view.Camera=nil,nil,nil,nil,nil
        view.Last,view.LastCamera,view.Base,view.Mode=nil,nil,nil,nil
    end
    function Look.clearOffset()
        local view=S.View
        view.Eye,view.Offset,view.Distance,view.Camera=nil,nil,nil,nil
        view.Last,view.LastCamera,view.Base=nil,nil,nil
    end
    local rayShifts={0.22,-0.22}
    local function rayDistance(ox,oy,oz,ex,ey,ez,dx,dy,dz)
        local hit=M.WorldRay.Cast(V3(ox,oy,oz),V3(ex,ey,ez))
        if hit and typeof(hit.Position)=="Vector3" then
            local hx,hy,hz=hit.Position.X-ox,hit.Position.Y-oy,hit.Position.Z-oz
            return max(0,hx*dx+hy*dy+hz*dz-0.3)
        end
    end
    function Look.distance(frame,delta)
        local length=delta.Magnitude
        if length<0.01 then return 0 end
        local dir=delta/length
        local dx,dy,dz=dir.X,dir.Y,dir.Z
        local px,py,pz=frame.Position.X,frame.Position.Y,frame.Position.Z
        local rx,ry,rz=frame.RightVector.X,frame.RightVector.Y,frame.RightVector.Z
        local ux,uy,uz=frame.UpVector.X,frame.UpVector.Y,frame.UpVector.Z
        local ex,ey,ez=px+delta.X,py+delta.Y,pz+delta.Z
        local distance=length
        local d=rayDistance(px,py,pz,ex,ey,ez,dx,dy,dz)
        if d and d<distance then distance=d end
        for _,shift in ipairs(rayShifts) do
            d=rayDistance(px+rx*shift,py+ry*shift,pz+rz*shift,ex+rx*shift,ey+ry*shift,ez+rz*shift,dx,dy,dz)
            if d and d<distance then distance=d end
            d=rayDistance(px+ux*shift,py+uy*shift,pz+uz*shift,ex+ux*shift,ey+uy*shift,ez+uz*shift,dx,dy,dz)
            if d and d<distance then distance=d end
        end
        return distance
    end
    function Look.layer(dt,frame)
        if S.Dead or not K.Third then restoreView() return nil end
        local camera=workspace.CurrentCamera
        local model=Look.character()
        local life=M.Life.Get(LP.UserId)
        if not camera or camera.CameraType~=Enum.CameraType.Custom or not model or not life or life.phase~="Alive" then
            restoreView() return nil
        end
        local view=S.View
        local delta=frame:PointToWorldSpace(V3(K.ThirdSide,K.ThirdHeight,K.ThirdDistance))-frame.Position
        local distance=Look.distance(frame,delta)
        local minimum=min(view.Active and 1.65 or 2.05,max(0,delta.Magnitude-0.05))
        if distance<minimum then
            view.Model,view.Mode,view.Active=model,"NearWall",false
            Look.setAttribute(false)
            Look.clearOffset()
            return nil
        end
        local changed=view.Model~=model or view.Camera~=camera
        if changed then view.Distance=nil end
        view.Model,view.Active,view.Mode=model,true,"Third"
        Look.setAttribute(true)
        local prior=view.Distance
        if prior and prior<distance then
            distance=prior+(distance-prior)*(1-math.exp(-clamp(dt or 0,0,0.1)*18))
        end
        view.Distance,view.Camera,view.Eye=distance,camera,frame
        local offset=CFrame.new(frame:VectorToObjectSpace(delta.Unit*distance))
        view.Offset,view.Base,view.Last,view.LastCamera=offset.Position,frame,frame*offset,camera
        return offset
    end
    function Look.watch()
        if not K.Third then restoreView() return end
        local view=S.View
        local model=Look.character()
        local life=M.Life.Get(LP.UserId)
        local camera=workspace.CurrentCamera
        if not model or not life or life.phase~="Alive" or not camera or camera.CameraType~=Enum.CameraType.Custom
            or view.Active and not M.Cam.GetFrame() then restoreView() end
    end
    updateView=function()
        if not S.View.Installed then
            M.Cam.AddVisualLayer(Look.Name,10000,function(dt,cf)
                local ok,value=pcall(Look.layer,dt,cf)
                if ok then return value end
                S.View.Error=tostring(value) K.Third=false
                if CT.Third then CT.Third:Set(false,true) end
                pcall(restoreView) once("view-runtime",value)
                return nil
            end)
            S.View.Installed=true
        end
        if K.Third then
            local model=Look.character()
            local life=M.Life.Get(LP.UserId)
            if model and life and life.phase=="Alive" then Look.setAttribute(true) end
        else restoreView() end
    end

    function Look.restorePart(part,t)
        pcall(function()
            if part.Material==Enum.Material.ForceField then part.Material=t.Material end
            if part.Color==t.LastColor then part.Color=t.Color end
            if t.Texture~=nil and part.TextureID=="" then part.TextureID=t.Texture end
            if t.Variant~=nil and part.MaterialVariant=="" then part.MaterialVariant=t.Variant end
            for _,surface in ipairs(t.Surfaces) do if surface.Parent==nil then surface.Parent=part end end
        end)
    end
    restoreBody=function()
        for _,c in ipairs(S.Body.Conns) do disconnect(c) end
        for part,t in pairs(S.Body.Saved) do Look.restorePart(part,t) end
        S.Body.Saved=setmetatable({},{__mode="k"}) S.Body.Parts={} S.Body.Conns={}
        S.Body.Actor=nil S.Body.Model=nil S.Body.FirstPerson=nil S.Body.FirstPersonModel=nil S.Body.Dirty=true
    end
    function Look.scanBody(actor,model)
        local fp=actor and actor.hero and actor.hero.firstPerson
        if fp and fp.leased==false then fp=nil end
        local fpModel=fp and fp.model
        if S.Body.FirstPerson~=fp or S.Body.FirstPersonModel~=fpModel then
            S.Body.FirstPerson,S.Body.FirstPersonModel=fp,fpModel
            S.Body.Dirty=true
        end
        if S.Body.Actor~=actor or S.Body.Model~=model then
            restoreBody()
            S.Body.Actor,S.Body.Model=actor,model
            if model then
                S.Body.Conns[#S.Body.Conns+1]=model.DescendantAdded:Connect(function() S.Body.Dirty=true end)
                S.Body.Conns[#S.Body.Conns+1]=model.DescendantRemoving:Connect(function() S.Body.Dirty=true end)
            end
        end
        if not S.Body.Dirty then return end
        S.Body.Dirty=false
        local parts,seen={},{}
        local meshes=actor and actor.meshes
        if type(meshes)=="table" then
            for _,part in pairs(meshes) do
                if typeof(part)=="Instance" and part:IsA("BasePart") and part.Parent and not seen[part] then
                    seen[part]=true parts[#parts+1]=part
                end
            end
        end
        if fp and fpModel and fpModel.Parent and fp.rig and type(fp.rig.meshes)=="table" then
            for _,part in pairs(fp.rig.meshes) do
                if typeof(part)=="Instance" and part:IsA("BasePart") and part.Parent and not seen[part] then
                    seen[part]=true parts[#parts+1]=part
                end
            end
        end
        if #parts==0 and model then
            for _,part in ipairs(model:GetDescendants()) do
                if part:IsA("BasePart") and part.Name~="HumanoidRootPart" and part.Name~="Root"
                    and (part.Parent==model or part:GetAttribute("CodThirdPersonMesh")==true) then
                    parts[#parts+1]=part seen[part]=true
                end
            end
        end
        for part,t in pairs(S.Body.Saved) do
            if not seen[part] then Look.restorePart(part,t) S.Body.Saved[part]=nil end
        end
        S.Body.Parts=parts
    end
    bodyStep=function()
        if not K.BodyFF then
            if next(S.Body.Saved) then restoreBody() end
            return
        end
        local model=Look.character()
        local cm=M.CM.characterModel
        local actor=cm and cm.model==model and cm.origBodyPlayer
        if not model then if S.Body.Model then restoreBody() end return end
        Look.scanBody(actor,model)
        for _,part in ipairs(S.Body.Parts) do
            if part.Parent then
                local t=S.Body.Saved[part]
                if not t then
                    t={Material=part.Material,Color=part.Color,Surfaces={}}
                    if part:IsA("MeshPart") then t.Texture=part.TextureID t.Variant=part.MaterialVariant end
                    S.Body.Saved[part]=t
                end
                for _,surface in ipairs(part:GetChildren()) do
                    if surface:IsA("SurfaceAppearance") then
                        local known=false
                        for _,old in ipairs(t.Surfaces) do if old==surface then known=true break end end
                        if not known then t.Surfaces[#t.Surfaces+1]=surface end
                        surface.Parent=nil
                    end
                end
                if t.LastColor then
                    if part.Material~=Enum.Material.ForceField then t.Material=part.Material end
                    if part.Color~=t.LastColor then t.Color=part.Color end
                    if t.Texture~=nil and part.TextureID~="" then t.Texture=part.TextureID end
                    if t.Variant~=nil and part.MaterialVariant~="" then t.Variant=part.MaterialVariant end
                end
                if t.Texture~=nil then part.TextureID="" end
                if t.Variant~=nil then part.MaterialVariant="" end
                part.Material=Enum.Material.ForceField part.Color=K.BodyColor t.LastColor=K.BodyColor
            end
        end
    end

    local function inputStep(dt)
        Track.Phase=0
        if S.Dead then return end
        if w._destroyed then S.Unload() return end
        if (K.Track or K.Rage or K.Third or K.Spin) and not S.AimHook then updateAimHook() end
        if not S.BulletHook then updateRageHook() end
        if (K.Infinite or K.NoRecoil or K.NoSpread) and not S.WeaponHooks then updateWeaponMods() end
        local cam = workspace.CurrentCamera
        if not cam then releaseFire() return end
        if K.Aim or K.Rage or K.Track or K.Trigger then
            if clock()-(S.GatherAt or 0) > 0.025 then gather(cam) end
        end
        local now, tool = clock(),M.Tool.GetSelectedTool()
        if S.OwnFire and tool~=S.FireTool then releaseFire() end
        local own = M.Life.Get(LP.UserId)
        if paused() or not own or own.phase ~= "Alive" or not tool or not tool.isGun then
            releaseFire()
            S.TriggerUid = nil
            return
        end
        if autoReload(tool,now) then return end
        local want = false
        if K.Rage and K.RageFire then
            local a=pick(cam,K.TrackFov,K.RageWall,K.TrackPriority,K.TrackDistance,false,"head",true)
            S.AutoTarget=a and a.Uid or nil
            want=a~=nil
        else S.AutoTarget=nil end
        if K.Trigger then
            local a = triggerTarget(cam)
            if a then
                if S.TriggerUid ~= a.Uid then S.TriggerUid,S.TriggerAt = a.Uid,now end
                want = want or now-S.TriggerAt >= K.TriggerDelay
            else S.TriggerUid = nil end
        else S.TriggerUid = nil end
        if want then pulse(tool,now) elseif S.OwnFire then releaseFire() end
    end

    function Look.aimStep(dt)
        Track.Phase=1
        S.AimWorld=nil
        if S.Dead or not K.Aim or paused() then S.AimFilter=nil return end
        local cam=workspace.CurrentCamera
        local own=M.Life.Get(LP.UserId)
        local tool=M.Tool.GetSelectedTool()
        if not cam or not own or own.phase~="Alive" or not WMods.localTool(tool) then S.AimFilter=nil return end
        if K.Hold then
            local held=US:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
            if US.GamepadEnabled then held=held or US:IsGamepadButtonDown(Enum.UserInputType.Gamepad1,Enum.KeyCode.ButtonL2) end
            if US.TouchEnabled and US:GetLastInputType()==Enum.UserInputType.Touch then held=M.Gun.IsAiming() end
            if not held then S.AimFilter=nil return end
        end
        if clock()-(S.GatherAt or 0)>0.025 then gather(cam) end
        local a,point=pick(cam,K.Fov,K.Visible,"准心",K.AimDistance,K.AimMouse,K.Part,true)
        if not a or not point then S.AimFilter=nil return end
        if K.AimLead then point=solve(a,point,tool,cam.CFrame.Position,clock()) or point end
        aimAt(cam,point,dt,false,a)
    end
    local ESP={At=nil,Camera=nil,Order={},Rays={},Cursor=1,Shapes={},Index={},Edges={},
        NameFont=Font.new("rbxassetid://12187371840",Enum.FontWeight.SemiBold,Enum.FontStyle.Normal),
        Dark=C3(14,17,22),Black=C3(0,0,0),White=C3(255,255,255)}
    S.EspStats={Passes=0,Actors=0,Rays=0,Created=0,BoneSamples=0,Projections=0,Deferred=0}
    for i=1,#roles do ESP.Index[roles[i]]=i end
    for i=1,#edges do ESP.Edges[i]={ESP.Index[edges[i][1]],ESP.Index[edges[i][2]]} end
    function ESP.node(o)
        return {O=o,V=o.Visible}
    end
    function ESP.show(n,v)
        if n.V~=v then n.O.Visible=v n.V=v end
    end
    function ESP.rect(n,x,y,w,h,color,angle)
        local o=n.O
        if n.X~=x or n.Y~=y then o.Position=U2(x,y) n.X,n.Y=x,y end
        if n.W~=w or n.H~=h then o.Size=U2(w,h) n.W,n.H=w,h end
        if color and n.C~=color then o.BackgroundColor3=color n.C=color end
        if angle and n.R~=angle then o.Rotation=angle n.R=angle end
        ESP.show(n,true)
    end
    function ESP.text(n,value,cx,y,width,color,size)
        local o=n.O
        if n.T~=value then o.Text=value n.T=value end
        if n.C~=color then o.TextColor3=color n.C=color end
        if n.F~=size then o.TextSize=size n.F=size end
        ESP.rect(n,floor(cx-width*.5),floor(y),width,size+4)
    end
    function ESP.line(n,ax,ay,bx,by,color,vw,vh,ox,oy)
        local dx,dy=bx-ax,by-ay
        local lo,hi=0,1
        if abs(dx)<.0001 then
            if ax<0 or ax>vw then ESP.show(n,false) return end
        else
            local a,b=-ax/dx,(vw-ax)/dx
            if a>b then a,b=b,a end
            lo,hi=max(lo,a),min(hi,b)
        end
        if abs(dy)<.0001 then
            if ay<0 or ay>vh then ESP.show(n,false) return end
        else
            local a,b=-ay/dy,(vh-ay)/dy
            if a>b then a,b=b,a end
            lo,hi=max(lo,a),min(hi,b)
        end
        if lo>hi then ESP.show(n,false) return end
        local x,y=ax+dx*lo,ay+dy*lo
        dx,dy=dx*(hi-lo),dy*(hi-lo)
        local length=math.sqrt(dx*dx+dy*dy)
        if length<.5 then ESP.show(n,false) return end
        ESP.rect(n,floor(x+dx*.5)+.5-(ox or 0),floor(y+dy*.5)+.5-(oy or 0),floor(length*2+.5)*.5,1,color,
            floor(math.deg(atan2(dy,dx))*10+.5)*.1)
    end
    function ESP.new(uid)
        local root=make("Frame",{Name=tostring(uid),Parent=gui,BackgroundTransparency=1,
            Size=UDim2.fromScale(1,1),Visible=false})
        local e={Root=root,Box={},BoxN={},Bones={},BoneN={},PX={},PY={},Refs={},HpValue=1}
        for i=1,8 do
            local o=frame(root) o.ZIndex=3
            make("UIStroke",{Parent=o,Color=ESP.Black,Thickness=1,Transparency=.5})
            e.Box[i],e.BoxN[i]=o,ESP.node(o)
        end
        for _,key in ipairs({"Name","Team","Weapon","Distance","HpText","Arrow"}) do
            local o=label(root) o.ZIndex=6
            e[key],e[key.."N"]=o,ESP.node(o)
        end
        e.Name.FontFace=ESP.NameFont
        e.Name.TextStrokeTransparency=.45
        e.Name.BackgroundColor3=ESP.Dark e.Name.BackgroundTransparency=.42
        e.Team.TextStrokeTransparency=.35 e.Weapon.TextStrokeTransparency=.35
        e.Arrow.TextTruncate=Enum.TextTruncate.None
        e.HpBack,e.ArmorBack=frame(root,ESP.Black),frame(root,ESP.Black)
        e.HpBack.BackgroundTransparency=.25 e.ArmorBack.BackgroundTransparency=.25
        e.HpBackN,e.ArmorBackN=ESP.node(e.HpBack),ESP.node(e.ArmorBack)
        e.HpClip=make("Frame",{Parent=e.HpBack,BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Visible=true})
        e.HpFill=make("Frame",{Parent=e.HpClip,BackgroundColor3=ESP.White,BorderSizePixel=0,Visible=true})
        e.HpGradient=make("UIGradient",{Parent=e.HpFill,Rotation=90})
        e.HpClipN,e.HpFillN=ESP.node(e.HpClip),ESP.node(e.HpFill)
        e.ArmorFill=frame(e.ArmorBack,K.ArmorColor) e.ArmorFillN=ESP.node(e.ArmorFill)
        e.Image=make("ImageLabel",{Parent=root,BackgroundTransparency=1,BorderSizePixel=0,Image="",
            ScaleType=Enum.ScaleType.Fit,Visible=false,ZIndex=5})
        e.ImageN=ESP.node(e.Image)
        e.Vis={At=-100,Visible=false} S.Vis[uid]=e.Vis
        S.Pool[uid]=e S.EspStats.Created=S.EspStats.Created+1
        return e
    end
    function ESP.hideChildren(e)
        for i=1,8 do ESP.show(e.BoxN[i],false) end
        for i=1,#e.BoneN do ESP.show(e.BoneN[i],false) end
        for _,key in ipairs({"NameN","TeamN","WeaponN","DistanceN","HpTextN","HpBackN","ArmorBackN","ImageN"}) do
            ESP.show(e[key],false)
        end
    end
    function ESP.hideAll()
        for _,e in pairs(S.Pool) do if e.Root.Visible then e.Root.Visible=false end end
        ESP.At=nil S.EspWasOn=false
    end
    restoreEsp=function()
        ESP.hideAll()
        for i=#ESP.Order,1,-1 do ESP.Order[i]=nil end
        for i=#ESP.Rays,1,-1 do ESP.Rays[i]=nil end
        ESP.Camera=nil S.Vis={}
        AC.PickCache=nil AC.Candidates={}
        Track.Revisions={}
    end
    function ESP.bounds(rec,cam)
        local cd=rec.characterData
        local stance=M.Ballistics.StanceOf(cd and cd.crouched,cd and cd.downed)
        local shape=ESP.Shapes[stance]
        if not shape then
            local size,offset=M.Ballistics.HitBoxOf(stance)
            shape={Half=size.Y*.5,Ratio=size.X/max(size.Y,.1),Offset=offset} ESP.Shapes[stance]=shape
        end
        local p=rec.position
        local top=cam:WorldToViewportPoint(V3(p.X,p.Y+shape.Offset+shape.Half,p.Z))
        local foot=cam:WorldToViewportPoint(V3(p.X,p.Y+shape.Offset-shape.Half,p.Z))
        S.EspStats.Projections=S.EspStats.Projections+2
        if top.Z<=.01 or foot.Z<=.01 then return end
        local dx,dy=foot.X-top.X,foot.Y-top.Y
        local span=math.sqrt(dx*dx+dy*dy)
        if not (span>=3 and span<cam.ViewportSize.Y*2) then return end
        local halfRatio=shape.Ratio*.5
        local wx,wy=abs(dy)*halfRatio,abs(dx)*halfRatio
        local left,right=min(top.X,foot.X)-wx,max(top.X,foot.X)+wx
        local upper,lower=min(top.Y,foot.Y)-wy,max(top.Y,foot.Y)+wy
        local pad=max(2,span*.045)
        left,right,upper,lower=left-pad,right+pad,upper-pad,lower+pad
        local vs=cam.ViewportSize
        if right<0 or lower<0 or left>vs.X or upper>vs.Y then return end
        return floor(left),floor(upper),max(3,floor(right-left)),max(5,floor(lower-upper)),shape
    end
    function ESP.skeleton(e,a,cam,color)
        local cm=a.Rec.characterModel
        local hero=cm and cm.origBodyPlayer and cm.origBodyPlayer.hero
        local rig,def=hero and hero.rig,hero and hero.definition
        local bones=rig and rig.bones
        if not K.Bone or not bones or not def or not def.bone then
            for i=1,#e.BoneN do ESP.show(e.BoneN[i],false) end
            e.Head=nil return
        end
        if #e.BoneN==0 then
            if ESP.BuildLeft<=0 then return end
            ESP.BuildLeft=ESP.BuildLeft-1
            for i=1,#ESP.Edges do
                local o=frame(e.Root) o.AnchorPoint=V2(.5,.5) o.ZIndex=2
                e.Bones[i],e.BoneN[i]=o,ESP.node(o)
            end
        end
        e.Head=nil
        local reads,projections=Track.Stats.BoneSamples,Track.Stats.Projections
        for i=1,#roles do
            local x,y,z,ref,point=Track.screenReady(a,roles[i],cam)
            e.Refs[i]=ref or false e.PX[i],e.PY[i]=x or false,y or false
            if roles[i]==R.head then e.Head=point end
        end
        S.EspStats.BoneSamples=S.EspStats.BoneSamples+Track.Stats.BoneSamples-reads
        S.EspStats.Projections=S.EspStats.Projections+Track.Stats.Projections-projections
        local vs=cam.ViewportSize
        for i=1,#ESP.Edges do
            local edge=ESP.Edges[i]
            local a1,b1=edge[1],edge[2]
            if e.PX[a1] and e.PX[b1] then
                ESP.line(e.BoneN[i],e.PX[a1],e.PY[a1],e.PX[b1],e.PY[b1],color,vs.X,vs.Y,e.BoundsX,e.BoundsY)
            else ESP.show(e.BoneN[i],false) end
        end
    end
    function ESP.box(e,x,y,w,h,color)
        local n=e.BoxN
        if not K.Box then for i=1,8 do ESP.show(n[i],false) end return end
        if K.BoxStyle=="Full" then
            ESP.rect(n[1],x,y,w,1,color) ESP.rect(n[2],x,y+h,w,1,color)
            ESP.rect(n[3],x,y,1,h,color) ESP.rect(n[4],x+w,y,1,h+1,color)
            for i=5,8 do ESP.show(n[i],false) end
        else
            local l=max(2,floor(min(w,h)*.24))
            ESP.rect(n[1],x,y,l,1,color) ESP.rect(n[2],x+w-l,y,l,1,color)
            ESP.rect(n[3],x,y+h,l,1,color) ESP.rect(n[4],x+w-l,y+h,l+1,1,color)
            ESP.rect(n[5],x,y,1,l,color) ESP.rect(n[6],x+w,y,1,l,color)
            ESP.rect(n[7],x,y+h-l,1,l,color) ESP.rect(n[8],x+w,y+h-l,1,l+1,color)
        end
    end
    function ESP.details(e,a,x,y,w,h,color,elapsed,now)
        local meters=floor(a.Distance/studsPerMeter+.5)
        local fs=floor(clamp(K.TextSize*(1.05-.16*min(meters/150,1)),9,K.TextSize+1)+.5)
        local rh,cx=fs+5,x+w*.5
        if K.Name then
            local width=clamp(#a.Name*fs*.58+14,48,190)
            ESP.text(e.NameN,a.Name,cx,y-rh-(K.TeamText and rh or 0)-2,width,K.TextColor,fs)
        else ESP.show(e.NameN,false) end
        if K.TeamText then
            local value=a.Ally and "ALLY" or a.Bot and "BOT" or "ENEMY"
            if a.Down then value=value.." / DOWN" end
            ESP.text(e.TeamN,value,cx,y-rh-1,140,color,max(9,fs-1))
        else ESP.show(e.TeamN,false) end
        local life=a.Life
        local hasHp=life and type(life.hitPoints)=="number" and (life.maxHitPoints or 0)>0
        if hasHp then
            local f=clamp(life.hitPoints/life.maxHitPoints,0,1)
            if not e.HpKnown then e.HpValue=f e.HpKnown=true end
            if abs(f-e.HpValue)<.004 then e.HpValue=f
            else e.HpValue=e.HpValue+(f-e.HpValue)*(1-math.exp(-clamp(elapsed,0,.1)*18)) end
            local fill=clamp(e.HpValue,0,1)
            local inside=max(1,h-2)
            if K.Hp then
                ESP.rect(e.HpBackN,x-6,y,4,h)
                local filled=floor(inside*fill+.5)
                ESP.rect(e.HpClipN,1,1+inside-filled,2,filled)
                ESP.rect(e.HpFillN,0,-inside+filled,2,inside)
                ESP.show(e.HpClipN,filled>0)
                if e.Hi~=K.HighColor or e.Mid~=K.MidColor or e.Low~=K.LowColor then
                    e.HpGradient.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,K.HighColor),ColorSequenceKeypoint.new(.5,K.MidColor),ColorSequenceKeypoint.new(1,K.LowColor)})
                    e.Hi,e.Mid,e.Low=K.HighColor,K.MidColor,K.LowColor
                end
            else ESP.show(e.HpBackN,false) end
            if K.HpText then
                local number=floor(life.hitPoints+.5)
                if e.HpNumber~=number or e.HpEstimated~=life.Estimated then
                    e.HpNumber,e.HpEstimated=number,life.Estimated
                    e.HpString=(life.Estimated and "~" or "")..tostring(number)
                end
                ESP.text(e.HpTextN,e.HpString,x-24,y+max(0,h-rh)*(1-f),31,K.TextColor,fs)
            else ESP.show(e.HpTextN,false) end
            if K.Armor and type(life.armor)=="number" and (life.maxArmor or 0)>0 then
                local af=clamp(life.armor/life.maxArmor,0,1)
                ESP.rect(e.ArmorBackN,x+w+4,y,3,h)
                local ah=floor(inside*af+.5)
                ESP.rect(e.ArmorFillN,1,1+inside-ah,1,ah,K.ArmorColor)
                ESP.show(e.ArmorFillN,ah>0)
            else ESP.show(e.ArmorBackN,false) end
        else
            ESP.show(e.HpBackN,false) ESP.show(e.HpTextN,false) ESP.show(e.ArmorBackN,false)
        end
        local row=y+h+4
        local info=(K.Weapon or K.Icon) and a.Weapon
        if K.Icon and info then
            local source=info.Picture or info.Icon
            if e.ImageSource~=source then
                e.ImageSource=source e.HasImage=paintImage(e.Image,source) e.ImageAt=now
            end
            if e.HasImage and (e.Image.IsLoaded or now-(e.ImageAt or 0)<3) then
                local iw=clamp(w*.85,26,52)
                local ih=max(9,floor(iw*.36))
                ESP.rect(e.ImageN,floor(cx-iw*.5),row,iw,ih) row=row+ih+2
            else ESP.show(e.ImageN,false) end
        else ESP.show(e.ImageN,false) end
        if K.Weapon and info then
            if e.WeaponInfo~=info or e.WeaponMeters~=meters or e.WeaponDistance~=K.Distance then
                e.WeaponInfo,e.WeaponMeters,e.WeaponDistance=info,meters,K.Distance
                e.WeaponString=info.Name..(K.Distance and "  ["..distanceText(a.Distance).."]" or "")
            end
            ESP.text(e.WeaponN,e.WeaponString,cx,row,clamp(w+90,110,210),K.TextColor,fs)
            ESP.show(e.DistanceN,false)
        else
            ESP.show(e.WeaponN,false)
            if K.Distance then ESP.text(e.DistanceN,distanceText(a.Distance),cx,row,90,K.TextColor,fs)
            else ESP.show(e.DistanceN,false) end
        end
    end
    function ESP.arrow(e,a,q,cam)
        if e.BoundsX~=nil then
            e.Root.Position=U2(0,0) e.Root.Size=UDim2.fromScale(1,1)
            e.BoundsX,e.BoundsY,e.BoundsW,e.BoundsH=nil,nil,nil,nil
        end
        if not e.ArrowOnly then ESP.hideChildren(e) end
        local vs=cam.ViewportSize
        local dx,dy=q.X-vs.X*.5,q.Y-vs.Y*.5
        if q.Z<0 then dx,dy=-dx,-dy end
        local length=math.sqrt(dx*dx+dy*dy)
        if length<.1 then dx,dy,length=0,1,1 end
        dx,dy=dx/length,dy/length
        local tx=abs(dx)>.0001 and max(vs.X*.5-30,1)/abs(dx) or math.huge
        local ty=abs(dy)>.0001 and max(vs.Y*.5-40,1)/abs(dy) or math.huge
        local distance=min(tx,ty)
        ESP.text(e.ArrowN,"^",vs.X*.5+dx*distance,vs.Y*.5+dy*distance-9,20,a.Ally and K.AllyColor or K.HiddenColor,18)
        local angle=floor(math.deg(atan2(dy,dx))+90+.5)
        if e.ArrowAngle~=angle then e.Arrow.Rotation=angle e.ArrowAngle=angle end
        e.Root.Visible=true e.ArrowOnly=true
    end
    function ESP.visibility(cam,now,count)
        if count==0 then ESP.Cursor=1 return end
        local cursor=ESP.Cursor
        local budget=6
        local eye=cam.CFrame.Position
        for _=1,count do
            if cursor>count then cursor=1 end
            local e=ESP.Rays[cursor] cursor=cursor+1
            local state,a=e.Vis,e.Actor
            local cm=a.Rec.characterModel
            local model=cm and cm.model
            if state.Model~=model or now-state.At>=.12 or not state.Eye or (state.Eye-eye).Magnitude>3 then
                local rec=a.Rec
                local p=e.Head or rec.position+V3(0,e.Shape.Offset+e.Shape.Half*.85,0)
                state.Visible=visible(a,p,eye)==true budget=budget-1
                if not state.Visible and budget>0 then
                    state.Visible=visible(a,rec.position+V3(0,e.Shape.Offset,0),eye)==true budget=budget-1
                end
                state.At,state.Model,state.Eye=now,model,eye
            end
            if budget<=0 then break end
        end
        S.EspStats.Rays=S.EspStats.Rays+6-budget
        ESP.Cursor=cursor
    end
    local function drawEsp(cam,dt)
        if not K.Esp then
            if S.EspWasOn then ESP.hideAll() end
            return
        end
        local now=clock()
        local hz=clamp(type(K.EspHz)=="number" and K.EspHz or 30,15,60)
        local vs=cam.ViewportSize
        local changed=ESP.Camera~=cam or ESP.Width~=vs.X or ESP.Height~=vs.Y
        if not changed and ESP.At and now-ESP.At<1/hz-1e-6 then return end
        local elapsed=ESP.At and now-ESP.At or dt
        ESP.At,ESP.Camera,ESP.Width,ESP.Height=now,cam,vs.X,vs.Y
        S.EspWasOn=true S.EspStats.Passes=S.EspStats.Passes+1
        if now-(S.GatherAt or -1)>=.10-1e-6 then gather(cam) end
        ESP.BuildLeft=2
        local chars=characters()
        local eye=cam.CFrame.Position
        local maxDist=K.MaxDistance*studsPerMeter
        local order=ESP.Order
        local count,rayCount=0,0
        for _,a in ipairs(S.Snapshots) do
            local rec,life,visual=Track.state(a,cam,chars[a.Uid])
            local e=S.Pool[a.Uid]
            if rec and visual and a.Distance<=maxDist and (not K.TeamCheck or not a.Ally) and (K.Bots or not a.Bot) then
                count=count+1 order[count]=a
            elseif e then
                local cm=rec and rec.characterModel
                if not rec or not visual and (life or cm and (cm.corpseOwned or cm.destroyed or cm.ragdollLatched)) then
                    dropEsp(a.Uid)
                elseif e.Root.Visible then e.Root.Visible=false end
            end
        end
        -- Reuse the roster array; throttle only creation, not the number of visible actors.
        if #order>count then for i=#order,count+1,-1 do order[i]=nil end end
        for i=1,count do
            local a=order[i]
            local e=S.Pool[a.Uid]
            local coarse=Track.project(a,Track.RootKey,a.Rec.position,cam)
            S.EspStats.Projections=S.EspStats.Projections+1
            local x,y,w,h,shape
            local pad=clamp(vs.Y*7/max(coarse.Z,1),25,400)
            if coarse.Z>.01 and coarse.X>-pad and coarse.X<vs.X+pad and coarse.Y>-pad and coarse.Y<vs.Y+pad then
                x,y,w,h,shape=ESP.bounds(a.Rec,cam)
            end
            if x then
                if not e and ESP.BuildLeft>0 then
                    ESP.BuildLeft=ESP.BuildLeft-1 e=ESP.new(a.Uid)
                end
                if e then
                    if e.Vis.Model and e.Vis.Model~=(a.Rec.characterModel and a.Rec.characterModel.model) then
                        e.Vis.Visible=false e.Vis.At=-100 e.HpKnown=false
                    end
                    e.Actor,e.Shape=a,shape
                    local color=a.Ally and K.AllyColor or e.Vis.Visible and K.VisibleColor or K.HiddenColor
                    ESP.show(e.ArrowN,false) e.ArrowOnly=false
                    if e.BoundsX~=x or e.BoundsY~=y then e.Root.Position=U2(x,y) e.BoundsX,e.BoundsY=x,y end
                    if e.BoundsW~=w or e.BoundsH~=h then e.Root.Size=U2(w,h) e.BoundsW,e.BoundsH=w,h end
                    ESP.box(e,0,0,w,h,color)
                    ESP.skeleton(e,a,cam,color)
                    ESP.details(e,a,0,0,w,h,color,elapsed,now)
                    if not e.Root.Visible then e.Root.Visible=true end
                    if not a.Ally then rayCount=rayCount+1 ESP.Rays[rayCount]=e end
                    S.EspStats.Actors=S.EspStats.Actors+1
                else S.EspStats.Deferred=S.EspStats.Deferred+1 end
            elseif K.Arrows and (coarse.Z<0 or coarse.X<0 or coarse.Y<0 or coarse.X>vs.X or coarse.Y>vs.Y) then
                if not e and ESP.BuildLeft>0 then ESP.BuildLeft=ESP.BuildLeft-1 e=ESP.new(a.Uid) end
                if e then ESP.arrow(e,a,coarse,cam) end
            elseif e and e.Root.Visible then e.Root.Visible=false end
        end
        for i=#ESP.Rays,rayCount+1,-1 do ESP.Rays[i]=nil end
        ESP.visibility(cam,now,rayCount)
        for uid,e in pairs(S.Pool) do
            if not chars[uid] then dropEsp(uid) end
        end
    end

    S.DropHost=make("Folder",{Name="ByCcat.Drops."..S.Id,Parent=workspace})
    local function removeDrop(id)
        local e=S.Drops[id]
        if not e then return end
        if e.Root then e.Root:Destroy() end
        if e.Highlight then e.Highlight:Destroy() end
        S.Drops[id]=nil
    end
    local function syncDrops()
        if not S.DropDirty then return end
        S.DropDirty=false
        local list=M.DroppedWeapons.List()
        local seen={}
        for id,data in pairs(type(list)=="table" and list or {}) do
            if type(data)=="table" and M.Config.Item and M.Config.Item.Gun and M.Config.Item.Gun[data.itemId] then
                seen[id]=true
                local e=S.Drops[id]
                if not e then e={Id=id} S.Drops[id]=e end
                e.Data=data
            end
        end
        for id in pairs(S.Drops) do if not seen[id] then removeDrop(id) end end
        S.DropSortAt=0
    end
    connect(M.DroppedWeapons.Changed,function() if not S.Dead then S.DropDirty=true end end)
    local function dropAllowed(data)
        if not K.DropEnemy then return true end
        local owner=tonumber(data.owner)
        if not owner then return K.DropUnknown end
        if owner==LP.UserId then return false end
        local pd=M.CM.playerDataByUserId or {}
        local a,b=pd[LP.UserId],pd[owner]
        if not b then return K.DropUnknown end
        return not sameTeam(a and a.team,b.team)
    end
    local function hideDrops()
        for _,e in pairs(S.Drops) do
            if e.Root then e.Root.Visible=false end
            if e.Highlight then e.Highlight.Enabled=false end
        end
    end
    local dropSelected=setmetatable({},{__mode="k"})
    local function drawDrops(cam)
        if not K.DropEsp or not cam then hideDrops() return end
        local now=clock()
        local camPos=cam.CFrame.Position
        if now-(S.DropDrawAt or 0)<1/30 then return end
        S.DropDrawAt=now
        syncDrops()
        if now-(S.DropSortAt or 0)>0.1 then
            S.DropSortAt=now
            local out=S.DropOrder or {}
            clear(out)
            S.DropOrder=out
            for _,e in pairs(S.Drops) do
                local d=e.Data
                local model=d.model
                local pos=d.position
                if typeof(model)=="Instance" and model.Parent then
                    local ok,pivot=pcall(model.GetPivot,model)
                    if ok then pos=pivot.Position end
                end
                e.Position=pos
                e.Distance=typeof(pos)=="Vector3" and (pos-camPos).Magnitude or math.huge
                if dropAllowed(d) and e.Distance<=K.DropDistance*studsPerMeter then out[#out+1]=e end
            end
            table.sort(out,function(a,b) return a.Distance<b.Distance end)
        end
        for _,e in pairs(S.Drops) do dropSelected[e]=nil end
        local out=S.DropOrder or {}
        for i=1,min(#out,K.DropLimit) do
            dropSelected[out[i]]=true
        end
        for _,e in pairs(S.Drops) do
            if not dropSelected[e] then
                if e.Root then e.Root.Visible=false end
                if e.Highlight then e.Highlight:Destroy() e.Highlight=nil end
                if e.LastDraw and now-e.LastDraw>1 then
                    if e.Root then e.Root:Destroy() e.Root=nil end
                    if e.Highlight then e.Highlight:Destroy() e.Highlight=nil end
                    e.LastDraw=nil
                end
            end
        end
        for i=1,min(#out,K.DropLimit) do
            local e=out[i]
            if S.Drops[e.Id]==e and dropAllowed(e.Data) then
                e.LastDraw=now
                if e.Root then e.Root.Visible=false end
                if e.Highlight then e.Highlight.Enabled=false end
                local data=e.Data
                local model=data.model
                local pos=e.Position
                if typeof(model)=="Instance" and model.Parent then
                    local ok,pivot=pcall(model.GetPivot,model)
                    if ok then pos=pivot.Position end
                end
                if typeof(pos)=="Vector3" then
                    local dist=(pos-camPos).Magnitude
                    if dist<=K.DropDistance*studsPerMeter then
                        if K.DropOutline and typeof(model)=="Instance" and model.Parent then
                            if not e.Highlight then
                                e.Highlight=make("Highlight",{Name="GunDrop",FillTransparency=1,OutlineTransparency=0,
                                    DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Parent=S.DropHost})
                            end
                            e.Highlight.Adornee=model
                            e.Highlight.OutlineColor=K.DropColor
                            e.Highlight.Enabled=true
                        end
                        local q=project(cam,pos+V3(0,0.5,0))
                        local vs=cam.ViewportSize
                        if q and q.X>=-80 and q.Y>=-50 and q.X<=vs.X+80 and q.Y<=vs.Y+50 then
                            if not e.Root then
                                e.Root=make("Frame",{Name="Drop."..tostring(e.Id),Parent=gui,BackgroundTransparency=1,Size=U2(150,64),Visible=false})
                                e.Image=make("ImageLabel",{Parent=e.Root,BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,
                                    Position=U2(38,0),Size=U2(74,30),ZIndex=5})
                                e.Name,e.Range=label(e.Root),label(e.Root)
                                e.Name.ZIndex,e.Range.ZIndex=5,5
                            end
                            local info=weaponMap[data.itemId]
                            local row=M.Config.Item.Gun[data.itemId]
                            local hasImage=K.DropImage and paintImage(e.Image,row.thumbnail or info and info.Picture)
                            e.Image.Visible=hasImage
                            e.Root.Position=U2(floor(q.X-75),floor(q.Y))
                            e.Root.Visible=true
                            local y=hasImage and 31 or 0
                            text(e.Name,info and info.Name or row.name or tostring(data.itemId),75,y,150,K.DropColor,K.TextSize)
                            text(e.Range,distanceText(dist),75,y+K.TextSize+3,150,K.TextColor,K.TextSize)
                        end
                    end
                end
            end
        end
    end

    local function sortNear(a,b) return a.Distance<b.Distance end
    S.AmmoDrops,S.AmmoDropRows={},{}
    S.AmmoConfirmSeen={}
    local function removeAmmoDrop(id)
        local row=S.AmmoDropRows[id]
        if row then row.Root:Destroy() S.AmmoDropRows[id]=nil end
        S.AmmoDrops[id]=nil
    end
    clearAmmoDrops=function()
        for _,row in pairs(S.AmmoDropRows) do pcall(row.Root.Destroy,row.Root) end
        S.AmmoDrops,S.AmmoDropRows={},{}
    end
    local function cacheAmmoDrops(packet)
        if S.Dead or type(packet)~="table" or type(packet.entries)~="table" then return end
        if packet.op=="reset" then clearAmmoDrops() end
        for _,entry in pairs(packet.entries) do
            if type(entry)=="table" and type(entry.id)=="number" then
                if packet.op=="remove" then
                    removeAmmoDrop(entry.id)
                    if entry.taker==LP.UserId and not S.AmmoConfirmSeen[entry.id] then
                        S.AmmoConfirmSeen[entry.id]=clock()
                        S.AmmoTaken=(S.AmmoTaken or 0)+1
                        S.LastAmmoPickup={Id=entry.id,Amount=entry.amount,At=clock()}
                    end
                elseif packet.op=="add" or packet.op=="reset" then
                    local x,y,z=entry.x,entry.y,entry.z
                    if type(x)=="number" and type(y)=="number" and type(z)=="number"
                        and x==x and y==y and z==z and abs(x)<1e7 and abs(y)<1e7 and abs(z)<1e7 then
                        S.AmmoDrops[entry.id]={Position=V3(x,y,z),Expires=entry.expiresAt,At=clock()}
                    end
                end
            end
        end
        for id,at in pairs(S.AmmoConfirmSeen) do if clock()-at>120 then S.AmmoConfirmSeen[id]=nil end end
    end
    S.Conns[#S.Conns+1]=M.Network.listen("AmmoDrops",cacheAmmoDrops)
    local function hideAmmoDrops()
        for _,row in pairs(S.AmmoDropRows) do row.Root.Visible=false end
    end
    local function drawAmmoDrops(cam)
        local now=clock()
        if now-(S.AmmoDropAt or -1)<0.05 then return end
        S.AmmoDropAt=now
        hideAmmoDrops()
        local out={}
        local serverNow=workspace:GetServerTimeNow()
        for id,data in pairs(S.AmmoDrops) do
            if now-data.At>30 or type(data.Expires)=="number" and data.Expires<=serverNow then removeAmmoDrop(id)
            elseif K.AmmoEsp then
                local distance=(data.Position-cam.CFrame.Position).Magnitude
                if distance<=K.AmmoDistance*studsPerMeter then out[#out+1]={Id=id,Data=data,Distance=distance} end
            end
        end
        if not K.AmmoEsp then return end
        table.sort(out,sortNear)
        for i=1,min(#out,24) do
            local e=out[i]
            local q=project(cam,e.Data.Position+V3(0,0.8,0))
            if q and q.X>=-85 and q.Y>=-24 and q.X<=cam.ViewportSize.X+85 and q.Y<=cam.ViewportSize.Y+24 then
                local row=S.AmmoDropRows[e.Id]
                if not row then
                    local root=make("Frame",{Name="Ammo."..tostring(e.Id),Parent=gui,BackgroundTransparency=1,Size=U2(170,24),Visible=false})
                    row={Root=root,Label=label(root)}
                    row.Label.Size=UDim2.new(1,0,0,20) row.Label.Visible=true
                    S.AmmoDropRows[e.Id]=row
                end
                row.Root.Position=U2(floor(q.X-85),floor(q.Y))
                row.Label.Text="弹药补给  "..distanceText(e.Distance)
                row.Label.TextColor3=K.DropColor row.Root.Visible=true
            end
        end
    end

    local aimDot=make("Frame",{Name="AimPoint",Parent=gui,Size=U2(5,5),AnchorPoint=V2(0.5,0.5),
        BackgroundColor3=C3(255,220,95),BorderSizePixel=0,Visible=false})
    make("UIStroke",{Parent=aimDot,Color=C3(0,0,0),Thickness=1})
    local circle = make("Frame", {
        Parent = gui, BackgroundTransparency = 1, BorderSizePixel = 0,
        AnchorPoint = V2(0.5,0.5), Visible = false,
    })
    make("UICorner", { Parent = circle, CornerRadius = UDim.new(1,0) })
    local circleStroke = make("UIStroke", { Parent = circle, Thickness = 1, Color = K.CircleColor, Transparency = 0.15 })
    local cross = {}
    for i = 1, 4 do cross[i] = frame(gui) end
    local function setEnv(object, key, value)
        local state
        for _, entry in ipairs(S.Env) do if entry.Object == object and entry.Key == key then state = entry break end end
        local current = object[key]
        if not state then
            state = { Object = object, Key = key, Base = current }
            S.Env[#S.Env + 1] = state
        elseif current ~= state.Last then state.Base = current end
        object[key], state.Last = value, value
    end
    local sounds={Skeet="rbxassetid://5633695679",Neverlose="rbxassetid://8726881116",Gamesense="rbxassetid://4817809188"}
    local logHost=make("Frame",{Name="HitLog",Parent=gui,Position=U2(20,70),Size=UDim2.new(1,-40,0,180),BackgroundTransparency=1})
    local fxHost=make("Folder",{Name="ByCcatFX",Parent=workspace.Terrain})
    S.FxHost=fxHost
    local FX={Pool={},Pending={},Fade={},Limit=16,LastFlush=-1}
    S.FxStats={Queued=0,Rendered=0,Created=0,Reused=0,Dropped=0}
    function FX.fade(step)
        local v=FX.Fade[step]
        if not v then v=NumberSequence.new(.12+.88*step/24) FX.Fade[step]=v end
        return v
    end
    local function eraseFx(t)
        if t.Removed then return end
        t.Removed=true
        for _,o in ipairs(t.Beams) do o.Enabled=false end
        if t.Bullet and t.Bullet.ByCcatTrail==t then t.Bullet.ByCcatTrail=nil end
        t.Bullet=nil
        FX.Pool[#FX.Pool+1]=t
    end
    restoreFx=function()
        for _,t in ipairs(S.Trails) do eraseFx(t) end
        for _,t in ipairs(S.Sounds) do pcall(t.Object.Destroy,t.Object) end
        FX.Pending={} FX.Pool={}
        S.Trails,S.Sounds,S.Logs,S.Shots,S.ShotQueue,S.ConfirmSeen={},{},{},{},{},{}
        if S.FxHost then S.FxHost:Destroy() S.FxHost=nil end
    end
    trail=function(b,endpoint,final)
        if not K.Tracers or not b or not b.trajectory then return end
        local target=typeof(endpoint)=="Vector3" and endpoint or b.penetration and b.penetration.endpoint
        if typeof(target)~="Vector3" or not b.trajectory.points[1] then return end
        local row=b.ByCcatTrailPending
        if row then row.Endpoint,row.Final=target,row.Final or final==true return end
        row={Bullet=b,Endpoint=target,Final=final==true}
        b.ByCcatTrailPending=row
        FX.Pending[#FX.Pending+1]=row
        S.FxStats.Queued=S.FxStats.Queued+1
        if #FX.Pending>32 then
            local old=table.remove(FX.Pending,1)
            old.Bullet.ByCcatTrailPending=nil
            S.FxStats.Dropped=S.FxStats.Dropped+1
        end
    end
    function FX.render(row,now)
        local b,target=row.Bullet,row.Endpoint
        b.ByCcatTrailPending=nil
        local tr=b.trajectory
        local old=b.ByCcatTrail
        if old and not old.Removed and (old.Endpoint-target).Magnitude<.05 then old.Final=old.Final or row.Final return end
        local t=old
        if not t or t.Removed then
            if #S.Trails>=FX.Limit then eraseFx(table.remove(S.Trails,1)) end
            t=table.remove(FX.Pool)
            if t then S.FxStats.Reused=S.FxStats.Reused+1
            else t={Items={},Beams={},Attachments={}} S.FxStats.Created=S.FxStats.Created+1 end
            S.Trails[#S.Trails+1]=t
        end
        local stop=b.penetration and b.penetration.stopped and b.penetration.stopFrame or tr.maxFrame
        local count=max(1,min(stop or 1,tr.maxFrame or 1))
        local points={tr.points[1]}
        local distance=(target-points[1]).Magnitude
        local step=max(1,math.ceil(count/6))
        for i=1,count,step do
            local p=tr.points[min(i+step,count+1)]
            if p and (p-points[1]).Magnitude<distance then points[#points+1]=p end
        end
        if (points[#points]-target).Magnitude>.025 then points[#points+1]=target end
        local beamCount=#points-1
        if beamCount<1 then eraseFx(t) return end
        for i,p in ipairs(points) do
            local at=t.Attachments[i]
            if not at then at=make("Attachment",{Parent=fxHost}) t.Attachments[i]=at t.Items[#t.Items+1]=at end
            at.Position=p
            if i>1 then
                local beam=t.Beams[i-1]
                if not beam then
                    beam=make("Beam",{Parent=fxHost,Texture="rbxassetid://446111271",Segments=1,FaceCamera=true,LightEmission=1})
                    t.Beams[i-1]=beam t.Items[#t.Items+1]=beam
                end
                beam.Attachment0,beam.Attachment1=t.Attachments[i-1],at
                beam.Width0,beam.Width1=K.TracerWidth,K.TracerWidth
                if t.Color~=K.TracerColor then beam.Color=ColorSequence.new(K.TracerColor) end
                beam.Transparency=FX.fade(0) beam.Enabled=true
            end
        end
        for i=beamCount+1,#t.Beams do t.Beams[i].Enabled=false end
        t.At,t.Life,t.Endpoint,t.Final,t.Bullet=now,1.35,target,row.Final,b
        t.Removed,t.BeamCount,t.FadeStep,t.Color=false,beamCount,0,K.TracerColor
        b.ByCcatTrail=t
        S.FxStats.Rendered=S.FxStats.Rendered+1
    end
    function FX.flush(now)
        if not K.Tracers then
            for _,row in ipairs(FX.Pending) do row.Bullet.ByCcatTrailPending=nil end
            FX.Pending={}
            return
        end
        if now-FX.LastFlush<1/60 then return end
        FX.LastFlush=now
        local budget=4
        while budget>0 and #FX.Pending>0 do
            local row=table.remove(FX.Pending,1)
            FX.render(row,now)
            budget=budget-1
        end
    end

    observe=function(b,cfg,command,origin,ctx)
        if not b or b.shotKey==nil then return end
        local key=tostring(b.shotKey)
        local shot=ctx and ctx.Shot or S.Shots[key]
        if not shot then
            local info=weaponMap[cfg.itemId]
            local id=cfg.orig and cfg.orig.id
            shot={Key=key,At=clock(),Origin=origin,Weapon=info and info.Name or M.Names[id] or tostring(id or "gun"),Pellets={}}
            S.Shots[key]=shot
            S.ShotQueue[#S.ShotQueue+1]=shot
        end
        if ctx then ctx.Shot=shot end
        shot.Pellets[b.pelletIndex]={Bullet=b,Uid=ctx and ctx.Uid,Session=ctx and ctx.Session,Life=ctx and ctx.Life}
        return shot
    end
    local function escape(value)
        local text=tostring(value)
        text=text:gsub("&","&amp;")
        text=text:gsub("<","&lt;")
        text=text:gsub(">","&gt;")
        text=text:gsub('"',"&quot;")
        return text
    end
    local function addLog(message,shot)
        if not K.HitLog then return end
        local key=tostring(message.shotKey)..":"..tostring(message.targetUserId)
        local entry
        for _,t in ipairs(S.Logs) do if t.Key==key then entry=t break end end
        if not entry then
            local bg=make("Frame",{Parent=logHost,Size=U2(0,18),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=C3(0,0,0),BorderSizePixel=0})
            make("UIGradient",{Parent=bg,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.15,0.45),NumberSequenceKeypoint.new(0.85,0.45),NumberSequenceKeypoint.new(1,1)})})
            make("UIPadding",{Parent=bg,PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)})
            local lbl=make("TextLabel",{Name="Content",Parent=bg,Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,
                BackgroundTransparency=1,FontFace=PIXEL,TextSize=10,RichText=true,TextColor3=C3(210,210,210),TextXAlignment=Enum.TextXAlignment.Left})
            entry={Key=key,Frame=bg,Label=lbl,Damage=0,Count=0,Y=-12}
            S.Logs[#S.Logs+1]=entry
            while #S.Logs>8 do table.remove(S.Logs,1).Frame:Destroy() end
        end
        local a=S.ById[message.targetUserId]
        local player=not a and PL:GetPlayerByUserId(message.targetUserId)
        local name=a and a.Name or player and player.DisplayName or tostring(message.targetUserId)
        local part=message.surface==2 and "head" or "body"
        local pellet=shot and shot.Pellets[message.pelletIndex]
        if pellet and pellet.Location then part=pellet.Location end
        entry.At,entry.Count=clock(),entry.Count+1
        if type(message.damage)=="number" then entry.Damage=entry.Damage+message.damage entry.Known=true end
        local dist=shot and typeof(message.position)=="Vector3" and distanceText((message.position-shot.Origin).Magnitude) or ""
        local damage=entry.Known and string.format("%.0f",entry.Damage) or "?"
        local status=message.willKill and " <font color=\"#f28b96\">kill</font>" or ""
        entry.Label.Text='hit <font color="#8befad">'..escape(name)..'</font> | '..escape(shot and shot.Weapon or "gun")
            ..' | '..escape(part)..' <font color="#8befad">-'..damage..'</font> '..dist..status
    end
    local function sound(shot)
        local id=sounds[K.HitSound]
        if not id or not shot or shot.Sounded then return end
        shot.Sounded=true
        local o=make("Sound",{Parent=game:GetService("SoundService"),SoundId=id,Volume=K.HitVolume})
        o:Play()
        S.Sounds[#S.Sounds+1]={Object=o,At=clock()}
        while #S.Sounds>6 do table.remove(S.Sounds,1).Object:Destroy() end
    end
    connect(M.Network.reliable("GunHitConfirm").OnClientEvent,function(message)
        if S.Dead or type(message)~="table" then return end
        local knownShot=S.Shots[tostring(message.shotKey)]
        local knownPellet=knownShot and knownShot.Pellets[message.pelletIndex]
        confirmBot(message,knownPellet)
        if type(message.surface)=="number" and message.surface>0
            and (message.willKill or type(message.hitPoints)=="number" and message.hitPoints<=0) then
            killed(message.targetUserId,knownPellet and knownPellet.Session,knownPellet and knownPellet.Life)
        end
        if knownPellet and knownPellet.Bullet and typeof(message.position)=="Vector3" and message.surface and message.surface>0 then
            trail(knownPellet.Bullet,message.position,true)
        end
        if type(message.surface)~="number" or message.surface<=0 then return end
        local key=tostring(message.shotKey)..":"..tostring(message.pelletIndex)..":"..tostring(message.targetUserId)
        if S.ConfirmSeen[key] then return end
        S.ConfirmSeen[key]=clock()
        if knownPellet then S.Counters.Confirmed=(S.Counters.Confirmed or 0)+1 end
        local shot=S.Shots[tostring(message.shotKey)]
        addLog(message,shot)
        sound(shot)
    end)
    local function fxStep(dt)
        local now=clock()
        FX.flush(now)
        for i=#S.Trails,1,-1 do
            local t=S.Trails[i]
            local age=now-t.At
            if age>=t.Life or not K.Tracers then eraseFx(t) table.remove(S.Trails,i)
            elseif age>t.Life-0.45 then
                local alpha=clamp((age-t.Life+0.45)/0.45,0,1)
                local step=floor(alpha*24+.5)
                if t.FadeStep~=step then
                    local value=FX.fade(step)
                    for j=1,t.BeamCount do t.Beams[j].Transparency=value end
                    t.FadeStep=step
                end
            end
        end
        for i=#S.Logs,1,-1 do
            local t=S.Logs[i]
            local age=now-t.At
            if age>5 or not K.HitLog then t.Frame:Destroy() table.remove(S.Logs,i) end
        end
        for i,t in ipairs(S.Logs) do
            local age=now-t.At
            local alpha=max(clamp((0.22-age)/0.22,0,1),clamp((age-4.5)/0.5,0,1))
            t.Y=t.Y+((i-1)*21-t.Y)*(1-math.exp(-dt*16))
            t.Frame.Position=U2(-20*alpha,t.Y-8*clamp((age-4.5)/0.5,0,1))
            t.Frame.BackgroundTransparency=alpha
            t.Label.TextTransparency=alpha
        end
        for i=#S.Sounds,1,-1 do
            local t=S.Sounds[i]
            if now-t.At>4 or now-t.At>0.3 and t.Object.IsLoaded and not t.Object.IsPlaying then t.Object:Destroy() table.remove(S.Sounds,i) end
        end
        while S.ShotQueue[1] and (#S.ShotQueue>192 or now-S.ShotQueue[1].At>12) do
            local t=table.remove(S.ShotQueue,1)
            if S.Shots[t.Key]==t then S.Shots[t.Key]=nil end
        end
        if now-(S.ConfirmPrune or 0)>5 then
            S.ConfirmPrune=now
            if S.ReportOnce then
                for key,at in pairs(S.ReportOnce) do if now-at>12 then S.ReportOnce[key]=nil end end
            end
            for key,at in pairs(S.ConfirmSeen) do if now-at>12 then S.ConfirmSeen[key]=nil end end
        end
    end

    local function environment()
        local signature = (K.Bright and "b" or "") .. (K.NoFog and "f" or "")
        if S.EnvMode ~= signature then restoreEnv() S.EnvMode = signature end
        if K.Bright then
            setEnv(LT,"Brightness",2)
            setEnv(LT,"ClockTime",12)
            setEnv(LT,"Ambient",C3(180,180,180))
            setEnv(LT,"OutdoorAmbient",C3(180,180,180))
        end
        if K.NoFog then
            setEnv(LT,"FogStart",0)
            setEnv(LT,"FogEnd",1000000)
            for _, child in ipairs(LT:GetChildren()) do
                if child:IsA("Atmosphere") then setEnv(child,"Density",0) setEnv(child,"Haze",0) end
            end
        end
        if K.Grade and not S.Grade then
            S.Grade = make("ColorCorrectionEffect", { Name = "ByCcat.Grade", Contrast = 0.08, Saturation = 0.12, Brightness = 0.02, Parent = LT })
        elseif not K.Grade and S.Grade then
            S.Grade:Destroy() S.Grade = nil
        end
    end
    local function fov(cam)
        local t = S.FovState
        if t and (t.Camera ~= cam or not K.FovOn) then restoreFov() t = nil end
        if not K.FovOn then return end
        if not t then t = { Camera = cam, Base = cam.FieldOfView } S.FovState = t
        elseif cam.FieldOfView ~= t.Last then t.Base = cam.FieldOfView end
        cam.FieldOfView, t.Last = K.FovValue, K.FovValue
    end
    local skinById,skinByItem={},{}
    local cols=M.Config.WeaponSkinColumns
    for id,row in pairs(M.Config.WeaponSkins or {}) do
        local item=row[cols.ItemId]
        if weaponMap[item] then
            local entry={Id=id,Item=item,Name=tostring(row[cols.Name] or id),
                Image=(M.UITheme.SkinArt or {})[id],Rarity=cols.Rarity and row[cols.Rarity]}
            skinById[id]=entry
            local list=skinByItem[item] or {}
            skinByItem[item]=list
            list[#list+1]=entry
        end
    end
    for _,list in pairs(skinByItem) do table.sort(list,function(a,b) return a.Id<b.Id end) end
    local function heldSkinInfo()
        local tool=M.Tool.GetSelectedTool()
        if not tool then return nil end
        local state=tool.clientState or {}
        if tool.isGun then
            local cfg=holdConfig(tool,clock())
            local item=state.itemId or tool.itemId or cfg and cfg.itemId
            if not item or not weaponMap[item] then return nil end
            local profile=M.Config.GetGlobal and M.Config.GetGlobal(item)
            local key=cfg and cfg.vmKey or profile and profile.name
            return {Tool=tool,Item=item,Key=key,Kind="Gun",Model=M.ViewModel.GetModel(),API=M.SkinAppearance,
                SkinId=state.skinId,Loadout=state.loadoutCode,Ready=key~=nil,Config=cfg}
        elseif tool.isMelee then
            local item=state.itemId or tool.itemId
            local profile=item and M.Melee.Get(item)
            if not profile then return nil end
            return {Tool=tool,Item=item,Key=item,Kind="Melee",Model=M.MeleeView.GetModel(),API=M.KnifeSkin,
                SkinId=state.skinId,Loadout=state.loadoutCode,Ready=true}
        end
        return nil
    end

    restoreSkin=function()
        for _,c in ipairs(S.SkinModelConns) do disconnect(c) end
        S.SkinModelConns={}
        local model=S.SkinModel
        local ownsModel=model and S.SkinOwners[model]==true
            and model:GetAttribute("WeaponSkinId")==S.SkinAppliedId
        for _,t in ipairs(S.SkinParts) do
            pcall(function()
                local owns=ownsModel and t.Part.Parent~=nil and t.Part:GetAttribute("SourceMaterial")==t.Source
                local current={}
                for _,o in ipairs(t.Part:GetChildren()) do if o:IsA("SurfaceAppearance") then current[#current+1]=o end end
                if #current~=#(t.Applied or {}) then owns=false end
                for _,o in ipairs(t.Applied or {}) do if o.Parent~=t.Part then owns=false end end
                if owns then
                    for _,o in ipairs(t.Applied or {}) do o:Destroy() end
                    for _,o in ipairs(t.Surfaces) do o.Parent=t.Part end
                    if t.Part.TextureID==t.AppliedTexture then t.Part.TextureID=t.Texture end
                    t.Surfaces={}
                end
            end)
            for _,o in ipairs(t.Surfaces) do pcall(o.Destroy,o) end
        end
        if ownsModel then
            pcall(model.SetAttribute,model,"WeaponSkinId",S.SkinAttribute)
        end
        if model then S.SkinOwners[model]=nil end
        S.SkinParts,S.SkinModel,S.SkinSig,S.SkinAttribute,S.SkinAppliedId={},nil,nil,nil,nil
        S.SkinDirty=true
    end
    local function selectSkin(id)
        local held=heldSkinInfo()
        if not held or id~=0 and (not skinById[id] or skinById[id].Item~=held.Item) then return end
        S.HeldSkin=held
        S.SkinSelections[held.Item]=id
        K.SkinChoice=id==0 and "原皮" or tostring(id)
        restoreSkin()
        S.SkinAt=0
        if refreshSkinCards then refreshSkinCards(held,true) end
    end
    refreshSkinOptions=function(force)
        local held=heldSkinInfo()
        local id=held and held.Item
        local sig=held and table.concat({held.Kind,tostring(id),tostring(held.Key),tostring(held.Loadout),tostring(held.SkinId)},":") or "none"
        local changed=S.SkinItem~=id or S.SkinTool~=(held and held.Tool) or S.SkinDetectedSig~=sig
        if changed then
            restoreSkin()
            S.SkinGeneration=S.SkinGeneration+1
            S.SkinItem,S.SkinTool,S.SkinDetectedSig=id,held and held.Tool,sig
            S.SkinAt,S.SkinRetryAt=0,0
            K.SkinChoice=tostring(S.SkinSelections[id or 0] or 0)
        end
        S.HeldSkin=held
        if refreshSkinCards and (changed or force or S.SkinGalleryDirty) then
            S.SkinGalleryDirty=true
            refreshSkinCards(held,true)
            S.SkinGalleryDirty=false
        end
        return held
    end
    requestSkinScan=function(force)
        if S.Dead then return end
        S.SkinScanForce=S.SkinScanForce or force==true
        if S.SkinScanQueued then return end
        S.SkinScanQueued=true
        deferOwn(function()
            S.SkinScanQueued=false
            local rebuild=S.SkinScanForce
            S.SkinScanForce=false
            S.SkinScanAt=clock()
            local ok,err=xpcall(function() refreshSkinOptions(rebuild) end,debug.traceback)
            if not ok and not S.Dead then
                S.SkinScanAt=clock()+0.6
                S.SkinTaskError=tostring(err)
                S.SkinGalleryDirty=true
                once("skinscan",err)
            else S.SkinTaskError=nil end
        end,0,"skin-detect")
    end
    local function applySkin()
        local held=S.HeldSkin
        if not held or held.Tool~=M.Tool.GetSelectedTool() then
            requestSkinScan(false)
            return
        end
        local choice=held and S.SkinSelections[held.Item]
        if not K.Skin or not held or not choice or choice==0 then
            if S.SkinModel then restoreSkin() end
            return
        end
        local chosen=skinById[choice]
        local model=held.Kind=="Melee" and M.MeleeView.GetModel() or M.ViewModel.GetModel()
        held.Model=model
        if not chosen or chosen.Item~=held.Item or not held.Ready or typeof(model)~="Instance" or not model.Parent then
            if S.SkinModel then restoreSkin() end
            return
        end
        local sig=held.Kind..":"..tostring(held.Key)..":"..choice
        if S.SkinModel==model and S.SkinSig==sig and not S.SkinDirty
            and model:GetAttribute("WeaponSkinId")==choice and S.SkinOwners[model]==true then
            local intact=true
            for _,t in ipairs(S.SkinParts) do
                if not t.Part.Parent or t.Part:GetAttribute("SourceMaterial")~=t.Source then intact=false break end
                for _,o in ipairs(t.Applied or {}) do if o.Parent~=t.Part then intact=false break end end
                if not intact then break end
            end
            if intact then return end
        end
        restoreSkin()
        local ok,root=pcall(held.API.Root,held.Key,choice)
        local material=ok and typeof(root)=="Instance" and root:FindFirstChild("FirstPerson")
        if not material then
            S.SkinRetryAt=clock()+1
            once("skinresource:"..choice,"皮肤资源暂未就绪，将在模型/资源刷新后重试")
            return
        end
        local saved={}
        for _,part in ipairs(model:GetDescendants()) do
            if part:IsA("MeshPart") and not part:GetAttribute("GunsmithIronSight") then
                local source=part:GetAttribute("SourceMaterial")
                if source and material:FindFirstChild(source) then
                    local t={Part=part,Source=source,Texture=part.TextureID,Surfaces={}}
                    local backupOK=pcall(function()
                        for _,o in ipairs(part:GetChildren()) do
                            if o:IsA("SurfaceAppearance") then
                                local copy=assert(o:Clone(),"surface clone unavailable")
                                t.Surfaces[#t.Surfaces+1]=copy
                            end
                        end
                    end)
                    if not backupOK then
                        for _,p in ipairs(saved) do for _,o in ipairs(p.Surfaces) do o:Destroy() end end
                        for _,o in ipairs(t.Surfaces) do o:Destroy() end
                        once("skinbackup","原材质备份失败；本次未覆盖")
                        return
                    end
                    saved[#saved+1]=t
                end
            end
        end
        if #saved==0 then S.SkinRetryAt=clock()+0.8 return end
        S.SkinModel,S.SkinParts,S.SkinAttribute,S.SkinAppliedId=model,saved,model:GetAttribute("WeaponSkinId"),choice
        S.SkinOwners[model]=true
        local applied,err=pcall(held.API.Apply,model,held.Key,choice,"FirstPerson")
        for _,t in ipairs(saved) do
            t.Applied={}
            t.AppliedTexture=t.Part.TextureID
            for _,o in ipairs(t.Part:GetChildren()) do if o:IsA("SurfaceAppearance") then t.Applied[#t.Applied+1]=o end end
        end
        if not applied then restoreSkin() once("skinapply",err) return end
        S.SkinSig,S.SkinDirty,S.SkinRetryAt=sig,false,0
        local function dirty() if not S.Dead then S.SkinDirty=true S.SkinAt=0 S.SkinRetryAt=0 end end
        S.SkinModelConns[#S.SkinModelConns+1]=model.DescendantAdded:Connect(dirty)
        S.SkinModelConns[#S.SkinModelConns+1]=model.DescendantRemoving:Connect(dirty)
        S.SkinModelConns[#S.SkinModelConns+1]=model:GetAttributeChangedSignal("WeaponSkinId"):Connect(dirty)
    end

    local function drawStep(dt)
        if S.Dead then return end
        Look.watch()
        local cam = workspace.CurrentCamera
        if not cam or not cam.Parent then
            if S.EspWasOn then ESP.hideAll() end
            hideDrops()
            hideAmmoDrops()
            aimDot.Visible=false
            circle.Visible=false
            for _,l in ipairs(cross) do l.Visible=false end
            return
        end
        S.Size=cam.ViewportSize
        fov(cam)
        if clock()-(S.EnvAt or 0)>0.2 then S.EnvAt=clock() environment() end
        if (K.Aim or K.Rage or K.Track or K.Trigger) and clock()-(S.GatherAt or 0)>0.05 then gather(cam) end
        local espStart=clock()
        drawEsp(cam,dt)
        S.EspStats.LastSeconds=clock()-espStart
        S.EspStats.PeakSeconds=max(S.EspStats.PeakSeconds or 0,S.EspStats.LastSeconds)
        local marker=S.AimWorld
        if not marker and (K.Track or K.Rage) and AC.Stats.TraceReady and clock()-(AC.Stats.At or -1)<.15 then marker=AC.Stats.TargetPoint end
        local aimScreen=K.AimMarker and marker and project(cam,marker)
        aimDot.Visible=aimScreen~=nil and aimScreen~=false
        if aimScreen then aimDot.Position=U2(aimScreen.X,aimScreen.Y) end
        drawDrops(cam)
        drawAmmoDrops(cam)
        fxStep(dt)
        if clock()-(S.Body.At or 0)>0.15 then
            S.Body.At=clock()
            local ok,err=pcall(bodyStep)
            if not ok then once("bodyff",err) end
        end
        local tool=M.Tool.GetSelectedTool()
        if tool~=S.SkinTool or clock()-(S.SkinScanAt or 0)>0.12 then requestSkinScan(false) end
        if K.Skin and clock()-(S.SkinAt or 0)>0.25 and clock()>=(S.SkinRetryAt or 0) then
            S.SkinAt=clock()
            if not S.SkinBusy then
                S.SkinBusy=true
                deferOwn(function()
                    local ok,err=pcall(applySkin)
                    S.SkinBusy=false
                    if not ok and not S.Dead then restoreSkin() once("skinruntime",err) end
                end,0,"skin-apply")
            end
        end
        local mid,mouse=cam.ViewportSize*0.5,center(cam,K.AimMouse)
        circle.Visible=K.Circle and K.Aim
        circle.AnchorPoint=V2(0.5,0.5)
        circle.Position=U2(mouse.X,mouse.Y)
        circle.Size=U2(K.Fov*2,K.Fov*2)
        circle.BackgroundTransparency=1
        circle.BackgroundColor3=K.CircleColor
        circleStroke.Color=K.CircleColor
        for _,l in ipairs(cross) do l.Visible=false end
        if K.Cross then
            local g=5
            local n=7
            line(cross[1],mid+V2(-g-n,0),mid+V2(-g,0),K.CrossColor)
            line(cross[2],mid+V2(g,0),mid+V2(g+n,0),K.CrossColor)
            line(cross[3],mid+V2(0,-g-n),mid+V2(0,-g),K.CrossColor)
            line(cross[4],mid+V2(0,g),mid+V2(0,g+n),K.CrossColor)
        end
    end

    guardOn=function()
        if S.Guard then S.Guard.Pass=false K.Guard=true return true end
        local shared=RS:FindFirstChild("Shared")
        local features=shared and shared:FindFirstChild("Features")
        local node=features and features:FindFirstChild("SceneLink")
        if not node then return false,"SceneLink 未就绪" end
        local ok,link=pcall(require,node)
        if not ok or type(link)~="table" or type(link.Send)~="function" then return false,"SceneLink 接口已变更" end
        local guard={Pass=false,Count=0,ByKind={}}
        local hooked,entry=pcall(installExport,link,"Send",function(original,kind,...)
            if guard.Pass or not K.Guard then return original(kind,...) end
            if type(kind)=="number" and kind==floor(kind) and kind>=1 and kind<=8 then
                guard.Count=guard.Count+1
                guard.ByKind[kind]=(guard.ByKind[kind] or 0)+1
                return
            end
            return original(kind,...)
        end)
        if not hooked then return false,tostring(entry) end
        guard.Hook=entry guard.Mode=entry.Mode
        S.Guard=guard K.Guard=true
        return true
    end
    S.RewardTaken,S.RewardAttempt,S.RewardPending={},{},{}
    S.RewardState={}
    S.RewardNext=0
    local function zone()
        local now=DateTime.now()
        local t=now:ToLocalTime()
        local localAsUTC=DateTime.fromUniversalTime(t.Year,t.Month,t.Day,t.Hour,t.Minute,t.Second).UnixTimestamp
        return floor((localAsUTC-now.UnixTimestamp)/900+0.5)*900
    end
    local function rpcInvoke(name,...)
        if S.Dead then return nil end
        local delay=(S.RewardNext or 0)-clock()
        if delay>0 then task.wait(delay) end
        if S.Dead then return nil end
        local args=table.pack(...)
        S.RewardInFlight=true
        local ok,res=pcall(function() return M.Network.rpc(name):InvokeServer(table.unpack(args,1,args.n)) end)
        S.RewardInFlight=false
        S.RewardNext=clock()+0.65
        if S.Dead then return nil end
        if not ok or type(res)~="table" then
            once("rewardrpc:"..name,"奖励接口暂未返回有效结果: "..name)
            return nil
        end
        return res
    end
    local rewardFlags={Level="AutoLevel",Checkin="AutoCheckin",Mission="AutoMission",Event="AutoEvent"}
    local function rewardClaim(kind,key,name,...)
        if S.Dead or not K[rewardFlags[kind]] or S.RewardTaken[key] then return nil end
        local now=clock()
        local at=S.RewardAttempt[key]
        if at and now-at<3 then return nil end
        S.RewardAttempt[key]=now
        local args=table.pack(...)
        for attempt=1,3 do
            if S.Dead or not K[rewardFlags[kind]] then return nil end
            local r=rpcInvoke(name,table.unpack(args,1,args.n))
            if r and (r.ok or r.code=="Claimed" or r.code=="AlreadyClaimed") then
                S.RewardTaken[key]=true
                S.Counters.Rewards=(S.Counters.Rewards or 0)+1
                return r
            end
            if not r or r.code~="Busy" and r.code~="RateLimited" then return r end
            if attempt<3 then task.wait(0.7*attempt) end
        end
        return nil
    end
    local function processReward(kind)
        if S.Dead or not K[rewardFlags[kind]] then return end
        if kind=="Level" then
            local r=S.RewardState.Level
            if not r or S.RewardLevelDirty then
                S.RewardLevelDirty=false
                r=rpcInvoke("LevelRewards","sync")
                if r and r.ok then S.RewardState.Level=r else return end
            end
            if type(r.level)=="number" and type(r.claimed)=="number" and r.level>r.claimed then
                local c=rewardClaim(kind,"L:"..r.level,"LevelRewards","claim")
                if c and type(c.level)=="number" and type(c.claimed)=="number" then S.RewardState.Level=c end
            end
        elseif kind=="Checkin" then
            local r=rpcInvoke("CheckIn","sync",zone())
            if not r or not r.ok or type(r.days)~="number" or type(r.last)~="number" then return end
            S.RewardState.Checkin=r
            local days=M.Config.CheckIn and M.Config.CheckIn.days or {}
            local today=floor((workspace:GetServerTimeNow()+(r.zone or 0))/86400)
            if type(r.days)=="number" and type(r.last)=="number" and r.days<#days and today>r.last then
                local c=rewardClaim(kind,"C:"..today..":"..r.days,"CheckIn","claim",zone())
                if c and c.ok then S.RewardState.Checkin=c end
            end
            if K.AutoCheckin and r.days<#days and not S.CheckinTimer then
                S.CheckinTimer=deferOwn(function()
                    S.CheckinTimer=nil
                    if not S.Dead then queueReward("Checkin") end
                end,max(1,(today+1)*86400-(workspace:GetServerTimeNow()+(r.zone or 0))+0.2))
            end
        elseif kind=="Mission" then
            local state=S.RewardState.Mission
            if type(state)~="table" then
                local r=rpcInvoke("Missions_Sync")
                if not r or not r.ok or type(r.state)~="table" then return end
                state=r.state S.RewardState.Mission=state
            end
            local cols=M.MCol.Columns
            local scopes=M.Config.Missions and M.Config.Missions.scopes or {}
            for scope,spec in pairs(scopes) do
                local row=state[scope]
                local period=M.MCol.Period(scope,workspace:GetServerTimeNow())
                if type(spec)=="table" and type(row)=="table" and row[cols.Period]==period then
                    for i=1,spec.count do
                        local taskId=row[cols.Id+i]
                        local specTask=taskId and spec.pool[taskId]
                        if specTask and not M.MCol.Claimed(row,i)
                            and (row[M.MCol.Progress(spec.count)+i] or 0)>=specTask[cols.Task.Goal] then
                            rewardClaim(kind,"M:"..scope..":"..period..":"..i,"Missions_Claim",scope,i)
                        end
                    end
                end
            end
        elseif kind=="Event" then
            local states=S.RewardState.Event
            local events=M.Config.Events and M.Config.Events.rows or {}
            local cols=M.ECol.Columns
            for name,spec in pairs(events) do
                local row=type(states)=="table" and states[name]
                if type(row)=="table" and type(spec)=="table" and type(spec.tasks)=="table" then
                    for i,specTask in ipairs(spec.tasks) do
                        if not M.ECol.Claimed(row,i) and (row[cols.Progress+i] or 0)>=specTask[cols.Task.Goal] then
                            rewardClaim(kind,"E:"..name..":"..i,"Events_Claim",name,i)
                        end
                    end
                end
            end
        end
    end
    queueReward=function(kind)
        if S.Dead or not rewardFlags[kind] or not K[rewardFlags[kind]] then return end
        S.RewardPending[kind]=true
        if not S.Ready or S.RewardScheduled or S.RewardBusy then return end
        S.RewardScheduled=true
        deferOwn(function()
            S.RewardScheduled=false
            if S.Dead or S.RewardBusy then return end
            S.RewardBusy=true
            while not S.Dead and next(S.RewardPending) do
                local batch=S.RewardPending
                S.RewardPending={}
                for _,name in ipairs({"Level","Checkin","Mission","Event"}) do
                    if batch[name] then
                        local ok,err=pcall(processReward,name)
                        if not ok and not S.Dead then once("reward:"..name,err) end
                    end
                end
            end
            S.RewardBusy=false
        end,0.15,"reward-state")
    end
    local function receiveReward(kind,data)
        if S.Dead or type(data)~="table" then return end
        for key,at in pairs(S.RewardAttempt) do if clock()-at>120 then S.RewardAttempt[key]=nil end end
        if kind=="Level" then
            local level=data.progress and data.progress.level
            if type(level)~="number" then return end
            local old=S.RewardState.Level
            if old and level<=(old.level or 0) then return end
            S.RewardLevelDirty=true
        else S.RewardState[kind]=data end
        queueReward(kind)
    end
    for event,kind in pairs({PlayerProgression_Refresh="Level",Missions_Refresh="Mission",Events_Refresh="Event"}) do
        local captured=kind
        S.Conns[#S.Conns+1]=M.Network.listen(event,function(data) receiveReward(captured,data) end)
    end
    S.Conns[#S.Conns+1]=M.Bus.on("ClientPresentationInitialize",function(data)
        if S.Dead then return end
        if type(data)=="table" then
            if type(data.missions)=="table" then S.RewardState.Mission=data.missions end
            if type(data.events)=="table" then S.RewardState.Event=data.events end
        end
        S.RewardLevelDirty=true
        for _,kind in ipairs({"Level","Checkin","Mission","Event"}) do queueReward(kind) end
    end,{latest=true})
    S.Conns[#S.Conns+1]=M.Bus.on("MatchTransitionChanged",function()
        if not S.Dead and M.Transition.InLobby() then
            queueReward("Level") queueReward("Mission") queueReward("Event")
        end
    end)

    local function toggle(group, key, title)
        CT[key] = group:CreateToggle({
            Name = title, CurrentValue = K[key], Flag = "bc_" .. key,
            Callback = function(value)
                if S.Dead then return end
                K[key] = value == true
                ESP.At=nil
                if key=="Esp" and not K.Esp then ESP.hideAll() end
                local rewardKind=({AutoLevel="Level",AutoCheckin="Checkin",AutoMission="Mission",AutoEvent="Event"})[key]
                if rewardKind and value and queueReward then queueReward(rewardKind) end
                if key=="DropEsp" and not value then hideDrops() end
                if key=="AmmoEsp" and not value then hideAmmoDrops() end
                if key=="Track" and not value and not K.Rage then restoreAim() end
                if key=="Rage" and not value then
                    clearCombat()
                end
                if (key=="Trigger" or key=="Rage" or key=="RageFire") and not value then releaseFire() end
                if key=="Skin" and not value and restoreSkin then restoreSkin() end
                if key=="Third" then deferOwn(function() updateView() end,0,"view") end
                if key=="BodyFF" then
                    S.Body.At=0
                    if not value then deferOwn(restoreBody,0,"body") end
                end
                if (key=="Infinite" or key=="NoRecoil" or key=="NoSpread") and updateWeaponMods then
                    deferOwn(function()
                        updateWeaponMods()
                    end,0,"weapon-settings")
                end
                if key=="Bright" or key=="NoFog" or key=="Grade" then S.EnvAt=-1 end
            end,
        })
        return CT[key]
    end
    local function slider(group,key,title,a,b,step)
        CT[key] = group:CreateSlider({
            Name = title, Range = {a,b}, Increment = step, CurrentValue = K[key], Flag = "bc_" .. key,
            Callback = function(value) if not S.Dead and type(value) == "number" then K[key] = clamp(value,a,b) end end,
        })
    end
    local function dropdown(group,key,title,options)
        CT[key] = group:CreateDropdown({
            Name = title, Options = options, CurrentOption = K[key], AllowNone = false, Flag = "bc_" .. key,
            Callback = function(value)
                if type(value) == "table" then value = value[1] end
                for _, option in ipairs(options) do if value == option and not S.Dead then K[key] = value return end end
            end,
        })
    end
    local function color(group,key,title)
        CT[key] = group:CreateColorPicker({
            Name = title, CurrentValue = K[key], Flag = "bc_" .. key,
            Callback = function(value) if not S.Dead and typeof(value) == "Color3" then K[key] = value end end,
        })
    end
    local ta = w:CreateTab({Name="瞄准",Icon="crosshair"})
    local te = w:CreateTab({Name="透视",Icon="eye"})
    local tv = w:CreateTab({Name="外观",Icon="sun"})
    local tc = w:CreateTab({Name="助理",Icon="settings"})
    local buildInfo=tc:AddRightGroupbox({Name="版本"})
    buildInfo:CreateLabel({Text="v2.14"})
    buildInfo:CreateButton({Name="输出诊断",Callback=function()
        local a=S.AimStats
        print("[ByCcat]",S.Version,S.Build,"obf="..tostring(LPH_OBFUSCATED==true),
            "target="..tostring(a.Target),"reason="..tostring(a.Reason),
            "miss="..tostring(a.Miss),"flight="..tostring(a.Flight),
            "ray="..tostring(a.LastRayErrorDegrees),"spread="..tostring(a.LastSpread),
            "commands="..tostring(S.Counters.LocalCommands or 0),
            "bullets="..tostring(S.Counters.LocalBullets or 0),"confirmed="..tostring(S.Counters.Confirmed or 0),
            "aimHook="..tostring(S.AimHook and S.AimHook.Mode))
    end})
    local a1 = ta:AddLeftGroupbox({Name="自瞄"})
    toggle(a1,"Aim","自瞄")
    toggle(a1,"Track","子弹追踪")
    toggle(a1,"Hold","长按右键")
    toggle(a1,"AimLead","移动预判")
    toggle(a1,"AimMarker","瞄准点")
    toggle(a1,"AimMouse","跟随鼠标")
    dropdown(a1,"Part","目标部位",{"head","chest","pelvis"})
    slider(a1,"Fov","范围 px",20,600,5)
    slider(a1,"Smooth","平滑",1,20,0.5)
    slider(a1,"AimDistance","距离 m",10,180,2)
    local a2 = ta:AddRightGroupbox({Name="目标"})
    toggle(a2,"Visible","仅可见")
    toggle(a2,"Prediction","弹道预测")
    toggle(a2,"SkipDowned","排除倒地")
    toggle(a2,"Trigger","自动开火")
    slider(a2,"TriggerDelay","开火延迟 s",0,0.5,0.01)
    slider(a2,"FireInterval","间隔 s",0.07,0.5,0.01)
    local a3 = ta:AddLeftGroupbox({Name="子弹追踪 / Ragebot"})
    toggle(a3,"Rage","命中事件")
    toggle(a3,"RageWall","遮挡检查")
    toggle(a3,"RageFire","自动开火")
    toggle(a3,"RageReload","自动换弹")
    local sg=ta:AddRightGroupbox({Name="人物旋转"})
    toggle(sg,"Spin","人物旋转")
    dropdown(sg,"SpinMode","方向",{"固定","反向"})
    slider(sg,"SpinSpeed","速度",0.25,12,0.25)
    dropdown(a3,"TrackPriority","优先级",{"准心","距离","血量"})
    slider(a3,"TrackFov","范围 px",20,650,5)
    slider(a3,"TrackDistance","距离 m",20,300,5)
    local wm=ta:AddRightGroupbox({Name="枪械控制"})
    toggle(wm,"Infinite","无限子弹（本地）")
    toggle(wm,"NoRecoil","无后坐力")
    toggle(wm,"NoSpread","无散射")
    local a4 = ta:AddRightGroupbox({Name="弹道显示"})
    toggle(a4,"Tracers","子弹轨迹")
    slider(a4,"TracerWidth","轨迹宽度",0.03,0.5,0.01)
    color(a4,"TracerColor","轨迹颜色")
    toggle(a4,"HitLog","命中日志")
    dropdown(a4,"HitSound","命中音效",{"Skeet","Neverlose","Gamesense","None"})
    slider(a4,"HitVolume","音效音量",0,1,0.05)
    local e1 = te:AddLeftGroupbox({Name="显示"})
    toggle(e1,"Esp","ESP")
    toggle(e1,"Box","方框")
    toggle(e1,"Bone","骨骼")
    toggle(e1,"Name","名称")
    toggle(e1,"TeamText","阵营状态")
    toggle(e1,"Hp","血条")
    toggle(e1,"HpText","血量数值")
    toggle(e1,"Armor","护甲")
    toggle(e1,"Weapon","武器名称")
    toggle(e1,"Icon","武器图片")
    toggle(e1,"Distance","距离")
    toggle(e1,"Arrows","屏外方向")
    local e2 = te:AddRightGroupbox({Name="过滤"})
    toggle(e2,"TeamCheck","隐藏队友")
    toggle(e2,"Bots","包含机器人")
    dropdown(e2,"BoxStyle","框样式",{"Corner","Full"})
    slider(e2,"MaxDistance","显示距离 m",30,450,10)
    slider(e2,"TextSize","字号",9,16,1)
    slider(e2,"EspHz","ESP 刷新帧率",15,60,5)
    local ed=te:AddLeftGroupbox({Name="掉落枪械"})
    toggle(ed,"DropEsp","落枪 ESP")
    toggle(ed,"AmmoEsp","弹药补给 ESP")
    slider(ed,"AmmoDistance","补给距离 m",5,100,5)
    toggle(ed,"DropOutline","高亮轮廓")
    toggle(ed,"DropImage","枪械图片")
    toggle(ed,"DropEnemy","只显示敌方")
    toggle(ed,"DropUnknown","显示未知来源")
    slider(ed,"DropDistance","落枪距离 m",10,350,5)
    slider(ed,"DropLimit","最多同时显示",4,28,1)
    color(ed,"DropColor","轮廓 / 名称颜色")
    local e3 = te:AddRightGroupbox({Name="掩体颜色"})
    color(e3,"VisibleColor","可见")
    color(e3,"HiddenColor","掩体后")
    color(e3,"AllyColor","队友")
    color(e3,"TextColor","文字")
    color(e3,"LowColor","低血量")
    color(e3,"MidColor","中血量")
    color(e3,"HighColor","高血量")
    color(e3,"ArmorColor","护甲")
    local v1 = tv:AddLeftGroupbox({Name="准星"})
    toggle(v1,"Circle","FOV圈")
    toggle(v1,"Cross","十字准星")
    color(v1,"CircleColor","圈颜色")
    color(v1,"CrossColor","准星颜色")
    local vcam=tv:AddLeftGroupbox({Name="视角"})
    toggle(vcam,"Third","第三人称")
    slider(vcam,"ThirdDistance","距离",2,15,0.5)
    slider(vcam,"ThirdSide","肩位",-3,3,0.25)
    slider(vcam,"ThirdHeight","高度",-1,3,0.25)
    local vb=tv:AddLeftGroupbox({Name="身体"})
    toggle(vb,"BodyFF","力场身体")
    color(vb,"BodyColor","身体颜色")
    local v2 = tv:AddRightGroupbox({Name="画面"})
    toggle(v2,"FovOn","覆盖FOV")
    slider(v2,"FovValue","FOV值",40,120,1)
    toggle(v2,"Bright","明亮环境")
    toggle(v2,"NoFog","去雾")
    toggle(v2,"Grade","清晰色调")
    local ts=w:CreateTab({Name="换肤",Icon="palette"})
    local sk1=ts:AddLeftGroupbox({Name="当前武器"})
    toggle(sk1,"Skin","换肤")
    local skinTitle=sk1:CreateLabel({Text="未持有武器"})
    local skinPreview=sk1:CreateImage({Name="当前武器",Height=110,ScaleType="Fit",Image=""})
    sk1:CreateButton({Name="恢复当前武器原皮",Callback=function() deferOwn(function() selectSkin(0) end,0,"skin-restore") end})
    sk1:CreateButton({Name="刷新",Callback=function()
        S.Config=nil S.SkinItem=false S.SkinRetryAt=0 S.SkinAt=0
        requestSkinScan(true)
    end})
    local sk2=ts:AddRightGroupbox({Name="皮肤",PopOut=false})
    local gallery=make("Frame",{Parent=assert(sk2.List,"ByCcat: skin gallery host changed"),Name="SkinCards",
        BackgroundTransparency=1,Size=UDim2.new(1,0,0,370),LayoutOrder=1})
    local search=make("TextBox",{Parent=gallery,Position=U2(6,4),Size=UDim2.new(1,-12,0,27),
        BackgroundColor3=C3(28,28,28),BorderSizePixel=0,Text="",PlaceholderText="搜索皮肤名 / ID",
        FontFace=PIXEL,TextSize=11,TextColor3=K.TextColor,ClearTextOnFocus=false})
    search:SetAttribute("NoDrag",true)
    local grid=make("ScrollingFrame",{Parent=gallery,Position=U2(6,37),Size=UDim2.new(1,-12,1,-43),
        BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=U2(0,0),
        AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y})
    grid:SetAttribute("NoDrag",true)
    make("UIGridLayout",{Parent=grid,CellSize=UDim2.new(0.5,-6,0,98),CellPadding=U2(6,6),SortOrder=Enum.SortOrder.LayoutOrder})
    S.SkinCards={}
    refreshSkinCards=function(held,force)
        local item=held and held.Item
        if S.SkinGalleryItem~=item and search.Text~="" then search.Text="" end
        local query=search.Text:lower()
        local selected=item and S.SkinSelections[item] or 0
        if not force and S.SkinGalleryItem==item and S.SkinQuery==query and S.SkinGalleryChoice==selected then return end
        S.SkinGalleryItem,S.SkinQuery,S.SkinGalleryChoice=item,query,selected
        for _,c in ipairs(S.SkinCardConns) do disconnect(c) end
        S.SkinCardConns={}
        for _,card in ipairs(S.SkinCards) do card:Destroy() end
        S.SkinCards={}
        local info=item and weaponMap[item]
        skinTitle:Set(info and (held.Kind=="Melee" and "刀械: " or "枪械: ")..info.Name.." ["..item.."]" or "未持有武器")
        skinPreview:SetImage(info and imageData(info.Picture or info.Icon) or "")
        grid.CanvasPosition=V2(0,0)
        if not item then return end
        local entries={{Id=0,Item=item,Name="原皮",Image=info and (info.Picture or info.Icon)}}
        for _,entry in ipairs(skinByItem[item] or {}) do
            if query=="" or entry.Name:lower():find(query,1,true) or tostring(entry.Id):find(query,1,true) then entries[#entries+1]=entry end
        end
        for i,entry in ipairs(entries) do
            local skinId=entry.Id
            local active=(selected or 0)==skinId
            local card=make("TextButton",{Parent=grid,Name=tostring(skinId),LayoutOrder=i,Text="",AutoButtonColor=true,
                BackgroundColor3=active and C3(59,77,42) or C3(29,29,29),BorderSizePixel=0})
            card:SetAttribute("NoDrag",true)
            local picture=make("ImageLabel",{Parent=card,BackgroundTransparency=1,Position=U2(4,3),
                Size=UDim2.new(1,-8,0,59),ScaleType=Enum.ScaleType.Fit})
            local art=entry.Image or info and (info.Picture or info.Icon)
            paintImage(picture,art)
            local caption=make("TextLabel",{Parent=card,BackgroundTransparency=1,Position=U2(4,64),Size=UDim2.new(1,-8,0,31),
                FontFace=PIXEL,TextSize=10,TextWrapped=true,TextColor3=active and K.VisibleColor or K.TextColor,
                Text=(active and "✓ " or "")..entry.Name..(skinId~=0 and " ["..skinId.."]" or "")})
            if not entry.Image and skinId~=0 then caption.Text=caption.Text.." · 基础图" end
            S.SkinCards[#S.SkinCards+1]=card
            S.SkinCardConns[#S.SkinCardConns+1]=card.Activated:Connect(function()
                if not S.Dead then deferOwn(function() selectSkin(skinId) end,0,"skin-pick") end
            end)
        end
    end
    connect(search:GetPropertyChangedSignal("Text"),function()
        S.SkinSearchGeneration=(S.SkinSearchGeneration or 0)+1
        local generation=S.SkinSearchGeneration
        deferOwn(function() if generation==S.SkinSearchGeneration then refreshSkinCards(S.HeldSkin,true) end end,0.15,"skin-search")
    end)

    local c1 = tc:AddLeftGroupbox({Name="控制"})
    c1:CreateKeybind({Name="菜单",CurrentKeybind="Insert",Flag="bc_MenuKey",Callback=function() end,OnChanged=function(key) if not S.Dead then w:SetKeybind(key) end end})
    c1:CreateKeybind({Name="切换ESP",CurrentKeybind="F6",Flag="bc_EspKey",Callback=function() if S.Ready and not S.Dead then CT.Esp:Set(not K.Esp) end end})
    c1:CreateKeybind({Name="卸载",CurrentKeybind="End",Flag="bc_UnloadKey",Callback=S.Unload})
    c1:CreateButton({Name="卸载 ByCcat",Icon="power",Callback=S.Unload})
    local c2 = tc:AddRightGroupbox({Name="自动领取"})
    toggle(c2,"AutoLevel","等级奖励")
    toggle(c2,"AutoCheckin","每日签到")
    toggle(c2,"AutoMission","任务奖励")
    toggle(c2,"AutoEvent","活动奖励")
    local c3 = tc:AddLeftGroupbox({Name="客户端"})
    CT.Guard=c3:CreateToggle({Name="拦截 SceneLink 报告",CurrentValue=K.Guard,Flag="bc_Guard",Callback=function(value)
        if S.Dead then return end
        if value then
            local ok,err=guardOn()
            if not ok then K.Guard=false if CT.Guard then CT.Guard:Set(false,true) end notice(err) end
        else restoreGuard() end
    end})
    tc:CreateConfigManager({Name="配置",Side="Left"})
    tc:CreateThemeManager({Name="主题",Side="Right"})
    w:LoadAutoload()
    for _,key in ipairs({"Esp","Aim","Rage","Track","Trigger","RageFire","Infinite","NoRecoil","NoSpread","Third","BodyFF","AmmoEsp"}) do
        K[key]=false
        if CT[key] then CT[key]:Set(false,true) end
    end
    K.Hold=false
    if CT.Hold then CT.Hold:Set(false,true) end
    K.Guard=true
    local guardOK=guardOn()
    if not guardOK then K.Guard=false end
    if CT.Guard then CT.Guard:Set(K.Guard,true) end
    connect(US.WindowFocusReleased,function() S.Focus=false clearCombat() end)
    connect(US.WindowFocused,function() S.Focus=true end)
    connect(US.TextBoxFocused,clearCombat)
    connect(GS.MenuOpened,clearCombat)
    local change=M.Tool.OnDeselected(function()
        if S.Dead then return end
        clearCombat()
        S.Config=nil S.ReloadTool=nil
        restoreSkin()
        S.SkinItem=false
        requestSkinScan(true)
    end)
    S.Conns[#S.Conns+1]=change
    S.Conns[#S.Conns+1]=M.Tool.OnSelected(function()
        if S.Dead then return end
        S.Config=nil S.SkinAt=0 S.SkinRetryAt=0
        requestSkinScan(true)
    end)
    S.Conns[#S.Conns+1]=M.Tool.OnChanged(function()
        if S.Dead then return end
        S.Config=nil
        requestSkinScan(false)
    end)
    S.Conns[#S.Conns+1]=M.Bus.on("GunSight",function()
        if not S.Dead then requestSkinScan(false) end
    end)
    local endedUse=M.Tool.OnUseEnded(function(tool,source)
        if S.OwnFire and tool==S.FireTool and (source==S.Source or not M.Tool.IsUseActive()) then
            S.OwnFire,S.FireTool=false,nil
            S.AutoRelease=0
            S.AutoRetry=clock()+0.03
        end
    end)
    S.Conns[#S.Conns+1]=endedUse
    local function bind(name,priority,fn)
        name="ByCcat."..S.Id.."."..name
        S.Binds[#S.Binds+1]=name
        RN:BindToRenderStep(name,priority,function(dt)
            if S.Dead then return end
            local ok, err=pcall(fn,dt)
            if not ok then
                S.Unload()
                warn("ByCcat: "..name..": "..tostring(err))
            end
        end)
    end
    S.Diagnostics=function()
        local ammoCount=0 for _ in pairs(S.AmmoDrops or {}) do ammoCount=ammoCount+1 end
        return {Version=S.Version,Build=S.Build,Instance=S.Id,Ready=S.Ready,Actors=#S.Snapshots,
            AimStats=S.AimStats,TrackStats=S.TrackStats,LuraphAttributes="bootstrap VM(NONE)",Obfuscated=S.Obfuscated,
            RuntimeMode=S.RuntimeMode,CoverStats=S.CoverStats,SpinStats=S.SpinStats,
            NativeReports=S.Counters.NativeReports or 0,AssistReports=S.Counters.AssistReports or 0,Predicted=S.Counters.Predicted or 0,
            LocalCommands=S.Counters.LocalCommands or 0,LocalBullets=S.Counters.LocalBullets or 0,
            Reports=S.Counters.Reports or 0,Confirmed=S.Counters.Confirmed or 0,Rewards=S.Counters.Rewards or 0,
            AimHook=S.AimHook and S.AimHook.Mode,ShotHook=S.OnShotHook and S.OnShotHook.Mode,
            Errors=S.Errors,TaskErrors=S.TaskErrors,EntryIdentity=EntryIdentity,RewardBusy=S.RewardBusy==true,
            Guard=S.Guard and {Count=S.Guard.Count,ByKind=S.Guard.ByKind,Active=K.Guard and not S.Guard.Pass,Mode=S.Guard.Mode},BotStates=S.BotSerial,
            SkinItem=S.SkinItem,SkinGeneration=S.SkinGeneration,SkinTaskError=S.SkinTaskError,
            Third=K.Third,ViewActive=S.View.Active,ViewMode=S.View.Mode,ViewDistance=S.View.Distance,ViewError=S.View.Error,
            EspHz=K.EspHz,EspStats=S.EspStats,AmmoDrops=ammoCount,AmmoTaken=S.AmmoTaken or 0,BodyForceField=K.BodyFF,RecoilLayerReady=S.RecoilLayerReady==true,
            AutoReloads=S.Counters.Reloads or 0,WeaponHookCount=S.WeaponHooks and #S.WeaponHooks or 0}
    end
    S.Ready=true
    startTaskPump()
    for _,kind in ipairs({"Level","Checkin","Mission","Event"}) do queueReward(kind) end
    requestSkinScan(true)
    updateView()
    bind("Input",Enum.RenderPriority.Input.Value-1,inputStep)
    bind("Aim",Enum.RenderPriority.Camera.Value-1,Look.aimStep)
    bind("Landing",Enum.RenderPriority.Camera.Value+1,landingStep)
    bind("Draw",Enum.RenderPriority.Camera.Value+5,drawStep)
end

local ok, err = pcall(start)
if not ok then
    S.Unload()
    error("ByCcat: " .. tostring(err),0)
end

return S
end
]====]
    local compile=loadstring or load
    assert(type(compile)=="function","ByCcat: 当前环境没有运行时编译接口")
    local chunk,err=compile(source,"=ByCcat.native")
    assert(chunk,"ByCcat compile: "..tostring(err))
    if type(setfenv)=="function" and type(getfenv)=="function" then setfenv(chunk,getfenv()) end
    local factory=chunk()
    local worker=factory(LPH_OBFUSCATED==true,getgenv and getgenv() or _G)
    assert(type(worker)=="table","ByCcat: invalid worker")
    return worker
end
return launch()
