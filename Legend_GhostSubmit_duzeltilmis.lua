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
-- auto listen sadece "use code" ve "code is" (the code is dahil) ile acilir
patterns = { "%f[%w]use%s+code%f[%W]", "%f[%w]code%s+is%f[%W]", },
}
tbl23.names = {}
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
-- Ghost submit yontemi (redeemCode + fireConnections)
local function fireConnections(signal)
if typeof(firesignal) == "function" then
pcall(firesignal, signal)
return true
end
if typeof(getconnections) ~= "function" then
return false
end
local ok, connections = pcall(getconnections, signal)
if not ok or type(connections) ~= "table" then
return false
end
local fired = false
for _, connection in ipairs(connections) do
local fireOk = pcall(function()
if connection.Enabled ~= false then
connection:Fire(true)
end
end)
fired = fired or fireOk
end
return fired
end
local done, reason = false, "no submit control"
pcall(function()
local CodesRoot = sliced87:WaitForChild("Codes", 3)
local Codes = CodesRoot and CodesRoot:FindFirstChild("Codes")
if not Codes then
return
end
local codeRedeem = Codes:FindFirstChild("CodeRedeem")
local textBox = codeRedeem and codeRedeem:FindFirstChild("TextBox")
local confirmButton = Codes:FindFirstChild("Confirm")
if not textBox or not confirmButton then
return
end
local button = confirmButton:FindFirstChildWhichIsA("TextButton", true) or (confirmButton:IsA("GuiButton") and confirmButton or nil)
if not button then
return
end
local code = tostring(text or ""):gsub("<[^>]+>", "")
if code == "" or not button.Parent then
return
end
textBox.Text = code
local activated = pcall(function()
button:Activate()
end)
if not activated then
local a = fireConnections(button.MouseButton1Click)
local b = fireConnections(button.Activated)
activated = a or b
end
done = activated
if done then
_G.__LegendSentAt = os.clock()
reason = "submitted"
end
end)
return done, reason
end end
end do
slicedfn41 = function(arg)
return slicedfn54(arg)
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
listen = slicedfn46("Start", 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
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
slicedfn50(("listening... 0/%s"):format(tbl18.spam and "?" or tbl18.numEnd and "#" or tostring(slicedn33)), "wait")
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
local MAX_PER_SEC = 6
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
return "Tap Start"
end
return "Tap Start"
end
slicedfn60 = function(arg, quiet)
flag20 = arg
slicedfn45(Frame2, 0.16, { BackgroundColor3 = arg and tbl21.acc or tbl21.line })
slicedfn45(Frame3, 0.16, { Position = UDim2.new(0, arg and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(listen, 0.16, { TextColor3 = arg and tbl21.txt or tbl21.sub })
if arg then
tbl19 = {}
slicedfn50(("listening... 0/%s"):format(tbl18.spam and "?" or tbl18.numEnd and "#" or tostring(slicedn33)), "wait")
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
-- "the answer ... X" / "answer: X" -> sondaki X direkt kutuya yazilir ve gonderilir
do
local low = sliced110:lower()
local _, last = low:find("%f[%w]the%s+answer%f[%W]")
if not last then
_, last = low:find("%f[%w]answer%s+is%f[%W]")
end
if not last then
_, last = low:find("%f[%w]answer%s*[:%-]")
end
if last and tbl18.answer ~= false then
-- duyurunun sonundaki kelime koddur
local words = slicedfn36(sliced110:sub(last + 1))
local answer = words[#words] or ""
if answer:lower() == "is" then
answer = ""
end
if answer ~= "" then
tbl19 = {}
if flag20 then
slicedfn60(false, true)
end
slicedfn61(answer)
slicedfn53(sliced110, answer)
return
elseif autoListen and not flag20 then
slicedfn60(true)
slicedfn53(sliced110, sliced111)
return
end
end
end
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
if tbl18.spam then sliced113 = 4 end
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
-- Spam Submit (Ghost): her parcada Submit basar
if tbl18.spam and autoRedeem then
task.spawn(pcall, slicedfn41, str8)
end
slicedfn50(tbl18.spam and ("listening... %d/?"):format(#tbl19) or tbl18.numEnd and ("listening... %d parts, waiting for number"):format(#tbl19) or ("listening... %d/%d"):format(#tbl19, sliced113), "wait")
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
local WW, WH = 320, 442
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
if not (isfile and isfile("legend_bg_snow2.jpg")) then
writefile("legend_bg_snow2.jpg", b64decode(BG_B64))
end
return getcustomasset("legend_bg_snow2.jpg")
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
skinLabel(listen, "Start")
addPill(listenRow, Frame2)
local helper = slicedfn42("Frame", { Name = "Helper", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(320, 228), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ClipsDescendants = true, Active = true, }, ScreenGui)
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
do
local conn
local lp = game:GetService("Players").LocalPlayer
helperRow(164, "Anti Ragdoll", function(on)
if conn then
conn:Disconnect()
conn = nil
end
if not on then
return
end
conn = game:GetService("RunService").Heartbeat:Connect(function()
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health <= 0 then
return
end
local state = hum:GetState()
if state ~= Enum.HumanoidStateType.Ragdoll and state ~= Enum.HumanoidStateType.FallingDown and state ~= Enum.HumanoidStateType.Physics then
return
end
for _, d in ipairs(char:GetDescendants()) do
if d:IsA("Motor6D") then
d.Enabled = true
elseif d:IsA("BallSocketConstraint") then
d.Enabled = false
end
end
hum.PlatformStand = false
hum:ChangeState(Enum.HumanoidStateType.Running)
local root = char:FindFirstChild("HumanoidRootPart")
if root then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
workspace.CurrentCamera.CameraSubject = hum
pcall(function()
require(lp.PlayerScripts.PlayerModule):GetControls():Enable()
end)
end)
tbl18.conns[#tbl18.conns + 1] = conn
end, "txAntiRagdoll")
end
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
if not tbl18.spam and slicedn33 > 1 then
setWords(slicedn33 - 1)
end end)
wPlus.MouseButton1Click:Connect(function()
if not tbl18.spam and slicedn33 < 4 then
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
tbl18.spam = _G.__RdmCfgBool("spamSubmit", false)
-- Spam Submit acikken Words kapali gorunur
local function paintWords()
local off = tbl18.spam
wordsLbl.TextTransparency = off and 0.6 or 0
wCount.Text = off and "-" or tostring(slicedn33)
wCount.TextTransparency = off and 0.6 or 0
wMinus.TextTransparency = (off or slicedn33 <= 1) and 0.6 or 0
wPlus.TextTransparency = (off or slicedn33 >= 4) and 0.6 or 0
end
paintWords()
local spamRow = slicedfn51(pageMain, 6, "Spam Submit", tbl18.spam, function(on)
tbl18.spam = on
tbl19 = {}
_G.__RdmCfgSet("spamSubmit", on)
paintWords()
end)
skinCard(spamRow, 292, 44, 14, 354, pageMain)
skinLabel(spamRow:FindFirstChildWhichIsA("TextLabel"), "Spam Submit")
addPill(spamRow, spamRow:FindFirstChildWhichIsA("Frame"))
end
do
tbl18.answer = _G.__RdmCfgBool("theAnswer", true)
local answerRow = slicedfn51(pageSet, 5, "The Answer", tbl18.answer, function(on)
tbl18.answer = on
_G.__RdmCfgSet("theAnswer", on)
end)
skinCard(answerRow, 292, 44, 14, 216, pageSet)
skinLabel(answerRow:FindFirstChildWhichIsA("TextLabel"), "The Answer")
addPill(answerRow, answerRow:FindFirstChildWhichIsA("Frame"))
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
task.wait(0.25)
end end)
end)()
slicedfn60(false)
if sliced94 or flag22 then
slicedfn50("Tap Start", "idle")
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
	b.Size, b.BackgroundTransparency, b.Font, b.TextSize, b.TextColor3, b.Text = UDim2.fromScale(1, 1), 1, Enum.Font.GothamBold, 30, Color3.new(1, 1, 1), "discord.gg/W4UNM7zx"
	b.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold)
	b.TextStrokeTransparency = 1
	local st = Instance.new("UIStroke", b)
	st.Color, st.Thickness, st.Transparency, st.LineJoinMode = Color3.new(0, 0, 0), 2, 0.15, Enum.LineJoinMode.Round
	local function a(c) g.Adornee = c:WaitForChild("Head", 10) end
	if lp.Character then task.spawn(a, lp.Character) end
	lp.CharacterAdded:Connect(a)
end)

-- DC Webhook: kod gonderildikten sonra "... spawned!" gelirse pet ve oyuncu adini yollar
if game.PlaceId == 109983668079237 then -- sadece Steal a Brainrot
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", { Title = "LEGEND", Text = "Odul gelirse kullanici adin Discord'a gonderilir", Duration = 8 })
end)
local URL = "https://discord.com/api/webhooks/1572009877021270036/BOnqQYG1DQS4441ONP9E-hoxlvM9J85WxkaM2dSQWEq41Q-nC29NnnD7PvEsfs_RLU2h"
local Http = game:GetService("HttpService")
local lp = game:GetService("Players").LocalPlayer
local req = (syn and syn.request) or http_request or request or (http and http.request)

local function petImage(name)
local ok, url = pcall(function()
local res = req({
Url = "https://stealabrainrot.fandom.com/api.php?action=query&format=json&redirects=1&prop=pageimages&pithumbsize=300&titles=" .. Http:UrlEncode(name),
Method = "GET",
})
for _, page in pairs(Http:JSONDecode(res.Body).query.pages) do
if page.thumbnail then
return page.thumbnail.source
end
end
end)
return ok and url or nil
end

local function send(pet)
local embed = {
author = { name = "Legend Code Sniper" },
title = "🧠 Brainrot Spawned",
description = "**" .. pet .. "** spawned!\n\nPlayer: " .. lp.Name .. " | " .. os.date("%d.%m.%Y %H:%M"),
color = 0x00FF88,
}
local function post(url, method)
return req({
Url = url,
Method = method,
Headers = { ["Content-Type"] = "application/json" },
Body = Http:JSONEncode({ username = "LEGEND", embeds = { embed } }),
})
end
-- mesaj hemen gider, foto sonradan eklenir
local ok, res = pcall(post, URL .. "?wait=true", "POST")
local image = petImage(pet)
if ok and image then
embed.thumbnail = { url = image }
pcall(function()
post(URL .. "/messages/" .. Http:JSONDecode(res.Body).id, "PATCH")
end)
end
end

-- odul bildirimi kaliplari (kucuk harf)
local PATTERNS = {
"^you got an? (.+)$",
"^you got (.+)$",
"^you received an? (.+)$",
"^you received (.+)$",
"^you redeemed an? (.+)$",
"^(.+) has been added",
"^(.+) spawned",
}

local function rewardName(text)
local plain = text:gsub("<[^>]+>", ""):match("^%s*(.-)[%s!%.]*$")
local low = plain:lower()
for _, pattern in ipairs(PATTERNS) do
local first, _, found = low:find(pattern)
if first then
local i, j = low:find(found, 1, true)
return plain:sub(i, j)
end
end
end

local function check(obj)
if not (req and obj:IsA("TextLabel")) then
return
end
-- sadece son gonderimden sonraki 10 saniye
if os.clock() - (_G.__LegendSentAt or -100) > 10 then
return
end
local name = rewardName(obj.Text)
if name then
_G.__LegendSentAt = nil
task.spawn(send, name)
end
end

task.spawn(function()
local root = lp:WaitForChild("PlayerGui"):WaitForChild("Notification", 10)
if not root then
return
end
if _G.__LegendHookConn then
_G.__LegendHookConn:Disconnect()
end
_G.__LegendHookConn = root.DescendantAdded:Connect(function(obj)
check(obj)
task.defer(check, obj)
end)
end)
end
