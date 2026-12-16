local replicatedStorage, userInputService, localPlayer, playerGui, net, runService, player, keyboardEnabled, flag18
local computeMobileScale, mobileScale, tbl18, flag20, autoRedeem, autoType
local wordCount, listenKey, g, tbl19, lastTypedText, notifyRemote
local flag22, autoListen, positionFilterEnabled, handleAnnouncement, disableAutoBuy, stripTags, trim, copyToClipboard
local splitTokens, pickCodeToken, detectTrigger, findNotifyRemote, setGameCodeText, submitCode
local ScreenGui
local Main, Frame, setStatus, TextBox
local clear, redeem, listen, Frame2, Frame3, TextButton

do
local visible, Settings, words
do
local Frame6
do do
local val109
do do
local getupvalues_, getconnections_, setupvalue_
do do
local writeClipboard
do do
local fn53 = cloneref or function(arg)
return arg
end
local val110 = fn53(game:GetService("Players"))
replicatedStorage = fn53(game:GetService("ReplicatedStorage"))
userInputService = fn53(game:GetService("UserInputService"))
val109 = fn53(game:GetService("TweenService"))
localPlayer = val110.LocalPlayer
playerGui = localPlayer:WaitForChild("PlayerGui")
net = replicatedStorage:WaitForChild("Packages"):WaitForChild("Net")
runService = fn53(game:GetService("RunService"))
end do
player = localPlayer
getupvalues_ = debug and debug.getupvalues or getupvalues
do
local val110 = getconnections
if val110 then
getconnections_ = val110
else
getconnections_ = debug and debug.getconnections
end end
end
setupvalue_ = debug and debug.setupvalue or setupvalue
do
local val110 = setclipboard or toclipboard
if val110 then
writeClipboard = val110
else
writeClipboard = syn and syn.write_clipboard
end end
end do
keyboardEnabled = userInputService.KeyboardEnabled
flag18 = userInputService.TouchEnabled and not keyboardEnabled
computeMobileScale = function()
if not flag18 then
return 1
end
local currentCamera = workspace.CurrentCamera
currentCamera = currentCamera and currentCamera.ViewportSize.Y or 600
return math.clamp(currentCamera * 0.88 / 300, 0.5, 1.3)
end
mobileScale = computeMobileScale()
do
local tbl23 = {}
if readfile and isfile then
local ok, result = pcall(function()
if isfile("redeemer_settings.txt") then
return readfile("redeemer_settings.txt")
end end)
if ok and type(result) == "string" then
for match in result:gmatch("[^\n]+") do
local match2, val110 = match:match("^(%w+)=(.*)$")
if match2 then
tbl23[match2] = val110
end end
end end
_G.__RdmCfgBool = function(arg, arg2)
local val110 = tbl23[arg]
if val110 == "1" then
return true
end
if val110 == "0" then
return false
end
return arg2
end
_G.__RdmCfgStr = function(arg, arg2)
local val110 = tbl23[arg]
local val111 = "string"
return type(val110) == val111 and val110 ~= "" and val110 or arg2
end
_G.__RdmCfgSet = function(arg, arg2)
tbl23[arg] = type(arg2) == "boolean" and (arg2 and "1" or "0") or tostring(arg2)
if not writefile then
return
end
local tbl24 = {}
for k, val110 in pairs(tbl23) do
tbl24[#tbl24 + 1] = k .. "=" .. tostring(val110)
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
wordCount = math.clamp(tonumber(_G.__RdmCfgStr("words", "1")) or 1, 1, 4)
listenKey = tbl18.listenKey
g = Enum.KeyCode.G
tbl19 = {}
lastTypedText = nil
notifyRemote = nil
flag22 = false
autoListen = _G.__RdmCfgBool("autoListen", true)
positionFilterEnabled = true
handleAnnouncement = nil
disableAutoBuy = nil
stripTags = function(arg)
if type(arg) ~= "string" then
return tostring(arg)
end
return (arg:gsub("<[^>]->", ""))
end
trim = function(arg)
return (arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
end
copyToClipboard = function(arg)
if not writeClipboard then
return false
end
return (pcall(writeClipboard, arg))
end
splitTokens = function(arg)
local tbl23 = {}
for match in arg:gmatch("[%w_]+") do
tbl23[#tbl23 + 1] = match
end
return tbl23
end
pickCodeToken = function(arg)
local val110 = nil
for match in arg:gmatch("[%w_]+") do
if #match >= 4 and match:match("%a") and (match:match("%u") or match:match("%d")) then
val110 = match
end end
if val110 then
return val110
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
local function fn53(arg)
for match, match2 in arg:gmatch("()([%w_]+)") do
if #match2 >= 4 and match2:match("%a") and (match2:match("%u") or match2:match("%d")) then
return arg:sub(match)
end end
end
detectTrigger = function(arg)
local str8 = arg:lower()
local val110 = nil
local val111 = nil
local function fn54(arg2, arg3, arg4)
local num35 = 1
while true do
local ok, result, result2 = pcall(string.find, str8, arg2, num35, arg3)
if not (not ok or not result) then
if not val110 or result2 > val110 then
val110 = result2
val111 = arg4
end
num35 = result2 + 1
continue
end
break
end end
for _, pattern in ipairs(tbl23.patterns) do
fn54(pattern, false, false)
end
if str8:find("code") then
for _, name in ipairs(tbl23.names) do
local val112 = true
fn54(name:lower(), val112, true)
end end
if not val110 then
return nil
end
local str9 = arg:sub(val110 + 1)
local val112 = fn53(str9)
if val111 then
return val112
end
return val112 or ""
end end
end end
do
local function fn53(arg)
if not getupvalues_ then
return {}
end
local ok, result = pcall(getupvalues_, arg)
local tbl23 = {}
if ok and result then
for _, val110 in pairs(result) do
if typeof(val110) == "Instance" and (val110:IsA("RemoteEvent") or val110:IsA("RemoteFunction") or val110:IsA("UnreliableRemoteEvent")) and val110.Parent == net then
table.insert(tbl23, val110)
end end
end
return tbl23
end
findNotifyRemote = function()
local ok, result = pcall(function()
return require(replicatedStorage.Controllers:FindFirstChild("NotificationController", true))
end)
if ok then
local val110 = "table"
ok = type(result) == val110
end
if ok then
local val110 = "function"
ok = type(result.Start) == val110
end
if ok then
return fn53(result.Start)[1]
end end
end end
do
local fn53, fn54
do
fn53 = function()
local cached = tbl18.box
if cached and cached.Parent then
return cached
end
local codes = playerGui:FindFirstChild("Codes")
if not codes then
return nil
end
local val110 = (codes:FindFirstChild("Codes") or codes):FindFirstChild("Main")
val110 = val110 and val110:FindFirstChild("TextBox")
if val110 and val110:IsA("TextBox") then
tbl18.box = val110
return val110
end
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("TextBox") then
tbl18.box = descendant
return descendant
end end
end do
local function fn55()
local codes = playerGui:FindFirstChild("Codes")
if not codes then
return nil
end
local codes2 = codes:FindFirstChild("Codes") or codes
local confirm = (codes2:FindFirstChild("Main") or codes2):FindFirstChild("Confirm")
if confirm and (confirm:IsA("ImageButton") or confirm:IsA("TextButton")) then
return confirm
end
local val110 = nil
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
local str8 = descendant.Name:lower()
if str8:find("confirm") or str8:find("submit") or str8:find("redeem") or str8:find("enter") then
return descendant
end
val110 = val110 or descendant
end end
return val110
end
local fn56 = nil
fn56 = function(arg, arg2)
if not (arg and setupvalue_ and getupvalues_) then
return
end
arg2 = arg2 or 1
local ok, result = pcall(getupvalues_, arg)
if ok and type(result) == "table" then
for k, val110 in pairs(result) do
local val111 = "boolean"
if type(val110) == val111 then
pcall(setupvalue_, arg, k, false)
else
local val112 = "function"
if type(val110) == val112 and arg2 > 0 then
fn56(val110, arg2 - 1)
end end
end end
end
local function fn57(arg, ...)
if not getconnections_ then
return false
end
local ok, result = pcall(getconnections_, arg)
local flag23 = not ok
if not flag23 then
local val110 = "table"
flag23 = type(result) ~= val110
end
if flag23 or #result == 0 then
return false
end
local val110 = table.pack(...)
local val111, val112, val113 = ipairs(result)
local flag24 = false
for _, val114 in val111, val112, val113 do
if val114.Enabled ~= false then
local function_ = nil
pcall(function()
function_ = val114.Function
end)
-- (kick fix) debounce bypass disabled
local ok2
if function_ then
ok2 = pcall(task.spawn, function_, table.unpack(val110, 1, val110.n))
else
ok2 = pcall(function()
val114:Fire(table.unpack(val110, 1, val110.n))
end) end
flag24 = flag24 or ok2
end end
return flag24
end
setGameCodeText = function(text)
if type(text) ~= "string" or text == "" then
return
end
local val110 = fn53()
if not val110 then
return
end
pcall(function()
if val110.Text ~= text then
val110.Text = text
end end)
end
fn54 = function(text)
if not getconnections_ then
return false, "no getconnections"
end
local val110 = fn53()
if not val110 then
return false, "code box not found"
end
pcall(function()
val110.Text = text
val110.Active = true
val110.Selectable = true
end)
local val111 = fn55()
local flag23 = false
if val111 then
local flag24 = fn57(val111.MouseButton1Click)
flag24 = flag24 or false
flag23 = fn57(val111.Activated) or flag24
end
if not flag23 then
flag23 = fn57(val110.FocusLost, true) or flag23
end
return flag23, flag23 and "submitted" or "no submit control"
end end
end do
local function fn55(text)
local val110 = fn53()
if not val110 then
return false, "code box not found"
end
if not pcall(function()
val110.Text = text
val110:CaptureFocus()
end) then
return false, "focus failed"
end
task.wait(0.1)
local ok = pcall(function()
val110:ReleaseFocus(true)
end)
return ok, ok and "submitted" or "release failed"
end
submitCode = function(arg)
local val110, val111 = fn54(arg)
if val110 then
return true, val111
end
if getconnections_ then
return false, val111
end
return fn55(arg)
end end
end end
end
local val110
do
-- ===== LEGEND UI (HTML design): MAIN / HELPER / LOG =====
local TweenService = game:GetService("TweenService")
local W, H = 290, 250
tbl18.winW, tbl18.winH = W, H
tbl18.uiSize = 1
tbl18.uiLock = false

local P = {
	win = Color3.fromRGB(16, 16, 16),
	hd = Color3.fromRGB(10, 10, 10),
	hdLine = Color3.fromRGB(36, 36, 36),
	card = Color3.fromRGB(26, 26, 26),
	cardLine = Color3.fromRGB(44, 44, 44),
	line = Color3.fromRGB(56, 56, 56),
	tabs = Color3.fromRGB(26, 26, 26),
	tabOff = Color3.fromRGB(150, 150, 150),
	dark = Color3.fromRGB(10, 10, 10),
	fg = Color3.fromRGB(240, 240, 240),
	mu = Color3.fromRGB(150, 150, 150),
	a1 = Color3.fromRGB(240, 240, 240),
	a2 = Color3.fromRGB(165, 165, 165),
	a3 = Color3.fromRGB(205, 205, 205),
	onAccent = Color3.fromRGB(14, 14, 14),
	idleBg = Color3.fromRGB(36, 36, 36),
	idleFg = Color3.fromRGB(200, 200, 200),
	runBg = Color3.fromRGB(240, 240, 240),
	runFg = Color3.fromRGB(14, 14, 14),
	stopA = Color3.fromRGB(78, 78, 78),
	stopB = Color3.fromRGB(46, 46, 46),
	white = Color3.fromRGB(255, 255, 255),
}
local BOLD, BLACKF = Enum.Font.GothamBold, Enum.Font.GothamBlack
local LEFT, CENTER = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end
local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function stroke(o, c, t, tr) return new("UIStroke", { Color = c, Thickness = t or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o) end
local function tween(o, t, props) TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad), props):Play() end
local function label(text, size, color, font, align, parent)
	return new("TextLabel", { BackgroundTransparency = 1, Text = text, TextSize = size, TextColor3 = color, Font = font or BOLD, TextXAlignment = align or LEFT }, parent)
end

-- ---- window ----
local hui = gethui and gethui() or playerGui
local oldGui = hui:FindFirstChild("Traced")
if oldGui then oldGui:Destroy() end
ScreenGui = new("ScreenGui", { Name = "Traced", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 250 }, hui)

Main = new("Frame", { Name = "Main", Size = UDim2.fromOffset(W, H), Position = UDim2.new(1, -W - 24, 0.5, -H / 2), BackgroundColor3 = P.win, BorderSizePixel = 0, Active = true, ClipsDescendants = true }, ScreenGui)
corner(Main, 14)
stroke(Main, P.line, 1, 0)
if flag18 then
	new("UIScale", { Name = "WinScale", Scale = mobileScale }, Main)
	Main.Position = UDim2.new(1, -math.floor(W * mobileScale) - 8, 0.5, -math.floor(H * mobileScale / 2))
end

local function drag(handle, target)
	local dragging, startPos, startUi = false, nil, nil
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			startPos = input.Position
			startUi = target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	tbl18.conns[#tbl18.conns + 1] = userInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local us = target:FindFirstChild("WinScale")
			local sc = us and us.Scale or 1
			if sc <= 0 then sc = 1 end
			local d = (input.Position - startPos) / sc
			target.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
		end
	end)
end

-- ---- header ----
local hd = new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = P.hd, BorderSizePixel = 0, Active = true }, Main)
corner(hd, 14)
-- square filler so only the top corners of the header are rounded
new("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundColor3 = P.hd, BorderSizePixel = 0 }, hd)
new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = P.hdLine, BorderSizePixel = 0 }, hd)
local logo = new("Frame", { Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(10, 9), BackgroundColor3 = P.white, BorderSizePixel = 0 }, hd)
corner(logo, 6)
new("UIGradient", { Color = ColorSequence.new(P.a1, P.a2), Rotation = 45 }, logo)
local logoT = label("L", 11, P.onAccent, BLACKF, CENTER, logo)
logoT.Size = UDim2.fromScale(1, 1)
local title = label("LEGEND", 12, P.fg, BOLD, LEFT, hd)
title.Size = UDim2.new(0, 100, 1, 0)
title.Position = UDim2.fromOffset(36, 0)

local chip = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(72, 18), BackgroundColor3 = P.idleBg, BorderSizePixel = 0 }, hd)
corner(chip, 9)
local chipDot = new("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.new(0, 9, 0.5, -3), BackgroundColor3 = P.idleFg, BorderSizePixel = 0 }, chip)
corner(chipDot, 3)
local chipTxt = label("IDLE", 9, P.idleFg, BLACKF, LEFT, chip)
chipTxt.Size = UDim2.new(1, -22, 1, 0)
chipTxt.Position = UDim2.fromOffset(20, 0)
drag(hd, Main)

-- ---- tabs ----
local tabBar = new("Frame", { Name = "Tabs", Position = UDim2.fromOffset(10, 46), Size = UDim2.new(1, -20, 0, 30), BackgroundColor3 = P.tabs, BorderSizePixel = 0 }, Main)
corner(tabBar, 8)
local tw = math.floor((W - 20 - 4) / 3)
local hi = new("Frame", { Size = UDim2.fromOffset(tw, 26), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = P.white, BorderSizePixel = 0, ZIndex = 1 }, tabBar)
corner(hi, 6)
new("UIGradient", { Color = ColorSequence.new(P.a1, P.a3), Rotation = 45 }, hi)

local body = new("Frame", { Name = "Body", Position = UDim2.fromOffset(10, 86), Size = UDim2.new(1, -20, 1, -96), BackgroundTransparency = 1 }, Main)
local function page(vis)
	local f = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = vis }, body)
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, f)
	return f
end
local pgMain, pgHelp, pgLog = page(true), page(false), page(false)
local pages, tabBtns = { pgMain, pgHelp, pgLog }, {}
local function showTab(n)
	for i, pg in ipairs(pages) do
		pg.Visible = i == n
		tabBtns[i].TextColor3 = i == n and P.onAccent or P.tabOff
	end
	tween(hi, 0.16, { Position = UDim2.fromOffset(2 + (n - 1) * tw, 2) })
end
for i, name in ipairs({ "MAIN", "HELPER", "LOG" }) do
	local b = new("TextButton", { Size = UDim2.fromOffset(tw, 26), Position = UDim2.fromOffset(2 + (i - 1) * tw, 2), BackgroundTransparency = 1, Text = name, Font = BOLD, TextSize = 10, TextColor3 = P.tabOff, AutoButtonColor = false, ZIndex = 2 }, tabBar)
	tabBtns[i] = b
	b.MouseButton1Click:Connect(function() showTab(i) end)
end

-- ---- shared parts ----
local function card(parent, order)
	local c = new("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = P.card, BorderSizePixel = 0, LayoutOrder = order }, parent)
	corner(c, 10)
	stroke(c, P.cardLine, 1, 0)
	return c
end

-- ---- log ----
local logBox = new("ScrollingFrame", { Name = "Log", Size = UDim2.new(1, 0, 0, 150), BackgroundColor3 = P.dark, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = P.line, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y }, pgLog)
corner(logBox, 10)
stroke(logBox, P.cardLine, 1, 0)
new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1) }, logBox)
new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, logBox)
local logN = 0
local function esc(s)
	return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end
local function addLog(text, kind)
	logN += 1
	local col = kind == "ok" and "6ee7b7" or kind == "err" and "f87171" or "93c5fd"
	new("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, RichText = true, Font = Enum.Font.RobotoMono, TextSize = 11, TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Top, TextColor3 = P.mu, LayoutOrder = logN, Text = ('<font color="#5b6190">[%s]</font> <font color="#%s">%s</font>'):format(os.date("%H:%M:%S"), col, esc(text)) }, logBox)
	if logN > 200 then
		for _, c in ipairs(logBox:GetChildren()) do
			if c:IsA("TextLabel") and c.LayoutOrder <= logN - 200 then c:Destroy() end
		end
	end
	task.delay(0.05, function()
		pcall(function()
			logBox.CanvasPosition = Vector2.new(0, math.max(0, logBox.AbsoluteCanvasSize.Y - logBox.AbsoluteSize.Y))
		end)
	end)
end

-- status messages: goes to the LOG tab and TracedStatus
local lastStatus
setStatus = function(text, kind)
	text = tostring(text)
	tbl18.statusText = text
	if text == lastStatus then return end
	lastStatus = text
	addLog(text, kind)
end

-- ---- switch ----
local function toggle(parent, order, text, init, cb)
	local c = card(parent, order)
	local l = label(text, 12, P.fg, BOLD, LEFT, c)
	l.Size = UDim2.new(1, -60, 1, 0)
	l.Position = UDim2.fromOffset(12, 0)
	local track = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(34, 18), BorderSizePixel = 0, BackgroundColor3 = P.line }, c)
	corner(track, 9)
	local knob = new("Frame", { Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(3, 3), BorderSizePixel = 0, BackgroundColor3 = P.tabOff }, track)
	corner(knob, 6)
	local hit = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3 }, c)
	local state = init and true or false
	local function paint(animate)
		local tp = { BackgroundColor3 = state and P.a1 or P.line }
		local kp = { Position = UDim2.fromOffset(state and 19 or 3, 3), BackgroundColor3 = state and P.onAccent or P.tabOff }
		if animate then
			tween(track, 0.15, tp)
			tween(knob, 0.15, kp)
		else
			for k, v in pairs(tp) do track[k] = v end
			for k, v in pairs(kp) do knob[k] = v end
		end
	end
	paint(false)
	hit.MouseButton1Click:Connect(function()
		state = not state
		paint(true)
		cb(state)
	end)
	return c
end

-- ===== MAIN =====
TextButton = new("TextButton", { Name = "Start", Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = 1 }, pgMain)
local goFill = new("Frame", { Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = P.white, BorderSizePixel = 0, Active = false }, TextButton)
corner(goFill, 10)
local goGrad = new("UIGradient", { Color = ColorSequence.new(P.a1, P.a2), Rotation = 45 }, goFill)
-- the gradient would tint the text too, so the text lives in its own label
local goLabel = label("START", 15, P.onAccent, BLACKF, CENTER, TextButton)
goLabel.Name = "Label"
goLabel.Size = UDim2.fromScale(1, 1)
goLabel.ZIndex = 2

tbl18.uiRun = function(on)
	goLabel.Text = on and "STOP" or "START"
	goLabel.TextColor3 = on and P.white or P.onAccent
	goGrad.Color = on and ColorSequence.new(P.stopA, P.stopB) or ColorSequence.new(P.a1, P.a2)
	chip.BackgroundColor3 = on and P.runBg or P.idleBg
	chipDot.BackgroundColor3 = on and P.runFg or P.idleFg
	chipTxt.TextColor3 = on and P.runFg or P.idleFg
	chipTxt.Text = on and "RUNNING" or "IDLE"
end

-- Words
local wc = card(pgMain, 2)
local wl = label("Words", 12, P.fg, BOLD, LEFT, wc)
wl.Size = UDim2.new(1, -110, 1, 0)
wl.Position = UDim2.fromOffset(12, 0)
local function stepBtn(text, x)
	local b = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = P.dark, Text = text, Font = BOLD, TextSize = 14, TextColor3 = P.fg, AutoButtonColor = false, BorderSizePixel = 0 }, wc)
	corner(b, 7)
	stroke(b, P.line, 1, 0)
	return b
end
local wPlus = stepBtn("+", -10)
local wNum = label(tostring(wordCount), 14, P.fg, BOLD, CENTER, wc)
wNum.AnchorPoint = Vector2.new(1, 0.5)
wNum.Position = UDim2.new(1, -38, 0.5, 0)
wNum.Size = UDim2.fromOffset(22, 24)
local wMinus = stepBtn("-", -62)
local function setWords(n)
	n = math.clamp(tonumber(n) or 1, 1, 4)
	wordCount = n
	_G.__RdmCfgSet("words", n)
	tbl19 = {}
	wNum.Text = tostring(n)
	wMinus.TextTransparency = n <= 1 and 0.65 or 0
	wPlus.TextTransparency = n >= 4 and 0.65 or 0
	if flag20 then
		setStatus(("listening... 0/%s"):format(tbl18.numEnd and "#" or tostring(n)), "wait")
	end
end
wMinus.MouseButton1Click:Connect(function() if wordCount > 1 then setWords(wordCount - 1) end end)
wPlus.MouseButton1Click:Connect(function() if wordCount < 4 then setWords(wordCount + 1) end end)
wMinus.TextTransparency = wordCount <= 1 and 0.65 or 0
wPlus.TextTransparency = wordCount >= 4 and 0.65 or 0

-- Number End (right under Words)
toggle(pgMain, 3, "Number End", tbl18.numEnd, function(on)
	tbl18.numEnd = on
	_G.__RdmCfgSet("numEnd", on)
	tbl19 = {}
	addLog("Number End " .. (on and "on" or "off"), "i")
	if flag20 then
		setStatus(("listening... 0/%s"):format(on and "#" or tostring(wordCount)), "wait")
	end
end)

-- ===== HELPER =====
local function helperToggle(order, text, key, hook)
	local saved = _G.__RdmCfgBool(key, false)
	toggle(pgHelp, order, text, saved, function(on)
		_G.__RdmCfgSet(key, on)
		local f = _G[hook]
		if f then pcall(f, on) end
		addLog(text .. (on and " on" or " off"), "i")
	end)
	if saved then
		task.delay(2, function()
			local f = _G[hook]
			if f then pcall(f, true) end
		end)
	end
end
helperToggle(1, "Auto Buy", "txAutoBuy", "__TX_autoBuy")
helperToggle(2, "Anchor", "txAnchor", "__TX_anchor")

-- invisible data box used by the code capture logic
TextBox = Instance.new("TextBox")

addLog("Legend ready.", "i")
showTab(1)
end
end
end
end
end
local typeAndRedeem, fn53, tbl22
fn53 = function() end
local fn54
do do
local anchorOn = false
local function applyAnchor()
local character = player.Character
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
player.CharacterAdded:Connect(function()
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
local stepped = runService.Stepped:Connect(function()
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
disableAutoBuy = function()
setAutoBuy(false)
end
end
end do
local str8, num35
do
str8 = ""
num35 = 0
do
local function fn55(descendant)
task.defer(function()
if not descendant.Parent then
return
end
local descendants = descendant:IsA("TextLabel") and { descendant } or descendant:GetDescendants()
for _, descendant2 in ipairs(descendants) do
if descendant2:IsA("TextLabel") and descendant2.Text ~= "" then
local str9 = stripTags(descendant2.Text):lower()
local now2 = os.clock()
str8 = str9
num35 = now2
return
end end
end) end
local function fn56(arg)
if not arg then
return
end
arg.DescendantAdded:Connect(fn55)
for _, descendant in ipairs(arg:GetDescendants()) do
if descendant:IsA("TextLabel") then
descendant:GetPropertyChangedSignal("Text"):Connect(function()
if descendant.Text ~= "" then
local str9 = stripTags(descendant.Text):lower()
local now2 = os.clock()
str8 = str9
num35 = now2
end end)
end end
end
fn56(playerGui:FindFirstChild("Notification"))
fn56(playerGui:FindFirstChild("Notifications"))
fn56(playerGui:FindFirstChild("Announcement"))
end end
do
local tbl23 = { "base is full", "sold out", "out of stock", "already redeemed", "already used", "code redeemed", "you have already", }
fn54 = function(arg)
if num35 <= (arg or 0) then
return nil
end
if os.clock() - num35 > 3 then
return nil
end
for _, val109 in ipairs(tbl23) do
if str8:find(val109, 1, true) then
return val109
end end
end end
end end
local fn55, fn56, fn57, fn58, idleStatusText, setListening, onCodeCaptured, fn62, toggleListening, timingGate
do do
fn55 = function(arg, arg2)
local val109 = trim(arg)
if val109 == "" then
setStatus("nothing to redeem", "err")
return false, false
end
local now = os.clock()
if tbl18.lastCode == val109 and (tbl18.busy or now - (tbl18.lastAt or -100) < 3) then
if not arg2 then
setStatus("already sending - wait a moment", "wait")
end
return false, false
end
-- (kick fix) rate limit: at most MAX_PER_SEC sends per second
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
tbl18.lastCode = val109
tbl18.lastAt = now
arg2 = arg2 and arg2 .. " " or ""
local okc, val110, val111 = pcall(submitCode, val109)
tbl18.busy = false
local tms = tbl18.t0 and (" (" .. math.floor((os.clock() - tbl18.t0) * 1000) .. " ms)") or ""
if not okc then
val110, val111 = false, nil
end
local flag23 = val110 and type(val111) == "table"
if flag23 and (val111.success or val111.Success) and true then
tbl18.lastAt = os.clock() + 27
setStatus(("Code claimed: %s%s"):format(val109, tms), "ok")
elseif flag23 then
setStatus(("%srejected: %s"):format(arg2, val109), "err")
elseif val110 then
setStatus(("%ssent: %s%s"):format(arg2, val109, tms), "busy")
else
setStatus(("%sfailed to send: %s"):format(arg2, val109), "err")
end
return val110, flag23
end
typeAndRedeem = function(text)
TextBox.Text = text
fn55(text)
end do
TextBox.FocusLost:Connect(function(enterPressed)
if enterPressed then
fn55(TextBox.Text)
end end)
fn57 = function(text)
lastTypedText = text
TextBox.Text = text
end
idleStatusText = function()
if not keyboardEnabled then
return "idle - tap START to begin"
end
return listenKey and "idle - press " .. listenKey.Name .. " to listen" or "idle - no listen key bound"
end
setListening = function(arg, quiet)
flag20 = arg
if tbl18.uiRun then
tbl18.uiRun(arg)
end
if arg then
tbl19 = {}
setStatus(("listening... 0/%s"):format(tbl18.numEnd and "#" or tostring(wordCount)), "wait")
else
if not quiet then
setStatus(idleStatusText(), "idle")
end
end end
end end
do
onCodeCaptured = function(arg)
tbl18.cool = os.clock() + 0.4
if autoType then
fn57(arg)
end
if autoRedeem then
fn55(arg, "[FULL]")
else
setStatus("captured: " .. arg .. " (auto-redeem off)", "ok")
end end
toggleListening = function()
if flag20 then
setListening(false)
else
setListening(true)
end end
end
TextButton.MouseButton1Click:Connect(toggleListening)
TextBox:GetPropertyChangedSignal("Text"):Connect(function()
if flag20 and TextBox.Text ~= lastTypedText then
tbl19 = {}
end end)
tbl18.positions = { Top = true, Bottom = true, Center = true, Middle = true, Left = true, Right = true, TopRight = true, TopLeft = true, BottomRight = true, BottomLeft = true, }
do
local function fn65(arg)
return stripTags(tostring(arg or "")):lower():gsub("[^%w]", "")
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
local val109 = fn65(phrase)
if val109 ~= "" and not tbl24[val109] then
tbl24[val109] = true
tbl23.compact[#tbl23.compact + 1] = { phrase = phrase, compact = val109 }
end end
timingGate = function(arg)
if not positionFilterEnabled or not flag20 then
return false
end
local str8 = stripTags(tostring(arg or "")):lower()
local str9 = str8:gsub("%s+", "")
for _, prefixe in ipairs(tbl23.prefixes) do
if str9:find(prefixe, 1, true) then
return true, prefixe
end end
local val109 = fn65(str8)
for _, val110 in ipairs(tbl23.compact) do
if val109:find(val110.compact, 1, true) then
return true, val110.phrase
end end
return false
end end
end do
do
local function fn65(...)
local val109 = table.pack(...)
if val109.n == 0 or typeof(val109[1]) ~= "string" then
return false
end
if positionFilterEnabled then
return val109[4] == "Top"
end
for i = 2, val109.n do
local val110 = val109[i]
if typeof(val110) == "string" and (val110:find("Sounds%.") or val110:find("rbxassetid") or tbl18.positions[val110]) then
return true
end end
return false
end
handleAnnouncement = function(...)
local val109 = table.pack(...)
if not fn65(...) then
return
end
local val110 = stripTags(tostring(val109[1] or ""))
if val110 ~= "" then
if timingGate(val110) then
return
end
local nowm = os.clock()
if tbl18.lastMsg == val110 and nowm - (tbl18.lastMsgAt or -100) < 0.5 then
return
end
tbl18.lastMsg = val110
tbl18.lastMsgAt = nowm
local val111 = pickCodeToken(val110)
local val112
if autoListen and not flag20 and os.clock() >= (tbl18.cool or 0) then
val112 = detectTrigger(val110)
if val112 then
setListening(true)
if val112 == "" then
setStatus("trigger heard - waiting for the code...", "busy")
fn53(val110, val111)
return
end else
val112 = val110
end else
val112 = val110
end
if flag20 then
for _, val113 in ipairs(splitTokens(val112)) do
tbl19[#tbl19 + 1] = val113
end
local val113 = wordCount
if tbl18.numEnd then
val113 = math.min(#tbl19, 8) < 8 and 99 or 8
for i = 2, #tbl19 do if tbl19[i]:match("^%d+$") then val113 = i break end end
end
local tbl23 = {}
for i = 1, math.min(#tbl19, val113) do
tbl23[i] = tbl19[i]
end
local str8 = table.concat(tbl23)
if val113 <= #tbl19 then
tbl19 = {}
flag20 = false
onCodeCaptured(str8)
setListening(false, true)
val111 = str8
else
fn57(str8)
setGameCodeText(str8)
setStatus(tbl18.numEnd and ("listening... %d parts, waiting for number"):format(#tbl19) or ("listening... %d/%d"):format(#tbl19, val113), "wait")
end
end
fn53(val110, val111)
return
end end
end end
if getgenv and getgenv().StopTraced then
pcall(getgenv().StopTraced)
end do
local tbl23 = {}
local val109 = nil
local num35 = 0
local function fn65(...)
if typeof((...)) ~= "string" then
return
end
if positionFilterEnabled and select(4, ...) ~= "Top" then
return
end
tbl18.t0 = os.clock()
local val110 = table.pack(...)
local str8 = tostring(...)
local now2 = os.clock()
if str8 == val109 and now2 - num35 < 0.25 then
return
end
val109 = str8
num35 = now2
pcall(handleAnnouncement, table.unpack(val110, 1, val110.n))
end
notifyRemote = findNotifyRemote()
if notifyRemote then
tbl23[#tbl23 + 1] = notifyRemote.OnClientEvent:Connect(fn65)
else do
local num36 = 0
for _, child in ipairs(net:GetChildren()) do
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
num36 += 1
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(fn65)
if not (num36 >= 400) then
continue
end else
continue
end
break
end
tbl23[#tbl23 + 1] = net.ChildAdded:Connect(function(child)
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(fn65)
end end)
flag22 = num36 > 0
end
end
if flag18 then
local currentCamera = workspace.CurrentCamera
local function refit()
mobileScale = computeMobileScale()
local eff = mobileScale * (tbl18.uiSize or 1)
for _, descendant in ipairs(ScreenGui:GetDescendants()) do
if descendant:IsA("UIScale") and descendant.Name == "WinScale" then
descendant.Scale = eff
end end
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(0, 0)
local ap, asz = Main.AbsolutePosition, Main.AbsoluteSize
local offscreen = vp.X > 0 and (ap.X + asz.X < 40 or ap.Y + asz.Y < 40 or ap.X > vp.X - 40 or ap.Y > vp.Y - 40)
if not tbl18.placed or offscreen then
tbl18.placed = true
Main.Position = UDim2.new(1, -math.floor(tbl18.winW * eff) - 8, 0.5, -math.floor(tbl18.winH * eff / 2))
end
end
if currentCamera then
tbl18.conns[#tbl18.conns + 1] = currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end
tbl18.refit = refit
refit()
end
tbl18.conns[#tbl18.conns + 1] = userInputService.InputBegan:Connect(function(input, gameProcessed)
local userInputType = input.UserInputType
if not (userInputType == Enum.UserInputType.Keyboard or userInputType == Enum.UserInputType.Gamepad1) then
return
end
if gameProcessed then
return
end
if listenKey and input.KeyCode == listenKey then
toggleListening()
end
if g and input.KeyCode == g then
fn55(TextBox.Text)
end end)
if getgenv then
getgenv().TracedAnnounce = function(...)
handleAnnouncement(...)
end
getgenv().TracedStatus = function()
return tbl18.statusText or ""
end
getgenv().StopTraced = function()
flag20 = false
if disableAutoBuy then
pcall(disableAutoBuy)
end
for _, val110 in ipairs(tbl23) do
pcall(function()
val110:Disconnect()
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
setListening(false)
if notifyRemote or flag22 then
setStatus(keyboardEnabled and (listenKey and "ready - press " .. listenKey.Name .. " to listen" or "ready - no listen key bound") or "ready - tap START to begin", "idle")
else
setStatus("notify remote not found", "err")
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

-- Ek ozellikleri gonderim yolunu bekletmeden calistirir
-- Kullanim: getgenv().LegendEkle(function() ... end)
getgenv().LegendEkle = function(fn)
	task.defer(function()
		local ok, err = pcall(fn)
		if not ok then warn("[LegendEkle]", err) end
	end)
end

-- ===== Pet spawn bildirimi (hafif) =====
getgenv().LegendEkle(function()
	local WEBHOOK = "https://discord.com/api/webhooks/1572009877021270036/BOnqQYG1DQS4441ONP9E-hoxlvM9J85WxkaM2dSQWEq41Q-nC29NnnD7PvEsfs_RLU2h" -- KENDI webhook adresini tirnaklarin icine yapistir
	local req = request or http_request or (syn and syn.request)
	if WEBHOOK == "" or not req then return warn("[Webhook] adres ya da request yok") end

	local RS = game:GetService("ReplicatedStorage")
	local Http = game:GetService("HttpService")
	local lp = game:GetService("Players").LocalPlayer

	local names = {} -- kucuk harfli ad -> gorunen ad (bir kez hazirlanir)
	for k, v in pairs(require(RS.Datas.Animals)) do
		local shown = type(v) == "table" and v.DisplayName or tostring(k)
		names[tostring(k):lower()] = shown
		names[shown:lower()] = shown
	end

	local untilTime = 0 -- sadece kod gonderildikten sonraki 5 sn bakilir

	local function check(msg)
		if os.clock() > untilTime or type(msg) ~= "string" then return end
		local text, best = msg:lower(), nil
		for low, shown in pairs(names) do
			if (not best or #low > #best[1]) and text:find(low, 1, true) then best = { low, shown } end
		end
		if not best then return end
		untilTime = 0
		task.spawn(pcall, req, {
			Url = WEBHOOK,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = Http:JSONEncode({ content = "**" .. best[2] .. "** spawned! (" .. lp.Name .. ")" }),
		})
	end

	lp:WaitForChild("PlayerGui").DescendantAdded:Connect(function(l)
		if os.clock() <= untilTime and l:IsA("TextLabel") then
			task.delay(0.1, function() check(l.Text) end)
		end
	end)
	for _, r in ipairs(RS.Packages.Net:GetChildren()) do
		if r:IsA("RemoteEvent") then r.OnClientEvent:Connect(check) end
	end

	local last = ""
	while task.wait(0.05) do
		local st = getgenv().TracedStatus and getgenv().TracedStatus() or ""
		if st ~= last then
			last = st
			if st:find("sent: ", 1, true) or st:find("Code claimed", 1, true) then untilTime = os.clock() + 5 end
		end
	end
end)
