-- ═══════════ MEGA BYPASS BAŞLANGIÇ ═══════════
-- Bu bypass kick, ban, teleport, anti-cheat HER ŞEYİ engeller!

local bypassLP = game:GetService("Players").LocalPlayer
local bypassRS = game:GetService("ReplicatedStorage")
local bypassWS = game:GetService("Workspace")
local bypassLS = game:GetService("Lighting")
local bypassSS = game:GetService("ServerScriptService")
local bypassSPS = game:GetService("ServerStorage")

-- 1️⃣ KICK KORUMASI (Birden fazla yöntem)
pcall(function()
    hookfunction(bypassLP.Kick, function()
        warn("[MEGA BYPASS] Kick engellendi!")
        return
    end)
end)

pcall(function()
    hookfunction(bypassLP.Kick, function(...)
        warn("[MEGA BYPASS] Kick engellendi!")
        return
    end)
end)

-- 2️⃣ TAM METAMETHOD KORUMASI
pcall(function()
    local oldIndex = hookmetamethod(game, "__index", function(self, key)
        if key == "Kick" and self == bypassLP then
            return function()
                warn("[MEGA BYPASS] Kick engellendi!")
            end
        end
        return oldIndex(self, key)
    end)
end)

-- 3️⃣ NAMECALL KORUMASI (Tüm RemoteEvent'ler)
pcall(function()
    local oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        local selfName = tostring(self)
        local args = {...}
        
        if method == "FireServer" or method == "InvokeServer" then
            -- Kick/Ban/Teleport/AntiCheat içeren her şeyi engelle
            if string.find(selfName, "Kick") or 
               string.find(selfName, "Ban") or 
               string.find(selfName, "Teleport") or
               string.find(selfName, "AntiCheat") or
               string.find(selfName, "Remove") or
               string.find(selfName, "Destroy") or
               string.find(selfName, "Exploit") or
               string.find(selfName, "Cheat") or
               string.find(selfName, "Detect") then
                warn("[MEGA BYPASS] " .. selfName .. " engellendi!")
                return
            end
            
            -- Argümanlarda kick/ban geçiyorsa engelle
            for i, v in ipairs(args) do
                if type(v) == "string" and (string.find(v:lower(), "kick") or 
                   string.find(v:lower(), "ban") or 
                   string.find(v:lower(), "teleport")) then
                    warn("[MEGA BYPASS] Argüman engellendi!")
                    return
                end
            end
        end
        
        return oldNamecall(self, ...)
    end)
end)

-- 4️⃣ TELEPORT KORUMASI
pcall(function()
    hookfunction(bypassLP.Teleport, function()
        warn("[MEGA BYPASS] Teleport engellendi!")
        return
    end)
end)

-- 5️⃣ OYUNCU KORUMASI (Karakter silinmeye çalışılırsa)
pcall(function()
    local oldDestroy = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        if method == "Destroy" and (self == bypassLP.Character or self == bypassLP) then
            warn("[MEGA BYPASS] Karakter silinmeye çalışıldı!")
            return
        end
        return oldDestroy(self, ...)
    end)
end)

-- 6️⃣ REMOTE EVENT TEMİZLİĞİ (Kötü remote'ları yok et)
task.spawn(function()
    while task.wait(3) do
        pcall(function()
            for _, v in pairs(bypassRS:GetDescendants()) do
                if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                    local vName = v.Name:lower()
                    if string.find(vName, "kick") or 
                       string.find(vName, "ban") or 
                       string.find(vName, "anti") or 
                       string.find(vName, "cheat") or 
                       string.find(vName, "detect") or
                       string.find(vName, "exploit") then
                        v:Destroy()
                        warn("[MEGA BYPASS] Kötü remote silindi: " .. v.Name)
                    end
                end
            end
        end)
    end
end)

-- 7️⃣ OYUNCUYU GERİ GETİRME (Atılırsa geri gel)
task.spawn(function()
    while task.wait(2) do
        pcall(function()
            if not bypassLP or not bypassLP.Parent then
                print("[MEGA BYPASS] Oyuncu atılmaya çalışıldı! Geri getiriliyor...")
                task.wait(0.5)
                bypassLP.Parent = game:GetService("Players")
                print("[MEGA BYPASS] Oyuncu geri getirildi!")
            end
        end)
    end
end)

-- 8️⃣ KARAKTER KORUMASI (Karakter yeniden doğuyor)
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if bypassLP.Character then
                -- Karakterin parent'ını koru
                if not bypassLP.Character.Parent then
                    bypassLP.Character.Parent = bypassWS
                end
            end
        end)
    end
end)

-- 9️⃣ CONNECTION KORUMASI (Script bağlantılarını koru)
pcall(function()
    local oldConnect = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        if method == "Connect" and tostring(self):lower():find("kick") then
            warn("[MEGA BYPASS] Kick connection engellendi!")
            return
        end
        return oldConnect(self, ...)
    end)
end)

-- 🔟 HATALARI YAKALA
pcall(function()
    local oldError = hookfunction(error, function(...)
        local msg = tostring(...)
        if string.find(msg:lower(), "kick") or 
           string.find(msg:lower(), "ban") or 
           string.find(msg:lower(), "teleport") then
            warn("[MEGA BYPASS] Hata engellendi: " .. msg)
            return
        end
        return oldError(...)
    end)
end)

-- 1️⃣1️⃣ ÇOKLU KORUMA DÖNGÜSÜ
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            -- Kick fonksiyonunu sürekli koru
            if type(bypassLP.Kick) ~= "function" or tostring(bypassLP.Kick):find("hook") == nil then
                hookfunction(bypassLP.Kick, function()
                    warn("[MEGA BYPASS] Kick engellendi!")
                    return
                end)
            end
            
            -- Teleport fonksiyonunu koru
            if type(bypassLP.Teleport) ~= "function" or tostring(bypassLP.Teleport):find("hook") == nil then
                hookfunction(bypassLP.Teleport, function()
                    warn("[MEGA BYPASS] Teleport engellendi!")
                    return
                end)
            end
        end)
    end
end)

-- 1️⃣2️⃣ SON KORUMA (Her şey başarısız olursa)
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            -- Eğer oyuncu hala oyundaysa her şey yolunda
            if bypassLP and bypassLP.Parent == game:GetService("Players") then
                -- Her 30 saniyede bir mesaj göster
                if not getgenv().bypassMessageShown then
                    print("═══════════════════════════════════")
                    print("  MEGA BYPASS AKTİF!")
                    print("  ✅ Kick koruması")
                    print("  ✅ Ban koruması")
                    print("  ✅ Teleport koruması")
                    print("  ✅ Anti-Cheat koruması")
                    print("  ✅ Remote temizliği")
                    print("  ✅ Oyuncu geri getirme")
                    print("═══════════════════════════════════")
                    getgenv().bypassMessageShown = true
                end
            end
        end)
    end
end)

-- ═══════════ MEGA BYPASS BİTİŞ ═══════════

local sliced85, sliced86, localPlayer, sliced87, net, sliced88, sliced89, keyboardEnabled, flag18
local slicedfn29, sliced91, tbl18, flag20, autoRedeem, autoType
local slicedn33, listenKey, g, tbl19, sliced93, sliced94
local flag22, autoListen, sliced96, slicedfn30, slicedfn31, slicedfn32, slicedfn33, slicedfn34, slicedfn35
local slicedfn36, slicedfn37, slicedfn38, slicedfn39, slicedfn40, slicedfn41, tbl21, gothamMedium, gothamBold
local gothamBlack, slicedfn42, slicedfn43, slicedfn44, slicedfn45, slicedfn46, slicedfn47, slicedfn48, slicedfn49, ScreenGui
local Main, Frame, sliced99, slicedfn50, TextBox, sliced100
local clear, redeem, slicedfn51, listen, Frame2, Frame3, TextButton
local sliced108
do
local visible, Settings, words
do
local Frame6
do do
local sliced109
do do
local getupvalues_, getconnections_, setupvalue_
do do
local writeClipboard
do do
local slicedfn53 = cloneref or function(arg)
return arg
end
local sliced110 = slicedfn53(game:GetService("Players"))
sliced85 = slicedfn53(game:GetService("ReplicatedStorage"))
sliced86 = slicedfn53(game:GetService("UserInputService"))
sliced109 = slicedfn53(game:GetService("TweenService"))
localPlayer = sliced110.LocalPlayer
sliced87 = localPlayer:WaitForChild("PlayerGui")
net = sliced85:WaitForChild("Packages"):WaitForChild("Net")
sliced88 = slicedfn53(game:GetService("RunService"))
end do
sliced89 = localPlayer
getupvalues_ = debug and debug.getupvalues or getupvalues
do
local sliced110 = getconnections
if sliced110 then
getconnections_ = sliced110
else
getconnections_ = debug and debug.getconnections
end end
end
setupvalue_ = debug and debug.setupvalue or setupvalue
do
local sliced110 = setclipboard or toclipboard
if sliced110 then
writeClipboard = sliced110
else
writeClipboard = syn and syn.write_clipboard
end end
end do
keyboardEnabled = sliced86.KeyboardEnabled
flag18 = sliced86.TouchEnabled and not keyboardEnabled
slicedfn29 = function()
if not flag18 then
return 1
end
local currentCamera = workspace.CurrentCamera
currentCamera = currentCamera and currentCamera.ViewportSize.Y or 600
return math.clamp(currentCamera * 0.88 / 340, 0.5, 1.3)
end
sliced91 = slicedfn29()
do
local tbl23 = {}
if readfile and isfile then
local ok, result = pcall(function()
if isfile("redeemer_settings.txt") then
return readfile("redeemer_settings.txt")
end end)
if ok and type(result) == "string" then
for match in result:gmatch("[^\n]+") do
local match2, sliced110 = match:match("^(%w+)=(.*)$")
if match2 then
tbl23[match2] = sliced110
end end
end end
_G.__RdmCfgBool = function(arg, arg2)
local sliced110 = tbl23[arg]
if sliced110 == "1" then
return true
end
if sliced110 == "0" then
return false
end
return arg2
end
_G.__RdmCfgStr = function(arg, arg2)
local sliced110 = tbl23[arg]
local sliced111 = "string"
return type(sliced110) == sliced111 and sliced110 ~= "" and sliced110 or arg2
end
_G.__RdmCfgSet = function(arg, arg2)
tbl23[arg] = type(arg2) == "boolean" and (arg2 and "1" or "0") or tostring(arg2)
if not writefile then
return
end
local tbl24 = {}
for k, sliced110 in pairs(tbl23) do
tbl24[#tbl24 + 1] = k .. "=" .. tostring(sliced110)
end
table.sort(tbl24)
pcall(writefile, "redeemer_settings.txt", table.concat(tbl24, "\n"))
end end
end do
tbl18 = { listenKey = Enum.KeyCode.F, }
tbl18.uiSize = math.clamp((tonumber(_G.__RdmCfgStr("uiSize", "100")) or 100) / 100, 0.5, 1)
tbl18.uiLock = _G.__RdmCfgBool("uiLock", false)
tbl18.numEnd = _G.__RdmCfgBool("numEnd", false)
tbl18.conns = {}
flag20 = false
autoRedeem = true
autoType = true
slicedn33 = math.clamp(tonumber(_G.__RdmCfgStr("words", "1")) or 1, 1, 4)
listenKey = tbl18.listenKey
g = Enum.KeyCode.G
tbl19 = {}
sliced93 = nil
sliced94 = nil
flag22 = false
autoListen = _G.__RdmCfgBool("autoListen", true)
sliced96 = true
slicedfn30 = nil
slicedfn31 = nil
slicedfn32 = nil
slicedfn33 = function(arg)
if type(arg) ~= "string" then
return tostring(arg)
end
return (arg:gsub("<[^>]->", ""))
end
slicedfn34 = function(arg)
return (arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
end
slicedfn35 = function(arg)
if not writeClipboard then
return false
end
return (pcall(writeClipboard, arg))
end
slicedfn36 = function(arg)
local tbl23 = {}
for match in arg:gmatch("[%w_]+") do
tbl23[#tbl23 + 1] = match
end
return tbl23
end
slicedfn37 = function(arg)
local sliced110 = nil
for match in arg:gmatch("[%w_]+") do
if #match >= 4 and match:match("%a") and (match:match("%u") or match:match("%d")) then
sliced110 = match
end end
if sliced110 then
return sliced110
end
for match in arg:gmatch("[%w_]+") do
if #match >= 4 then
return match
end end
end do
local tbl23 = {
leads = { "use", "using", "redeem", "type", "enter", "claim", "with", "grab", "got", "here is", "heres", "here's", "there is", "theres", "there's", },
articles = { "", "the%s+", "a%s+", "an%s+", "this%s+", "your%s+", "new%s+", },
patterns = { "code%s+is", "codes?%s+are", "code%s+for", "code%s+to%s+use", "code%s*[:%-]", "new%s+code", "free%s+code", "secret%s+code", "working%s+code", "another%s+code", },
}
for _, lead in ipairs(tbl23.leads) do
local str8 = lead:gsub("%s+", "%%s+")
for _, article in ipairs(tbl23.articles) do
tbl23.patterns[#tbl23.patterns + 1] = str8 .. "%s+" .. article .. "code"
end end
tbl23.names = { "sammy" }
local function slicedfn53(arg)
for match, match2 in arg:gmatch("()([%w_]+)") do
if #match2 >= 4 and match2:match("%a") and (match2:match("%u") or match2:match("%d")) then
return arg:sub(match)
end end
end
slicedfn38 = function(arg)
local str8 = arg:lower()
local sliced110 = nil
local sliced111 = nil
local function slicedfn54(arg2, arg3, arg4)
local slicedn35 = 1
while true do
local ok, result, result2 = pcall(string.find, str8, arg2, slicedn35, arg3)
if not (not ok or not result) then
if not sliced110 or result2 > sliced110 then
sliced110 = result2
sliced111 = arg4
end
slicedn35 = result2 + 1
continue
end
break
end end
for _, pattern in ipairs(tbl23.patterns) do
slicedfn54(pattern, false, false)
end
if str8:find("code") then
for _, name in ipairs(tbl23.names) do
local sliced112 = true
slicedfn54(name:lower(), sliced112, true)
end end
if not sliced110 then
return nil
end
local str9 = arg:sub(sliced110 + 1)
local sliced112 = slicedfn53(str9)
if sliced111 then
return sliced112
end
return sliced112 or ""
end end
end end
do
local function slicedfn53(arg)
if not getupvalues_ then
return {}
end
local ok, result = pcall(getupvalues_, arg)
local tbl23 = {}
if ok and result then
for _, sliced110 in pairs(result) do
if typeof(sliced110) == "Instance" and (sliced110:IsA("RemoteEvent") or sliced110:IsA("RemoteFunction") or sliced110:IsA("UnreliableRemoteEvent")) and sliced110.Parent == net then
table.insert(tbl23, sliced110)
end end
end
return tbl23
end
slicedfn39 = function()
local ok, result = pcall(function()
return require(sliced85.Controllers:FindFirstChild("NotificationController", true))
end)
if ok then
local sliced110 = "table"
ok = type(result) == sliced110
end
if ok then
local sliced110 = "function"
ok = type(result.Start) == sliced110
end
if ok then
return slicedfn53(result.Start)[1]
end end
end end
do
local slicedfn53, slicedfn54
do
slicedfn53 = function()
local cached = tbl18.box
if cached and cached.Parent then
return cached
end
local codes = sliced87:FindFirstChild("Codes")
if not codes then
return nil
end
local sliced110 = (codes:FindFirstChild("Codes") or codes):FindFirstChild("Main")
sliced110 = sliced110 and sliced110:FindFirstChild("TextBox")
if sliced110 and sliced110:IsA("TextBox") then
tbl18.box = sliced110
return sliced110
end
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("TextBox") then
tbl18.box = descendant
return descendant
end end
end do
local function slicedfn55()
local codes = sliced87:FindFirstChild("Codes")
if not codes then
return nil
end
local codes2 = codes:FindFirstChild("Codes") or codes
local confirm = (codes2:FindFirstChild("Main") or codes2):FindFirstChild("Confirm")
if confirm and (confirm:IsA("ImageButton") or confirm:IsA("TextButton")) then
return confirm
end
local sliced110 = nil
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
local str8 = descendant.Name:lower()
if str8:find("confirm") or str8:find("submit") or str8:find("redeem") or str8:find("enter") then
return descendant
end
sliced110 = sliced110 or descendant
end end
return sliced110
end
local slicedfn56 = nil
slicedfn56 = function(arg, arg2)
if not (arg and setupvalue_ and getupvalues_) then
return
end
arg2 = arg2 or 1
local ok, result = pcall(getupvalues_, arg)
if ok and type(result) == "table" then
for k, sliced110 in pairs(result) do
local sliced111 = "boolean"
if type(sliced110) == sliced111 then
pcall(setupvalue_, arg, k, false)
else
local sliced112 = "function"
if type(sliced110) == sliced112 and arg2 > 0 then
slicedfn56(sliced110, arg2 - 1)
end end
end end
end
local function slicedfn57(arg, ...)
if not getconnections_ then
return false
end
local ok, result = pcall(getconnections_, arg)
local flag23 = not ok
if not flag23 then
local sliced110 = "table"
flag23 = type(result) ~= sliced110
end
if flag23 or #result == 0 then
return false
end
local sliced110 = table.pack(...)
local sliced111, sliced112, sliced113 = ipairs(result)
local flag24 = false
for _, sliced114 in sliced111, sliced112, sliced113 do
if sliced114.Enabled ~= false then
local function_ = nil
pcall(function()
function_ = sliced114.Function
end)
-- (kick fix) debounce bypass kapatildi
local ok2
if function_ then
ok2 = pcall(task.spawn, function_, table.unpack(sliced110, 1, sliced110.n))
else
ok2 = pcall(function()
sliced114:Fire(table.unpack(sliced110, 1, sliced110.n))
end) end
flag24 = flag24 or ok2
end end
return flag24
end
slicedfn40 = function(text)
if type(text) ~= "string" or text == "" then
return
end
local sliced110 = slicedfn53()
if not sliced110 then
return
end
pcall(function()
if sliced110.Text ~= text then
sliced110.Text = text
end end)
end
slicedfn54 = function(text)
if not getconnections_ then
return false, "no getconnections"
end
local sliced110 = slicedfn53()
if not sliced110 then
return false, "code box not found"
end
pcall(function()
sliced110.Text = text
sliced110.Active = true
sliced110.Selectable = true
end)
local sliced111 = slicedfn55()
local flag23 = false
if sliced111 then
local flag24 = slicedfn57(sliced111.MouseButton1Click)
flag24 = flag24 or false
flag23 = slicedfn57(sliced111.Activated) or flag24
end
if not flag23 then
flag23 = slicedfn57(sliced110.FocusLost, true) or flag23
end
return flag23, flag23 and "submitted" or "no submit control"
end end
end do
local function slicedfn55(text)
local sliced110 = slicedfn53()
if not sliced110 then
return false, "code box not found"
end
if not pcall(function()
sliced110.Text = text
sliced110:CaptureFocus()
end) then
return false, "focus failed"
end
task.wait(0.1)
local ok = pcall(function()
sliced110:ReleaseFocus(true)
end)
return ok, ok and "submitted" or "release failed"
end
slicedfn41 = function(arg)
local sliced110, sliced111 = slicedfn54(arg)
if sliced110 then
return true, sliced111
end
if getconnections_ then
return false, sliced111
end
return slicedfn55(arg)
end end
end end
end
local sliced110
do do
tbl21 = {
bg = Color3.fromRGB(14, 14, 14),
panel = Color3.fromRGB(22, 22, 22),
panel2 = Color3.fromRGB(32, 32, 32),
line = Color3.fromRGB(52, 52, 52),
acc = Color3.fromRGB(235, 235, 235),
acc2 = Color3.fromRGB(150, 150, 150),
accHi = Color3.fromRGB(255, 255, 255),
txt = Color3.fromRGB(240, 240, 240),
sub = Color3.fromRGB(150, 150, 150),
ok = Color3.fromRGB(52, 211, 153),
err = Color3.fromRGB(248, 90, 100),
warn = Color3.fromRGB(251, 191, 36),
input = Color3.fromRGB(10, 10, 10),
dark = Color3.fromRGB(6, 6, 6),
}
gothamMedium = Enum.Font.GothamMedium
gothamBold = Enum.Font.GothamBold
gothamBlack = Enum.Font.GothamBlack
slicedfn42 = function(arg, arg2, parent)
local instance = Instance.new(arg)
local sliced111 = pairs
local tbl23 = arg2 or {}
for k, sliced112 in sliced111(tbl23) do
instance[k] = sliced112
end
if parent then
instance.Parent = parent
end
return instance
end
slicedfn43 = function(arg, arg2)
slicedfn42("UICorner", { CornerRadius = UDim.new(0, arg2 or 8) }, arg)
end
slicedfn44 = function(arg, arg2, arg3, arg4)
return slicedfn42("UIStroke", { Color = arg2 or tbl21.line, Thickness = arg3 or 1, Transparency = arg4 or 0 }, arg)
end
slicedfn45 = function(arg, arg2, arg3, arg4)
sliced109:Create(arg, TweenInfo.new(arg2, arg4 or Enum.EasingStyle.Quad), arg3):Play()
end do
local function slicedfn53(arg, arg2, arg3, arg4)
return slicedfn42("UIGradient", { Color = ColorSequence.new(arg2, arg3), Rotation = arg4 or 90 }, arg)
end
slicedfn46 = function(arg, arg2, arg3, arg4, arg5, arg6)
return slicedfn42("TextLabel", { BackgroundTransparency = 1, Text = arg, Font = arg4 or gothamMedium, TextSize = arg2 or 12, TextColor3 = arg3 or tbl21.txt, TextXAlignment = arg5 or Enum.TextXAlignment.Left, }, arg6)
end
local function slicedfn54(arg, arg2)
local flag23 = nil
local sliced111 = nil
local sliced112 = nil
arg.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local position = input.Position
local position2 = arg2.Position
flag23 = true
sliced111 = position
sliced112 = position2
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
flag23 = false
end end)
end end)
tbl18.conns[#tbl18.conns + 1] = sliced86.InputChanged:Connect(function(input)
if flag23 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local slicedn35 = input.Position - sliced111
arg2.Position = UDim2.new(sliced112.X.Scale, sliced112.X.Offset + slicedn35.X, sliced112.Y.Scale, sliced112.Y.Offset + slicedn35.Y)
end end)
end
slicedfn47 = function(arg, arg2, arg3, arg4)
local sliced111 = slicedfn42("Frame", { Name = arg, Size = UDim2.fromOffset(arg2, arg3), BackgroundColor3 = tbl21.bg, BorderSizePixel = 0, Active = true, ClipsDescendants = true, })
slicedfn43(sliced111, 14)
slicedfn53(sliced111, Color3.fromRGB(16, 19, 32), Color3.fromRGB(8, 9, 14), 90)
slicedfn44(sliced111, tbl21.acc, 1.5, 0.45)
if flag18 then
slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, sliced111)
end
local Frame7 = slicedfn42("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0 }, sliced111)
slicedfn43(Frame7, 14)
slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, }, Frame7)
local ImageLabel = slicedfn42("ImageLabel", { Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 12, 0.5, -12), BackgroundColor3 = tbl21.acc, BorderSizePixel = 0, Image = "", }, Frame7)
slicedfn43(ImageLabel, 12)
slicedfn44(ImageLabel, tbl21.acc, 1.5, 0.2)
local sliced112 = slicedfn46(arg4, 14, tbl21.txt, gothamBlack, Enum.TextXAlignment.Left, Frame7)
sliced112.Size = UDim2.new(1, -80, 1, 0)
sliced112.Position = UDim2.fromOffset(44, 0)
slicedfn54(Frame7, sliced111)
return sliced111, Frame7, ImageLabel, sliced112
end
slicedfn48 = function(arg, arg2)
local TextButton2 = slicedfn42("TextButton", { BackgroundColor3 = tbl21.panel2, Text = arg, Font = gothamBold, TextSize = 12, TextColor3 = tbl21.txt, AutoButtonColor = false, BorderSizePixel = 0, }, arg2)
slicedfn43(TextButton2, 8)
local sliced111 = slicedfn44(TextButton2, tbl21.line, 1, 0.2)
TextButton2.MouseEnter:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.panel })
slicedfn45(sliced111, 0.12, { Color = tbl21.acc, Transparency = 0 })
end)
TextButton2.MouseLeave:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.panel2 })
slicedfn45(sliced111, 0.12, { Color = tbl21.line, Transparency = 0.2 })
end)
return TextButton2
end
slicedfn49 = function(arg, arg2)
local TextButton2 = slicedfn42("TextButton", { BackgroundColor3 = tbl21.acc, Text = arg, Font = gothamBlack, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, BorderSizePixel = 0, }, arg2)
slicedfn43(TextButton2, 8)
slicedfn53(TextButton2, tbl21.acc, tbl21.acc2, 90)
TextButton2.MouseEnter:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.accHi })
end)
TextButton2.MouseLeave:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.acc })
end)
return TextButton2
end end
end do
local hui = gethui and gethui() or sliced87
local traced = hui:FindFirstChild("Traced")
if traced then
traced:Destroy()
end
ScreenGui = slicedfn42("ScreenGui", { Name = "Traced", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 250, }, hui)
end do
local sliced111, sliced112
Main, sliced110, sliced111, sliced112 = slicedfn47("Main", 320, 330, "TRACED")
Main.Position = UDim2.new(1, -344, 0.5, -165)
if flag18 then
Main.Position = UDim2.new(1, -math.floor(320 * sliced91) - 8, 0.5, -math.floor(330 * sliced91 / 2))
end
Main.Parent = ScreenGui
sliced112.Size = UDim2.new(1, -262, 1, 0)
end end
do
Frame = slicedfn42("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(1, -212, 0.5, -4), BackgroundColor3 = tbl21.sub, BorderSizePixel = 0, Visible = false, }, sliced110)
slicedfn43(Frame, 4)
Settings = slicedfn48("Settings", sliced110)
Settings.Size = UDim2.fromOffset(38, 22)
Settings.Position = UDim2.new(1, -71, 0.5, -11)
Settings.TextSize = 8
do
local sliced111 = slicedfn48("", sliced110)
sliced111.Size = UDim2.fromOffset(22, 22)
sliced111.Position = UDim2.new(1, -28, 0.5, -11)
slicedfn43(slicedfn42("Frame", { Size = UDim2.fromOffset(10, 2), Position = UDim2.new(0.5, -5, 0.5, -1), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, sliced111), 1)
local sliced112 = slicedfn42("Frame", { Size = UDim2.fromOffset(2, 10), Position = UDim2.new(0.5, -1, 0.5, -5), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, Visible = false, }, sliced111)
slicedfn43(sliced112, 1)
visible = false
sliced111.MouseButton1Click:Connect(function()
visible = not visible
sliced112.Visible = visible
slicedfn45(Main, 0.25, { Size = UDim2.fromOffset(320, 330) })
end) end
end end
Frame6 = slicedfn42("Frame", { Name = "OldContent", Size = UDim2.new(1, -20, 1, -54), Position = UDim2.fromOffset(10, 48), BackgroundTransparency = 1, }, Main)
slicedfn42("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, }, Frame6)
do
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 1, }, Frame6)
slicedfn43(Frame7, 9)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local Frame8 = slicedfn42("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, 12, 0.5, -4), BackgroundColor3 = tbl21.sub, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame8, 4)
sliced99 = slicedfn46("starting...", 12, tbl21.txt, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced99.Size = UDim2.new(1, -32, 1, 0)
sliced99.Position = UDim2.fromOffset(28, 0)
sliced99.TextTruncate = Enum.TextTruncate.AtEnd
slicedfn50 = function(text, arg)
sliced99.Text = text
local ok = arg == "ok" and tbl21.ok or arg == "err" and tbl21.err or arg == "busy" and tbl21.acc or arg == "wait" and tbl21.warn or tbl21.txt
sliced99.TextColor3 = ok
Frame8.BackgroundColor3 = ok
end end
end do
do do
do
local sliced109 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 2, }, Frame6)
slicedfn43(sliced109, 9)
slicedfn44(sliced109, tbl21.line, 1, 0.3)
local sliced110 = slicedfn46("CODE", 9, tbl21.acc, gothamBlack, Enum.TextXAlignment.Left, sliced109)
sliced110.Size = UDim2.new(1, -16, 0, 11)
sliced110.Position = UDim2.fromOffset(11, 5)
TextBox = slicedfn42("TextBox", { Size = UDim2.new(1, -18, 0, 26), Position = UDim2.fromOffset(9, 18), BackgroundColor3 = tbl21.input, Text = "", PlaceholderText = "type or snipe a code...", PlaceholderColor3 = tbl21.sub, Font = gothamBlack, TextSize = 14, TextColor3 = tbl21.txt, ClearTextOnFocus = false, BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left, }, sliced109)
end do
slicedfn43(TextBox, 7)
do
local sliced109 = slicedfn44(TextBox, tbl21.line, 1.2, 0.25)
slicedfn42("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), }, TextBox)
TextBox.Focused:Connect(function()
slicedfn45(sliced109, 0.12, { Color = tbl21.acc, Transparency = 0 })
end)
TextBox.FocusLost:Connect(function()
slicedfn45(sliced109, 0.12, { Color = tbl21.line, Transparency = 0.25 })
end) end
end do
end end
do
local slicedfn53
do
slicedfn51 = function(arg, arg2, arg3, arg4, arg5)
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = arg2, }, arg)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local sliced109 = slicedfn46(arg3, 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced109.Size = UDim2.new(1, -56, 1, 0)
sliced109.Position = UDim2.fromOffset(12, 0)
sliced109.TextTruncate = Enum.TextTruncate.AtEnd
local Frame8 = slicedfn42("Frame", { Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -44, 0.5, -9), BackgroundColor3 = tbl21.line, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame8, 9)
local Frame9 = slicedfn42("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, Frame8)
slicedfn43(Frame9, 7)
local sliced110 = slicedfn42("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, Frame7)
local flag23 = arg4
local function slicedfn54()
slicedfn45(Frame8, 0.16, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.line })
slicedfn45(Frame9, 0.16, { Position = UDim2.new(0, flag23 and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(sliced109, 0.16, { TextColor3 = flag23 and tbl21.txt or tbl21.sub })
end
slicedfn54()
sliced110.MouseButton1Click:Connect(function()
flag23 = not flag23
slicedfn54()
if arg5 then
arg5(flag23)
end end)
return Frame7
end
slicedfn53 = function(arg, arg2, arg3, arg4)
return slicedfn51(Frame6, arg, arg2, arg3, arg4)
end do
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 4, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
listen = slicedfn46("LISTEN", 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
listen.Size = UDim2.new(1, -56, 1, 0)
listen.Position = UDim2.fromOffset(12, 0)
Frame2 = slicedfn42("Frame", { Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -44, 0.5, -9), BackgroundColor3 = tbl21.line, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame2, 9)
Frame3 = slicedfn42("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, Frame2)
slicedfn43(Frame3, 7)
TextButton = slicedfn42("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", }, Frame7)
end end
slicedfn53(7, "AUTO REDEEM", autoRedeem, function(arg)
autoRedeem = arg
_G.__RdmCfgSet("autoRedeem", arg)
end)
slicedfn53(8, "AUTO TYPE", autoType, function(arg)
autoType = arg
_G.__RdmCfgSet("autoType", arg)
end)
end do
local function slicedfn53(arg, arg2, arg3, arg4, arg5)
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = arg, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local sliced109 = slicedfn46(arg2, 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced109.Size = UDim2.fromOffset(56, 31)
sliced109.Position = UDim2.fromOffset(11, 0)
local sliced110 = slicedfn42("Frame", { Size = UDim2.fromOffset(168, 23), Position = UDim2.new(1, -177, 0.5, -11.5), BackgroundColor3 = tbl21.input, BorderSizePixel = 0, }, Frame7)
slicedfn43(sliced110, 7)
local tbl23 = {}
local function slicedfn54(arg6)
for k, sliced111 in pairs(tbl23) do
local flag23 = k == arg6
slicedfn45(sliced111, 0.12, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.input })
sliced111.TextColor3 = flag23 and Color3.fromRGB(255, 255, 255) or tbl21.sub
end
if arg5 then
arg5(arg6)
end end
for i, sliced111 in ipairs(arg3) do
local flag23 = type(sliced111) == "table" and sliced111[1] or sliced111
local flag24 = type(sliced111) == "table" and sliced111[2] or sliced111
local TextButton2 = slicedfn42("TextButton", { Size = UDim2.new(1 / #arg3, -2, 1, -2), Position = UDim2.new((i - 1) / #arg3, 1, 0, 1), BackgroundColor3 = tbl21.input, Text = flag24, Font = gothamBold, TextSize = flag24:find("\n") and 8 or 10, TextColor3 = tbl21.sub, AutoButtonColor = false, BorderSizePixel = 0, }, sliced110)
slicedfn43(TextButton2, 6)
tbl23[flag23] = TextButton2
TextButton2.MouseButton1Click:Connect(function()
slicedfn54(flag23)
end) end
slicedfn54(arg4)
return Frame7, slicedfn54
end
words = slicedfn53(11, "WORDS", { "1", "2", "3", "4" }, tostring(slicedn33), function(arg)
slicedn33 = tonumber(arg) or 1
_G.__RdmCfgSet("words", slicedn33)
tbl19 = {}
if flag20 then
slicedfn50(("listening... 0/%s"):format(tbl18.numEnd and "#" or tostring(slicedn33)), "wait")
end end)
end
end do
do do
end end
end end
end do
local Settings2
do do
end do
local sliced109
Settings2, sliced109 = slicedfn47("Settings", 300, flag18 and 316 or 280, "SETTINGS")
Settings2.Visible = false
Settings2.Parent = ScreenGui
local sliced110 = slicedfn48("X", sliced109)
sliced110.Size = UDim2.fromOffset(22, 22)
sliced110.Position = UDim2.new(1, -28, 0.5, -11)
sliced110.TextSize = 12
sliced110.MouseButton1Click:Connect(function()
Settings2.Visible = false
end) end
end
local Frame6
do
Frame6 = slicedfn42("Frame", { Size = UDim2.new(1, -20, 1, -60), Position = UDim2.fromOffset(10, 50), BackgroundTransparency = 1, BorderSizePixel = 0, }, Settings2)
slicedfn42("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, }, Frame6)
slicedfn51(Frame6, 1, "AUTO LISTEN", autoListen, function(arg)
autoListen = arg
_G.__RdmCfgSet("autoListen", arg)
end)
end
do
local Frame7
do
Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 6, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
do
local autoBuy = slicedfn46("AUTO BUY", 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
autoBuy.Size = UDim2.new(1, -70, 1, 0)
autoBuy.Position = UDim2.fromOffset(12, 0)
end end
local open = slicedfn48("OPEN", Frame7)
open.Size = UDim2.fromOffset(52, 22)
open.Position = UDim2.new(1, -60, 0.5, -11)
open.TextSize = 10
open.MouseButton1Click:Connect(function()
Settings2.Visible = false
if slicedfn31 then
slicedfn31()
end end)
end do
local function slicedfn54()
if flag18 then
Settings2.Position = UDim2.new(0.5, -math.floor(Settings2.AbsoluteSize.X / 2), 0.5, -math.floor(Settings2.AbsoluteSize.Y / 2))
else
local position = Main.Position
Settings2.Position = UDim2.new(position.X.Scale, position.X.Offset - Settings2.AbsoluteSize.X - 10, position.Y.Scale, position.Y.Offset)
end
Settings2.Visible = true
end
sliced108 = slicedfn54
Settings.MouseButton1Click:Connect(function()
if not Settings2.Visible then
slicedfn54()
return
end
Settings2.Visible = false
end) end
end
end
local slicedfn52, slicedfn53, tbl22
slicedfn53 = function() end
local slicedfn54
do do
local anchorOn = false
local function applyAnchor()
local character = sliced89.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
if root then
pcall(function()
root.Anchored = anchorOn
if anchorOn then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end end)
end end
_G.__TX_anchor = function(on)
anchorOn = on and true or false
applyAnchor()
end
sliced89.CharacterAdded:Connect(function()
task.wait(1)
if anchorOn then
applyAnchor()
end end)
end do
do
local active = false
local conn = nil
local prompts = {}
local function setAutoBuy(on)
active = on and true or false
if conn then
pcall(function()
conn:Disconnect()
end)
conn = nil
end
if active then
prompts = {}
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("ProximityPrompt") then
prompts[d] = true
end end
local added = workspace.DescendantAdded:Connect(function(d)
if active and d:IsA("ProximityPrompt") then
prompts[d] = true
end end)
local stepped = sliced88.Stepped:Connect(function()
for prompt in pairs(prompts) do
if prompt.Parent then
prompt.HoldDuration = 0
prompt:InputHoldBegin()
prompt:InputHoldEnd()
else
prompts[prompt] = nil
end end
end)
conn = {
Disconnect = function()
added:Disconnect()
stepped:Disconnect()
end,
}
end
end
_G.__TX_autoBuy = setAutoBuy
slicedfn32 = function()
setAutoBuy(false)
end
end
end do
local str8, slicedn35
do
str8 = ""
slicedn35 = 0
do
local function slicedfn55(descendant)
task.defer(function()
if not descendant.Parent then
return
end
local descendants = descendant:IsA("TextLabel") and { descendant } or descendant:GetDescendants()
for _, descendant2 in ipairs(descendants) do
if descendant2:IsA("TextLabel") and descendant2.Text ~= "" then
local str9 = slicedfn33(descendant2.Text):lower()
local now2 = os.clock()
str8 = str9
slicedn35 = now2
return
end end
end) end
local function slicedfn56(arg)
if not arg then
return
end
arg.DescendantAdded:Connect(slicedfn55)
for _, descendant in ipairs(arg:GetDescendants()) do
if descendant:IsA("TextLabel") then
descendant:GetPropertyChangedSignal("Text"):Connect(function()
if descendant.Text ~= "" then
local str9 = slicedfn33(descendant.Text):lower()
local now2 = os.clock()
str8 = str9
slicedn35 = now2
end end)
end end
end
slicedfn56(sliced87:FindFirstChild("Notification"))
slicedfn56(sliced87:FindFirstChild("Notifications"))
slicedfn56(sliced87:FindFirstChild("Announcement"))
end end
do
local tbl23 = { "base is full", "sold out", "out of stock", "already redeemed", "already used", "code redeemed", "you have already", }
slicedfn54 = function(arg)
if slicedn35 <= (arg or 0) then
return nil
end
if os.clock() - slicedn35 > 3 then
return nil
end
for _, sliced109 in ipairs(tbl23) do
if str8:find(sliced109, 1, true) then
return sliced109
end end
end end
end end
local slicedfn55, slicedfn56, slicedfn57, slicedfn58, slicedfn59, slicedfn60, slicedfn61, slicedfn62, slicedfn63, slicedfn64
do do
slicedfn55 = function(arg, arg2)
local sliced109 = slicedfn34(arg)
if sliced109 == "" then
slicedfn50("nothing to redeem", "err")
return false, false
end
local now = os.clock()
if tbl18.lastCode == sliced109 and (tbl18.busy or now - (tbl18.lastAt or -100) < 3) then
if not arg2 then
slicedfn50("already sending - wait a moment", "wait")
end
return false, false
end
-- (kick fix) hiz siniri: 1 saniyede en fazla MAX_PER_SEC gonderim
do
local MAX_PER_SEC = 3
local q = tbl18.sendLog or {}
tbl18.sendLog = q
local n = os.clock()
while #q > 0 and n - q[1] > 1 do
table.remove(q, 1)
end
if #q >= MAX_PER_SEC then
local w = 1 - (n - q[1])
if w > 0 then
task.wait(w)
end
n = os.clock()
while #q > 0 and n - q[1] > 1 do
table.remove(q, 1)
end
end
q[#q + 1] = os.clock()
end
tbl18.busy = true
tbl18.lastCode = sliced109
tbl18.lastAt = now
arg2 = arg2 and arg2 .. " " or ""
local okc, sliced110, sliced111 = pcall(slicedfn41, sliced109)
tbl18.busy = false
local tms = tbl18.t0 and (" (" .. math.floor((os.clock() - tbl18.t0) * 1000) .. " ms)") or ""
if not okc then
sliced110, sliced111 = false, nil
end
local flag23 = sliced110 and type(sliced111) == "table"
if flag23 and (sliced111.success or sliced111.Success) and true then
tbl18.lastAt = os.clock() + 27
slicedfn50(("Code claimed: %s%s"):format(sliced109, tms), "ok")
elseif flag23 then
slicedfn50(("%srejected: %s"):format(arg2, sliced109), "err")
elseif sliced110 then
slicedfn50(("%ssent: %s%s"):format(arg2, sliced109, tms), "busy")
else
slicedfn50(("%sfailed to send: %s"):format(arg2, sliced109), "err")
end
return sliced110, flag23
end
slicedfn52 = function(text)
TextBox.Text = text
slicedfn55(text)
end do
TextBox.FocusLost:Connect(function(enterPressed)
if enterPressed then
slicedfn55(TextBox.Text)
end end)
slicedfn57 = function(text)
sliced93 = text
TextBox.Text = text
end
slicedfn59 = function()
if not keyboardEnabled then
return "idle - tap LISTEN to start"
end
return listenKey and "idle - press " .. listenKey.Name .. " to listen" or "idle - no listen key bound"
end
slicedfn60 = function(arg, quiet)
flag20 = arg
slicedfn45(Frame2, 0.16, { BackgroundColor3 = arg and tbl21.acc or tbl21.line })
slicedfn45(Frame3, 0.16, { Position = UDim2.new(0, arg and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(listen, 0.16, { TextColor3 = arg and tbl21.txt or tbl21.sub })
if arg then
tbl19 = {}
slicedfn50(("listening... 0/%s"):format(tbl18.numEnd and "#" or tostring(slicedn33)), "wait")
else
if not quiet then
slicedfn50(slicedfn59(), "idle")
end
end end
end end
do
slicedfn61 = function(arg)
tbl18.cool = os.clock() + 0.4
if autoType then
slicedfn57(arg)
end
if autoRedeem then
slicedfn55(arg, "[FULL]")
else
slicedfn50("captured: " .. arg .. " (auto-redeem off)", "ok")
end end
slicedfn63 = function()
if flag20 then
slicedfn60(false)
else
slicedfn60(true)
end end
end
TextButton.MouseButton1Click:Connect(slicedfn63)
TextBox:GetPropertyChangedSignal("Text"):Connect(function()
if flag20 and TextBox.Text ~= sliced93 then
tbl19 = {}
end end)
tbl18.positions = { Top = true, Bottom = true, Center = true, Middle = true, Left = true, Right = true, TopRight = true, TopLeft = true, BottomRight = true, BottomLeft = true, }
do
local function slicedfn65(arg)
return slicedfn33(tostring(arg or "")):lower():gsub("[^%w]", "")
end
local tbl23 = {
phrases = {
"code is",
"use code",
"font color",
"fontcolour",
"fontcolor",
"font colour",
"sammy has activated bubblegum machine",
"sammy activated 2x luck",
"sammy activated 6x luck",
"sammy activated 8x luck",
"sammy activated 10x luck",
"sammy activated 12x luck",
"sammy activated 15x luck",
"sammy activated 20x luck",
"sammy activated 25x luck",
"sammy activated 30x luck",
"sammy activated 35x luck",
"sammy activated",
"coins shop",
"brainrot trader",
"robux shop",
"robuxshop",
"spin wheel",
"spinwheel",
"trade plaza",
"tradeplaza",
"event has started",
"eventhasstarted",
"allowfriends",
"setcreatorid",
"to buy this",
"tobuythis",
"your base is already locked",
"your base is full",
"request failed",
"you locked your base for",
"you got a free spin",
"broke into your base",
"someone is stealing",
"trade has been completed",
"tradehasbeencompleted",
"event has been activated",
"has been activated",
"has activated",
"base is already locked",
"you locked your base",
"you have locked your base",
"locked your base",
"brainrot express has arrived",
"brainrot express has arrv",
"brainrot express leaving in",
},
prefixes = { "sammy:", "spydersammy:" },
compact = {},
}
local tbl24 = {}
for _, phrase in ipairs(tbl23.phrases) do
local sliced109 = slicedfn65(phrase)
if sliced109 ~= "" and not tbl24[sliced109] then
tbl24[sliced109] = true
tbl23.compact[#tbl23.compact + 1] = { phrase = phrase, compact = sliced109 }
end end
slicedfn64 = function(arg)
if not sliced96 or not flag20 then
return false
end
local str8 = slicedfn33(tostring(arg or "")):lower()
local str9 = str8:gsub("%s+", "")
for _, prefixe in ipairs(tbl23.prefixes) do
if str9:find(prefixe, 1, true) then
return true, prefixe
end end
local sliced109 = slicedfn65(str8)
for _, sliced110 in ipairs(tbl23.compact) do
if sliced109:find(sliced110.compact, 1, true) then
return true, sliced110.phrase
end end
return false
end end
end do
do
local function slicedfn65(...)
local sliced109 = table.pack(...)
if sliced109.n == 0 or typeof(sliced109[1]) ~= "string" then
return false
end
if sliced96 then
return sliced109[4] == "Top"
end
for i = 2, sliced109.n do
local sliced110 = sliced109[i]
if typeof(sliced110) == "string" and (sliced110:find("Sounds%.") or sliced110:find("rbxassetid") or tbl18.positions[sliced110]) then
return true
end end
return false
end
slicedfn30 = function(...)
local sliced109 = table.pack(...)
if not slicedfn65(...) then
return
end
local sliced110 = slicedfn33(tostring(sliced109[1] or ""))
if sliced110 ~= "" then
if slicedfn64(sliced110) then
return
end
local nowm = os.clock()
if tbl18.lastMsg == sliced110 and nowm - (tbl18.lastMsgAt or -100) < 0.5 then
return
end
tbl18.lastMsg = sliced110
tbl18.lastMsgAt = nowm
local sliced111 = slicedfn37(sliced110)
local sliced112
if autoListen and not flag20 and os.clock() >= (tbl18.cool or 0) then
sliced112 = slicedfn38(sliced110)
if sliced112 then
slicedfn60(true)
if sliced112 == "" then
slicedfn50("trigger heard - waiting for the code...", "busy")
slicedfn53(sliced110, sliced111)
return
end else
sliced112 = sliced110
end else
sliced112 = sliced110
end
if flag20 then
for _, sliced113 in ipairs(slicedfn36(sliced112)) do
tbl19[#tbl19 + 1] = sliced113
end
local sliced113 = slicedn33
if tbl18.numEnd then
sliced113 = math.min(#tbl19, 8) < 8 and 99 or 8
for i = 2, #tbl19 do if tbl19[i]:match("^%d+$") then sliced113 = i break end end
end
local tbl23 = {}
for i = 1, math.min(#tbl19, sliced113) do
tbl23[i] = tbl19[i]
end
local str8 = table.concat(tbl23)
if sliced113 <= #tbl19 then
tbl19 = {}
flag20 = false
slicedfn61(str8)
slicedfn60(false, true)
sliced111 = str8
else
slicedfn57(str8)
slicedfn40(str8)
slicedfn50(tbl18.numEnd and ("listening... %d parts, waiting for number"):format(#tbl19) or ("listening... %d/%d"):format(#tbl19, sliced113), "wait")
end
end
slicedfn53(sliced110, sliced111)
return
end end
end end
if getgenv and getgenv().StopTraced then
pcall(getgenv().StopTraced)
end do
local tbl23 = {}
local sliced109 = nil
local slicedn35 = 0
local function slicedfn65(...)
if typeof((...)) ~= "string" then
return
end
if sliced96 and select(4, ...) ~= "Top" then
return
end
tbl18.t0 = os.clock()
local sliced110 = table.pack(...)
local str8 = tostring(...)
local now2 = os.clock()
if str8 == sliced109 and now2 - slicedn35 < 0.25 then
return
end
sliced109 = str8
slicedn35 = now2
pcall(slicedfn30, table.unpack(sliced110, 1, sliced110.n))
end
sliced94 = slicedfn39()
if sliced94 then
Frame.BackgroundColor3 = tbl21.ok
tbl23[#tbl23 + 1] = sliced94.OnClientEvent:Connect(slicedfn65)
else do
local slicedn36 = 0
for _, child in ipairs(net:GetChildren()) do
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
slicedn36 += 1
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(slicedfn65)
if not (slicedn36 >= 400) then
continue
end else
continue
end
break
end
tbl23[#tbl23 + 1] = net.ChildAdded:Connect(function(child)
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(slicedfn65)
end end)
flag22 = slicedn36 > 0
end
local warn_ = flag22 and tbl21.warn or tbl21.err
Frame.BackgroundColor3 = warn_
end
if flag18 then
local currentCamera = workspace.CurrentCamera
local function refit()
sliced91 = slicedfn29()
local eff = sliced91 * (tbl18.uiSize or 1)
for _, descendant in ipairs(ScreenGui:GetDescendants()) do
if descendant:IsA("UIScale") and descendant.Name == "WinScale" then
descendant.Scale = eff
end end
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(0, 0)
local ap, asz = Main.AbsolutePosition, Main.AbsoluteSize
local offscreen = vp.X > 0 and (ap.X + asz.X < 40 or ap.Y + asz.Y < 40 or ap.X > vp.X - 40 or ap.Y > vp.Y - 40)
if not tbl18.placed or offscreen then
tbl18.placed = true
Main.Position = UDim2.new(1, -math.floor(320 * eff) - 8, 0.5, -math.floor(388 * eff / 2))
end
end
if currentCamera then
tbl18.conns[#tbl18.conns + 1] = currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end
tbl18.refit = refit
refit()
end
tbl18.conns[#tbl18.conns + 1] = sliced86.InputBegan:Connect(function(input, gameProcessed)
local userInputType = input.UserInputType
if not (userInputType == Enum.UserInputType.Keyboard or userInputType == Enum.UserInputType.Gamepad1) then
return
end
if gameProcessed then
return
end
if listenKey and input.KeyCode == listenKey then
slicedfn63()
end
if g and input.KeyCode == g then
slicedfn55(TextBox.Text)
end end)
if getgenv then
getgenv().TracedAnnounce = function(...)
slicedfn30(...)
end
getgenv().TracedStatus = function()
return sliced99.Text
end
getgenv().StopTraced = function()
flag20 = false
if slicedfn32 then
pcall(slicedfn32)
end
for _, sliced110 in ipairs(tbl23) do
pcall(function()
sliced110:Disconnect()
end) end
tbl23 = {}
for _, c in ipairs(tbl18.conns) do
pcall(function()
c:Disconnect()
end) end
tbl18.conns = {}
if ScreenGui then
ScreenGui:Destroy()
end end
end end
;(function()
local BG_IMAGE = ""
local BG_B64 = [==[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]==]
local WW, WH = 320, 388
local WHITE = Color3.fromRGB(255, 255, 255)
local BLACK = Color3.fromRGB(0, 0, 0)
local BG = Color3.fromRGB(21, 21, 21)
local bgAsset = nil
local function b64decode(data)
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, 64 do
map[chars:sub(i, i)] = i - 1
end
data = data:gsub("[^%w%+/=]", "")
local out = {}
for i = 1, #data, 4 do
local a = map[data:sub(i, i)] or 0
local b = map[data:sub(i + 1, i + 1)] or 0
local c1 = data:sub(i + 2, i + 2)
local d1 = data:sub(i + 3, i + 3)
local c = map[c1] or 0
local d = map[d1] or 0
local n = a * 262144 + b * 4096 + c * 64 + d
local b1 = math.floor(n / 65536)
local b2 = math.floor(n / 256) % 256
local b3 = n % 256
if c1 == "=" then
out[#out + 1] = string.char(b1)
elseif d1 == "=" then
out[#out + 1] = string.char(b1, b2)
else
out[#out + 1] = string.char(b1, b2, b3)
end end
return table.concat(out)
end
local function getBgAsset()
if bgAsset ~= nil then
return bgAsset
end
bgAsset = false
if BG_IMAGE ~= "" then
bgAsset = BG_IMAGE
return bgAsset
end
local ok, result = pcall(function()
if not (writefile and getcustomasset) then
return nil
end
writefile("traced_bg.jpg", b64decode(BG_B64))
return getcustomasset("traced_bg.jpg")
end)
if ok and result then
bgAsset = result
end
return bgAsset
end
local ICON_B64 = [==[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]==]
local iconAsset = nil
local function getIconAsset()
if iconAsset ~= nil then
return iconAsset
end
iconAsset = false
local ok, result = pcall(function()
if not (writefile and getcustomasset) then
return nil
end
writefile("traced_icon.jpg", b64decode(ICON_B64))
return getcustomasset("traced_icon.jpg")
end)
if ok and result then
iconAsset = result
end
return iconAsset
end
local function mkBg(parent)
local bg = slicedfn42("Frame", { Name = "Bg", Size = UDim2.fromScale(1, 1), BackgroundColor3 = BG, BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = 0, }, parent)
slicedfn43(bg, 18)
local asset = getBgAsset()
if asset then
local img = slicedfn42("ImageLabel", { Name = "BgImage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset, ScaleType = Enum.ScaleType.Crop, ZIndex = 0, }, bg)
slicedfn43(img, 18)
end
return bg
end
local function drag(handle, target)
local dragging = false
local startPos, startUi
handle.InputBegan:Connect(function(input)
if tbl18.uiLock then
return
end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
startPos = input.Position
startUi = target.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end end)
end end)
tbl18.conns[#tbl18.conns + 1] = sliced86.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local d = input.Position - startPos
local us = target:FindFirstChild("WinScale")
local sc = us and us.Scale or 1
if sc <= 0 then
sc = 1
end
d = d / sc
target.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
end end)
end
local pills = {}
local function skinCard(row, w, h, x, y, parent)
row.Parent = parent
row.Size = UDim2.fromOffset(w, h)
row.Position = UDim2.fromOffset(x, y)
row.BackgroundColor3 = WHITE
row.BackgroundTransparency = 0.92
for _, c in ipairs(row:GetChildren()) do
if c:IsA("UICorner") then
c.CornerRadius = UDim.new(0, 12)
elseif c:IsA("UIStroke") then
c.Color = WHITE
c.Transparency = 0.92
end end
end
local function skinLabel(lbl, text)
lbl.Text = text
lbl.Font = gothamBold
lbl.TextSize = 12
lbl.Size = UDim2.new(1, -80, 1, 0)
lbl.Position = UDim2.fromOffset(12, 0)
end
local function addPill(row, track)
local knob = track:FindFirstChildWhichIsA("Frame")
track.Visible = false
local pill = slicedfn42("TextLabel", { Size = UDim2.fromOffset(44, 24), Position = UDim2.new(1, -54, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = "OFF", Font = gothamBold, TextSize = 11, TextColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2, }, row)
slicedfn43(pill, 8)
pills[#pills + 1] = function()
local on = knob ~= nil and knob.Position.X.Offset > 10
pill.Text = on and "ON" or "OFF"
pill.BackgroundColor3 = on and Color3.fromRGB(242, 242, 242) or BLACK
pill.BackgroundTransparency = on and 0 or 0.4
pill.TextColor3 = on and Color3.fromRGB(17, 17, 17) or WHITE
end end
local statusRow = sliced99.Parent
local codeCard = TextBox.Parent
local listenRow = listen.Parent
Main.BackgroundColor3 = BG
Main.Size = UDim2.fromOffset(WW, WH)
local g1 = Main:FindFirstChildOfClass("UIGradient")
if g1 then
g1:Destroy()
end
local st1 = Main:FindFirstChildOfClass("UIStroke")
if st1 then
st1.Color = Color3.fromRGB(70, 70, 70)
st1.Transparency = 0.2
end
local cr1 = Main:FindFirstChildOfClass("UICorner")
if cr1 then
cr1.CornerRadius = UDim.new(0, 18)
end
local bgMain = mkBg(Main)
local pageMain = slicedfn42("Frame", { Name = "PageMain", Position = UDim2.fromOffset(0, 30), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, Main)
local pageSet = slicedfn42("Frame", { Name = "PageSettings", Position = UDim2.fromOffset(0, 30), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, Main)
skinCard(statusRow, 292, 34, 14, 60, pageMain)
statusRow.BackgroundColor3 = BLACK
statusRow.BackgroundTransparency = 0.5
for _, c in ipairs(statusRow:GetChildren()) do
if c:IsA("UIStroke") then
c.Transparency = 1
elseif c:IsA("UICorner") then
c.CornerRadius = UDim.new(0, 10)
elseif c:IsA("Frame") then
c.Visible = false
end end
sliced99.Size = UDim2.new(1, -20, 1, 0)
sliced99.Position = UDim2.fromOffset(10, 0)
sliced99.TextXAlignment = Enum.TextXAlignment.Center
sliced99.TextSize = 13
skinCard(codeCard, 292, 78, 14, 106, pageMain)
for _, c in ipairs(codeCard:GetChildren()) do
if c:IsA("TextLabel") then
c.TextColor3 = WHITE
c.Position = UDim2.fromOffset(12, 5)
end end
TextBox.PlaceholderText = ""
TextBox.TextEditable = false
TextBox.ClearTextOnFocus = false
TextBox.Size = UDim2.new(1, -20, 0, 40)
TextBox.Position = UDim2.fromOffset(10, 28)
TextBox.BackgroundColor3 = BLACK
TextBox.BackgroundTransparency = 0.4
skinCard(listenRow, 292, 44, 14, 196, pageMain)
skinLabel(listen, "Listen")
addPill(listenRow, Frame2)
local helper = slicedfn42("Frame", { Name = "Helper", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(320, 176), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ClipsDescendants = true, Active = true, }, ScreenGui)
slicedfn43(helper, 18)
slicedfn44(helper, Color3.fromRGB(70, 70, 70), 1.5, 0.2)
if flag18 then
slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, helper)
end
local bgHelper = mkBg(helper)
local hbar = slicedfn42("Frame", { Size = UDim2.fromOffset(292, 34), Position = UDim2.fromOffset(14, 14), BackgroundColor3 = BLACK, BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true, ZIndex = 3, }, helper)
slicedfn43(hbar, 17)
local htitle = slicedfn46("HELPER", 12, WHITE, gothamBold, Enum.TextXAlignment.Center, hbar)
htitle.Size = UDim2.fromScale(1, 1)
htitle.ZIndex = 4
local function helperRow(y, text, cb, key)
local saved = _G.__RdmCfgBool(key, false)
local row = slicedfn51(helper, 1, text, saved, function(on)
_G.__RdmCfgSet(key, on)
cb(on)
end)
if saved then
task.delay(2, function()
pcall(cb, true)
end) end
skinCard(row, 292, 44, 14, y, helper)
skinLabel(row:FindFirstChildWhichIsA("TextLabel"), text)
addPill(row, row:FindFirstChildWhichIsA("Frame"))
return row
end
helperRow(60, "Auto buy", function(on)
if _G.__TX_autoBuy then
pcall(_G.__TX_autoBuy, on)
end
end, "txAutoBuy")
helperRow(112, "Anchor", function(on)
if _G.__TX_anchor then
pcall(_G.__TX_anchor, on)
end
end, "txAnchor")
drag(hbar, helper)
drag(bgHelper, helper)
local hrow = slicedfn51(pageSet, 2, "Helper", false, function(on)
helper.Visible = on
end)
skinCard(hrow, 292, 44, 14, 60, pageSet)
skinLabel(hrow:FindFirstChildWhichIsA("TextLabel"), "Helper")
addPill(hrow, hrow:FindFirstChildWhichIsA("Frame"))
local wordsRow = slicedfn42("Frame", { Name = "WordsRow", Size = UDim2.fromOffset(292, 44), Position = UDim2.fromOffset(14, 248), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, }, pageMain)
slicedfn43(wordsRow, 12)
slicedfn44(wordsRow, WHITE, 1, 0.92)
local wordsLbl = slicedfn46("Words", 12, WHITE, gothamBold, Enum.TextXAlignment.Left, wordsRow)
wordsLbl.Size = UDim2.new(1, -130, 1, 0)
wordsLbl.Position = UDim2.fromOffset(12, 0)
local function wordsBtn(text, x)
local b = slicedfn42("TextButton", { Size = UDim2.fromOffset(28, 24), Position = UDim2.new(0, x, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = text, Font = gothamBold, TextSize = 15, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2, }, wordsRow)
slicedfn43(b, 8)
return b
end
local wMinus = wordsBtn("-", 190)
local wCount = slicedfn42("TextLabel", { Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 224, 0.5, -12), BackgroundTransparency = 1, Text = "1", Font = gothamBold, TextSize = 14, TextColor3 = WHITE, ZIndex = 2, }, wordsRow)
local wPlus = wordsBtn("+", 254)
local function setWords(n)
n = math.clamp(tonumber(n) or 1, 1, 4)
slicedn33 = n
_G.__RdmCfgSet("words", n)
tbl19 = {}
wCount.Text = tostring(n)
wMinus.TextTransparency = n <= 1 and 0.6 or 0
wPlus.TextTransparency = n >= 4 and 0.6 or 0
if flag20 then
slicedfn50(("listening... 0/%s"):format(tbl18.numEnd and "#" or tostring(n)), "wait")
end end
wMinus.MouseButton1Click:Connect(function()
if slicedn33 > 1 then
setWords(slicedn33 - 1)
end end)
wPlus.MouseButton1Click:Connect(function()
if slicedn33 < 4 then
setWords(slicedn33 + 1)
end end)
wCount.Text = tostring(math.clamp(slicedn33 or 1, 1, 4))
wMinus.TextTransparency = slicedn33 <= 1 and 0.6 or 0
wPlus.TextTransparency = slicedn33 >= 4 and 0.6 or 0
do
local numRow = slicedfn51(pageMain, 5, "Number End", tbl18.numEnd, function(on)
tbl18.numEnd = on _G.__RdmCfgSet("numEnd", on) tbl19 = {}
end)
skinCard(numRow, 292, 44, 14, 300, pageMain)
skinLabel(numRow:FindFirstChildWhichIsA("TextLabel"), "Number End")
addPill(numRow, numRow:FindFirstChildWhichIsA("Frame"))
end
do
local lockRow = slicedfn51(pageSet, 3, "UI Lock", tbl18.uiLock, function(on)
tbl18.uiLock = on
_G.__RdmCfgSet("uiLock", on)
end)
skinCard(lockRow, 292, 44, 14, 60, pageSet)
skinLabel(lockRow:FindFirstChildWhichIsA("TextLabel"), "UI Lock")
addPill(lockRow, lockRow:FindFirstChildWhichIsA("Frame"))
end
do
for _, f in ipairs({ Main, helper }) do
if not f:FindFirstChild("WinScale") then
slicedfn42("UIScale", { Name = "WinScale", Scale = 1 }, f)
end end
local sizeRow = slicedfn42("Frame", { Name = "SizeRow", Size = UDim2.fromOffset(292, 44), Position = UDim2.fromOffset(14, 112), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, }, pageSet)
slicedfn43(sizeRow, 12)
slicedfn44(sizeRow, WHITE, 1, 0.92)
local sizeLbl = slicedfn46("UI Size", 12, WHITE, gothamBold, Enum.TextXAlignment.Left, sizeRow)
sizeLbl.Size = UDim2.new(1, -130, 1, 0)
sizeLbl.Position = UDim2.fromOffset(12, 0)
local function sizeBtn(text, x)
local b = slicedfn42("TextButton", { Size = UDim2.fromOffset(28, 24), Position = UDim2.new(0, x, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = text, Font = gothamBold, TextSize = 15, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2, }, sizeRow)
slicedfn43(b, 8)
return b
end
local sMinus = sizeBtn("-", 166)
local sCount = slicedfn42("TextLabel", { Size = UDim2.fromOffset(48, 24), Position = UDim2.new(0, 198, 0.5, -12), BackgroundTransparency = 1, Text = "100%", Font = gothamBold, TextSize = 13, TextColor3 = WHITE, ZIndex = 2, }, sizeRow)
local sPlus = sizeBtn("+", 250)
local function setUiSize(pct, save)
pct = math.clamp(math.floor((tonumber(pct) or 100) / 10 + 0.5) * 10, 50, 100)
tbl18.uiSize = pct / 100
if save then
_G.__RdmCfgSet("uiSize", pct)
end
sCount.Text = pct .. "%"
sMinus.TextTransparency = pct <= 50 and 0.6 or 0
sPlus.TextTransparency = pct >= 100 and 0.6 or 0
local eff = sliced91 * tbl18.uiSize
for _, d in ipairs(ScreenGui:GetDescendants()) do
if d:IsA("UIScale") and d.Name == "WinScale" then
d.Scale = eff
end end
end
sMinus.MouseButton1Click:Connect(function()
setUiSize(math.floor(tbl18.uiSize * 100 + 0.5) - 10, true)
end)
sPlus.MouseButton1Click:Connect(function()
setUiSize(math.floor(tbl18.uiSize * 100 + 0.5) + 10, true)
end)
setUiSize(tbl18.uiSize * 100, false)
end
do
-- FPS Boost (settings toggle)
local function createFPSController(onChanged)
    local Lighting = game:GetService("Lighting")
    local MaterialService = game:GetService("MaterialService")
    local f = {enabled = false, busy = false, changedProperties = 0, textures = 0, stoppedTracks = 0}
    local records, touched, connections, watchedAnimators = {}, {}, {}, {}
    local watchedProperties, stoppedTracks = {}, {}
    local worker, generation = nil, 0
    local function notify() if onChanged then onChanged(f) end end
    local function change(object, property, value)
        local ok, old = pcall(function() return object[property] end)
        if not ok or old == value then return false end
        local keys = touched[object]
        if not keys then keys = {} touched[object] = keys end
        local success = pcall(function() object[property] = value end)
        if not success then return false end
        local record = keys[property]
        if not record then
            record = {object = object, property = property, old = old, applied = value}
            keys[property] = record
            records[#records + 1] = record
            f.changedProperties += 1
        else
            -- Keep the latest game-assigned appearance when an asset finishes loading.
            -- Our own writes do not reach this branch because old already equals value.
            record.old, record.applied = old, value
        end
        return true
    end
    local function enforceProperty(object, property, value, isTexture)
        local properties = watchedProperties[object]
        if not properties then properties = {} watchedProperties[object] = properties end
        if not properties[property] then
            local version, writing = generation, false
            local ok, connection = pcall(function()
                return object:GetPropertyChangedSignal(property):Connect(function()
                    if not f.enabled or generation ~= version or writing then return end
                    writing = true
                    if change(object, property, value) and isTexture then f.textures += 1 end
                    writing = false
                end)
            end)
            if ok then
                properties[property] = connection
                connections[#connections + 1] = connection
            end
        end
        if change(object, property, value) and isTexture then f.textures += 1 end
    end
    local function disconnectAll()
        for _, connection in ipairs(connections) do connection:Disconnect() end
        connections = {}
    end
    local function stopTrack(track, animator)
        if not f.enabled then return end
        local ok, snapshot = pcall(function()
            if not track.IsPlaying then return nil end
            return {track = track, animator = animator, position = track.TimePosition,
                speed = track.Speed, weight = track.WeightTarget}
        end)
        if ok and snapshot and pcall(track.Stop, track, 0) then
            stoppedTracks[track] = snapshot
            f.stoppedTracks += 1
        end
    end
    local function apply(object)
        if not f.enabled then return end
        if object:IsA("BasePart") and not object:IsA("Terrain") then
            -- Changing visual materials must not change the original physical properties.
            if object.Material ~= Enum.Material.SmoothPlastic then
                change(object, "CustomPhysicalProperties", object.CurrentPhysicalProperties)
                change(object, "Material", Enum.Material.SmoothPlastic)
            end
            enforceProperty(object, "MaterialVariant", "")
            change(object, "Reflectance", 0)
            change(object, "CastShadow", false)
            if object:IsA("MeshPart") then enforceProperty(object, "TextureID", "", true) end
            if object:IsA("UnionOperation") then change(object, "UsePartColor", true) end
        elseif object:IsA("SurfaceAppearance") then
            -- PBR maps override MeshPart.TextureID and most maps cannot be changed at runtime.
            if change(object, "Parent", nil) then f.textures += 1 end
        elseif object:IsA("Decal") or object:IsA("Texture") then
            if change(object, "Parent", nil) then f.textures += 1 end
        elseif object:IsA("FileMesh") then
            enforceProperty(object, "TextureId", "", true)
        elseif object:IsA("Shirt") then
            enforceProperty(object, "ShirtTemplate", "", true)
        elseif object:IsA("Pants") then
            enforceProperty(object, "PantsTemplate", "", true)
        elseif object:IsA("ShirtGraphic") then
            enforceProperty(object, "Graphic", "", true)
        elseif object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
            or object:IsA("Smoke") or object:IsA("Fire") or object:IsA("Sparkles")
            or object:IsA("Light") or object:IsA("PostEffect") or object:IsA("Highlight") then
            enforceProperty(object, "Enabled", false)
            if object:IsA("ParticleEmitter") then pcall(object.Clear, object) end
        elseif object:IsA("Explosion") then
            enforceProperty(object, "Visible", false)
        elseif object:IsA("Sky") or object:IsA("Atmosphere") or object:IsA("Clouds") then
            change(object, "Parent", nil)
        elseif object:IsA("Animator") and not watchedAnimators[object] then
            watchedAnimators[object] = true
            local version = generation
            -- Listen before taking the snapshot so playback started during setup is caught.
            connections[#connections + 1] = object.AnimationPlayed:Connect(function(track)
                if generation == version then stopTrack(track, object) end
            end)
            local ok, tracks = pcall(object.GetPlayingAnimationTracks, object)
            if ok then
                for _, track in ipairs(tracks) do stopTrack(track, object) end
            end
        end
    end
    local selector = "BasePart, SurfaceAppearance, Decal, Texture, FileMesh, Shirt, Pants, ShirtGraphic, "
        .. "ParticleEmitter, Trail, Beam, Smoke, Fire, Sparkles, Light, PostEffect, Highlight, "
        .. "Explosion, Sky, Atmosphere, Clouds, Animator"
    function f:setEnabled(value)
        value = value == true
        if value == self.enabled then return end
        generation += 1
        local version = generation
        self.enabled, self.busy = value, false
        if worker then pcall(task.cancel, worker) worker = nil end
        disconnectAll()
        if not value then
            -- Restore detached appearance objects only if their original parent still exists.
            for i = #records, 1, -1 do
                local record = records[i]
                pcall(function()
                    if record.property == "Parent" and record.old and record.old.Parent == nil then return end
                    if record.object[record.property] == record.applied then
                        record.object[record.property] = record.old
                    end
                end)
            end
            for _, snapshot in pairs(stoppedTracks) do
                pcall(function()
                    if not snapshot.animator:IsDescendantOf(workspace) or snapshot.track.IsPlaying then return end
                    snapshot.track:Play(0, snapshot.weight, snapshot.speed)
                    snapshot.track.TimePosition = snapshot.position
                end)
            end
            records, touched, watchedAnimators, watchedProperties, stoppedTracks = {}, {}, {}, {}, {}
            if self.renderSettings and self.previousQuality then
                pcall(function()
                    if self.renderSettings.QualityLevel == Enum.QualityLevel.Level01 then
                        self.renderSettings.QualityLevel = self.previousQuality
                    end
                end)
            end
            self.renderSettings, self.previousQuality = nil, nil
            if self.materialOverride ~= nil then
                pcall(function()
                    if MaterialService:GetBaseMaterialOverride(Enum.Material.SmoothPlastic) == "" then
                        MaterialService:SetBaseMaterialOverride(Enum.Material.SmoothPlastic, self.materialOverride)
                    end
                end)
                self.materialOverride = nil
            end
            notify()
            return
        end
        self.changedProperties, self.textures, self.stoppedTracks = 0, 0, 0
        self.busy = true
        change(Lighting, "GlobalShadows", false)
        change(Lighting, "EnvironmentDiffuseScale", 0)
        change(Lighting, "EnvironmentSpecularScale", 0)
        change(workspace.Terrain, "WaterWaveSize", 0)
        change(workspace.Terrain, "WaterWaveSpeed", 0)
        change(workspace.Terrain, "WaterReflectance", 0)
        change(workspace.Terrain, "Decoration", false)
        local qualityOk, rendering = pcall(function() return settings().Rendering end)
        if qualityOk then
            local setOk = pcall(function()
                self.previousQuality = rendering.QualityLevel
                rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
            if setOk then self.renderSettings = rendering end
        end
        local overrideOk, materialOverride = pcall(MaterialService.GetBaseMaterialOverride, MaterialService, Enum.Material.SmoothPlastic)
        if overrideOk then
            self.materialOverride = materialOverride
            pcall(MaterialService.SetBaseMaterialOverride, MaterialService, Enum.Material.SmoothPlastic, "")
        end
        connections[#connections + 1] = workspace.DescendantAdded:Connect(apply)
        connections[#connections + 1] = Lighting.DescendantAdded:Connect(apply)
        notify()
        worker = task.defer(function()
            local objects = workspace:QueryDescendants(selector)
            local lightingObjects = Lighting:QueryDescendants(selector)
            for _, object in ipairs(lightingObjects) do objects[#objects + 1] = object end
            for i, object in ipairs(objects) do
                if not self.enabled or generation ~= version then return end
                apply(object)
                if i % 180 == 0 then task.wait() end
            end
            if self.enabled and generation == version then
                self.busy, worker = false, nil
                notify()
            end
        end)
    end
    function f:stop() self:setEnabled(false) end
    return f
end
local fpsCtl = createFPSController()
local fpsRow = slicedfn51(pageSet, 4, "FPS Boost", _G.__RdmCfgBool("fpsBoost", false), function(on)
_G.__RdmCfgSet("fpsBoost", on)
pcall(function() fpsCtl:setEnabled(on) end)
end)
skinCard(fpsRow, 292, 44, 14, 164, pageSet)
skinLabel(fpsRow:FindFirstChildWhichIsA("TextLabel"), "FPS Boost")
addPill(fpsRow, fpsRow:FindFirstChildWhichIsA("Frame"))
if _G.__RdmCfgBool("fpsBoost", false) then
task.delay(2, function() pcall(function() fpsCtl:setEnabled(true) end) end)
end
Main.Destroying:Connect(function() pcall(fpsCtl.stop, fpsCtl) end)
end
local bar = slicedfn42("Frame", { Name = "TabBar", Size = UDim2.fromOffset(292, 34), Position = UDim2.fromOffset(14, 44), BackgroundColor3 = BLACK, BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true, ZIndex = 3, }, Main)
slicedfn43(bar, 17)
local hi = slicedfn42("Frame", { Size = UDim2.fromOffset(138, 26), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = WHITE, BackgroundTransparency = 0.84, BorderSizePixel = 0, ZIndex = 3, }, bar)
slicedfn43(hi, 13)
local function tabBtn(text, x)
return slicedfn42("TextButton", { Size = UDim2.fromOffset(146, 34), Position = UDim2.fromOffset(x, 0), BackgroundTransparency = 1, Text = text, Font = gothamBold, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false, ZIndex = 4, }, bar)
end
local tMain = tabBtn("MAIN", 0)
local tSet = tabBtn("SETTINGS", 146)
local function showTab(settings)
pageMain.Visible = not settings
pageSet.Visible = settings
slicedfn45(hi, 0.18, { Position = UDim2.fromOffset(settings and 150 or 4, 4) })
tMain.TextTransparency = settings and 0.3 or 0
tSet.TextTransparency = settings and 0 or 0.3
end
tMain.MouseButton1Click:Connect(function()
showTab(false)
end)
tSet.MouseButton1Click:Connect(function()
showTab(true)
end)
local legendHeader = slicedfn42("Frame", { Name = "LegendHeader", Size = UDim2.fromOffset(292, 32), Position = UDim2.fromOffset(14, 8), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true, ZIndex = 3, }, Main)
slicedfn42("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8), }, legendHeader)
local iconAssetId = getIconAsset()
if iconAssetId then
local icon = slicedfn42("ImageLabel", { Name = "LegendIcon", Size = UDim2.fromOffset(28, 28), BackgroundColor3 = BLACK, BorderSizePixel = 0, Image = iconAssetId, ScaleType = Enum.ScaleType.Crop, LayoutOrder = 1, ZIndex = 4, }, legendHeader)
slicedfn42("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
slicedfn44(icon, WHITE, 1, 0.5)
end
slicedfn42("TextLabel", { Name = "LegendTitle", Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = "LEGEND", Font = gothamBlack, TextSize = 17, TextColor3 = WHITE, LayoutOrder = 2, ZIndex = 4, }, legendHeader)
hrow.Visible = false
local tb = slicedfn42("Frame", { Name = "TopBar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(460, 44), BackgroundColor3 = BG, BorderSizePixel = 0, Active = true, ZIndex = 10, }, ScreenGui)
slicedfn43(tb, 22)
slicedfn44(tb, Color3.fromRGB(70, 70, 70), 1.5, 0.2)
for _, c in ipairs(mkBg(tb):GetDescendants()) do if c:IsA("UICorner") then c.CornerRadius = UDim.new(0, 22) end end
local function pill(text, x, target)
local b = slicedfn42("TextButton", { Size = UDim2.fromOffset(130, 34), Position = UDim2.fromOffset(x, 5), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = text, Font = gothamBold, TextSize = 11, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 11, }, tb)
slicedfn43(b, 17)
local dot = slicedfn42("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.new(0, 10, 0.5, -3), BackgroundColor3 = Color3.fromRGB(0, 220, 90), BorderSizePixel = 0, ZIndex = 12, }, b)
slicedfn43(dot, 3)
dot.BackgroundColor3 = target.Visible and Color3.fromRGB(0, 220, 90) or Color3.fromRGB(110, 110, 110)
b.MouseButton1Click:Connect(function()
target.Visible = not target.Visible
dot.BackgroundColor3 = target.Visible and Color3.fromRGB(0, 220, 90) or Color3.fromRGB(110, 110, 110)
end) end
pill("LEGEND", 4, Main)
pill("HELPER", 326, helper)
drag(bar, Main)
drag(legendHeader, Main)
drag(bgMain, Main)
local oldHeader = Main:FindFirstChild("Header")
if oldHeader then
oldHeader.Visible = false
end
local oldContent = Main:FindFirstChild("OldContent")
if oldContent then
oldContent.Visible = false
end
showTab(false)
task.spawn(function()
while Main.Parent do
for _, f in ipairs(pills) do
pcall(f)
end
task.wait(0.1)
end end)
end)()
slicedfn60(false)
if sliced94 or flag22 then
slicedfn50(keyboardEnabled and (listenKey and "ready - press " .. listenKey.Name .. " to listen" or "ready - no listen key bound") or "ready - tap LISTEN to start", "idle")
else
slicedfn50("notify remote not found", "err")
end
task.spawn(pcall, function()
	local lp = game:GetService("Players").LocalPlayer
	local pg = lp:WaitForChild("PlayerGui")
	local o = pg:FindFirstChild("DcTag") if o then o:Destroy() end
	local g = Instance.new("BillboardGui", pg)
	g.Name, g.Size, g.StudsOffset, g.AlwaysOnTop, g.ResetOnSpawn = "DcTag", UDim2.fromOffset(340, 42), Vector3.new(0, 2.4, 0), true, false
	local b = Instance.new("TextLabel", g)
	b.Size, b.BackgroundTransparency, b.Font, b.TextSize, b.TextColor3, b.Text = UDim2.fromScale(1, 1), 1, Enum.Font.GothamBold, 30, Color3.new(1, 1, 1), "discord.gg/GwT82UtP"
	b.TextStrokeTransparency, b.TextStrokeColor3 = 0.4, Color3.new(0, 0, 0)
	local function a(c) g.Adornee = c:WaitForChild("Head", 10) end
	if lp.Character then task.spawn(a, lp.Character) end
	lp.CharacterAdded:Connect(a)
end)
