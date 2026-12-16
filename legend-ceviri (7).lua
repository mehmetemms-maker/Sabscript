--[[ LEGEND Announcement Translator
  Yönetici (admin) sohbette bir şey yazınca otomatik çevirir ve sadece "Duyurular" panelinde gösterir.
  Executor veya Studio'da LocalScript olarak çalışır.
  Ayarlar aşağıda. Dil kodunu panelden de değiştirebilirsin (tr, en, de, fr, es, ru, ar, ja, ko ...) ]]

local CONFIG = {
	Admins = {},                        -- (isteğe bağlı) sohbetten çevrilecek yöneticiler: kullanıcı adı / görünen ad / UserId
	ReplaceOnScreen = true,             -- ekrandaki duyuru yazısını da Türkçe ile değiştir
	OnlyGuis = {},                      -- boşsa tüm arayüzler izlenir; istersen ScreenGui adı yaz, örn. { "Announcement" }
	TopArea = 0.42,                     -- ekranın üstten ne kadarı taransın (0.42 = %42)
	MinTextSize = 12,                   -- bundan küçük yazılar yok sayılır
	Debug = true,                       -- konsola (F9) yakalanan duyurunun yolunu yazar
	Language = "tr",                    -- çeviri dili (Google Translate kodları, tüm diller desteklenir)
	Title = "LEGEND",
	AnnouncerName = "Announcements",
}

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer

local BG64 = [==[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]==]
local AV64 = [==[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]==]

local httpRequest = (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request) or http_request or request

-- ===== Çeviri =====
local cache = {}
local function translate(text, to)
	local key = to .. "|" .. text
	if cache[key] then return cache[key][1], cache[key][2] end
	local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. to .. "&dt=t&q=" .. HttpService:UrlEncode(text)
	local ok, body = pcall(function()
		if httpRequest then
			return httpRequest({ Url = url, Method = "GET" }).Body
		end
		return HttpService:GetAsync(url) -- Studio / yetkili ortam
	end)
	if not ok or not body then return nil end
	local ok2, data = pcall(function() return HttpService:JSONDecode(body) end)
	if not ok2 or type(data) ~= "table" or type(data[1]) ~= "table" then return nil end
	local out = {}
	for _, part in ipairs(data[1]) do out[#out + 1] = part[1] end
	local result = table.concat(out)
	local src = type(data[3]) == "string" and data[3] or nil
	cache[key] = { result, src }
	return result, src
end

-- ===== Görseller (base64 -> dosya -> getcustomasset) =====
local B = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function b64decode(data)
	data = data:gsub("[^" .. B .. "=]", "")
	return (data:gsub(".", function(x)
		if x == "=" then return "" end
		local r, f = "", (B:find(x, 1, true) - 1)
		for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
		return r
	end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
		if #x ~= 8 then return "" end
		local c = 0
		for i = 1, 8 do c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0) end
		return string.char(c)
	end))
end
local function asset(name, b64)
	if not (writefile and getcustomasset) then return nil end
	local path = "legend_" .. name
	if not (isfile and isfile(path)) then writefile(path, b64decode(b64)) end
	return getcustomasset(path)
end

-- ===== Arayüz =====
local WHITE = Color3.new(1, 1, 1)
local function corner(o, r) local c = Instance.new("UICorner", o); c.CornerRadius = UDim.new(0, r); return c end
local function stroke(o, th, tr, col) local s = Instance.new("UIStroke", o); s.Thickness = th; s.Transparency = tr; s.Color = col or WHITE; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; return s end
local function label(parent, txt, font, size, col, tr)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = txt; l.Font = font; l.TextSize = size
	l.TextColor3 = col or WHITE; l.TextTransparency = tr or 0
	l.Parent = parent
	return l
end

local gui = Instance.new("ScreenGui")
gui.Name = "LegendDuyuru"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or (pcall(function() return game.CoreGui end) and game.CoreGui) or LocalPlayer:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 495)
main.Position = UDim2.new(0.5, -170, 0.5, -247)
main.BackgroundColor3 = Color3.fromRGB(45, 47, 51)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.ClipsDescendants = true
main.Parent = gui
corner(main, 18)
local grad = Instance.new("UIGradient", main)
grad.Rotation = 60
grad.Color = ColorSequence.new(Color3.fromRGB(18, 19, 22), Color3.fromRGB(120, 123, 128))

local bg = Instance.new("ImageLabel")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundTransparency = 1
bg.ScaleType = Enum.ScaleType.Crop
bg.Parent = main
corner(bg, 18)
local dim = Instance.new("Frame")
dim.Size = UDim2.new(1, 0, 1, 0)
dim.BackgroundColor3 = Color3.new(0, 0, 0)
dim.BackgroundTransparency = 0.6
dim.BorderSizePixel = 0
dim.Parent = main
corner(dim, 18)
stroke(main, 1.5, 0.55)

-- Başlık
local title = label(main, "L E G E N D", Enum.Font.GothamBlack, 32)
title.Size = UDim2.new(1, 0, 0, 44)
title.Position = UDim2.new(0, 0, 0, 12)
local line = Instance.new("Frame", main)
line.Size = UDim2.new(0, 40, 0, 2)
line.Position = UDim2.new(0.5, -20, 0, 62)
line.BackgroundColor3 = WHITE
line.BorderSizePixel = 0
corner(line, 1)

-- Boyut ve aç/kapa düğmeleri
local clampMain
local function headerBtn(txt, x)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 26, 0, 26)
	b.Position = UDim2.new(1, x, 0, 10)
	b.BackgroundColor3 = Color3.new(0, 0, 0)
	b.BackgroundTransparency = 0.35
	b.Text = txt
	b.Font = Enum.Font.GothamBold
	b.TextSize = 16
	b.TextColor3 = WHITE
	b.AutoButtonColor = true
	b.ZIndex = 10
	b.Parent = main
	corner(b, 13)
	stroke(b, 1, 0.6)
	return b
end
local lockBtn = headerBtn("", -36)
local modeBtn = headerBtn("-", -66)

-- Kilit simgesi (yazı tipine bağlı olmasın diye çizildi, 26x26 düğmeye göre)
local DARK = Color3.fromRGB(30, 30, 34)
local function block(parent, x, y, w, h, col, r, z)
	local f = Instance.new("Frame")
	f.Position = UDim2.fromOffset(x, y)
	f.Size = UDim2.fromOffset(w, h)
	f.BackgroundColor3 = col
	f.BorderSizePixel = 0
	f.ZIndex = z or 11
	f.Parent = parent
	if r then corner(f, r) end
	return f
end

-- üstteki kemer: halkanın sadece üst yarısı görünür
local arch = block(lockBtn, 7, 4, 12, 6, WHITE)
arch.BackgroundTransparency = 1
arch.ClipsDescendants = true
local ring = block(arch, 2, 2, 8, 8, WHITE, 4)
ring.BackgroundTransparency = 1
stroke(ring, 2, 0, WHITE)

local legL = block(lockBtn, 7, 10, 2, 2, WHITE)
local legR = block(lockBtn, 17, 10, 2, 2, WHITE)
block(lockBtn, 5, 12, 16, 11, WHITE, 3)        -- gövde
block(lockBtn, 11, 14, 4, 4, DARK, 2, 12)      -- anahtar deliği
block(lockBtn, 12, 17, 2, 3, DARK, nil, 12)

local locked = false
local function applyLock()
	main.Draggable = not locked
	lockBtn.BackgroundColor3 = locked and Color3.fromRGB(46, 160, 67) or Color3.new(0, 0, 0)
	lockBtn.BackgroundTransparency = locked and 0.1 or 0.35
	local up = locked and 0 or 2   -- açıkken kemer yukarı kalkar
	arch.Position = UDim2.fromOffset(7, 4 - up)
	legL.Position = UDim2.fromOffset(7, 10 - up)
	legL.Size = UDim2.fromOffset(2, locked and 4 or 2)
	legR.Size = UDim2.fromOffset(2, 4 + up)
	legR.Position = UDim2.fromOffset(17, 10 - up)
end
applyLock()
lockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	applyLock()
end)

-- LIVE etiketi
local live = Instance.new("TextLabel")
live.Size = UDim2.new(0, 56, 0, 20)
live.Position = UDim2.new(0, 15, 0, 75)
live.BackgroundColor3 = Color3.fromRGB(238, 238, 238)
live.Text = "● LIVE"
live.Font = Enum.Font.GothamBold
live.TextSize = 10
live.TextColor3 = Color3.fromRGB(20, 20, 22)
live.Parent = main
corner(live, 10)

-- Dil kutusu (herhangi bir dil kodu yazılabilir)
local langBox = Instance.new("TextBox")
langBox.Size = UDim2.new(0, 52, 0, 20)
langBox.Position = UDim2.new(1, -67, 0, 75)
langBox.BackgroundColor3 = Color3.new(0, 0, 0)
langBox.BackgroundTransparency = 0.4
langBox.Text = CONFIG.Language:upper()
langBox.Font = Enum.Font.GothamBold
langBox.TextSize = 11
langBox.TextColor3 = WHITE
langBox.ClearTextOnFocus = true
langBox.PlaceholderText = "lang"
langBox.Parent = main
corner(langBox, 10)
stroke(langBox, 1, 0.65)

-- Duyuru listesi
local list = Instance.new("ScrollingFrame")
list.Position = UDim2.new(0, 15, 0, 107)
list.Size = UDim2.new(1, -30, 1, -170)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 0
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.CanvasSize = UDim2.new()
list.Parent = main
local layout = Instance.new("UIListLayout", list)
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder

-- Alt dil düğmeleri
local chipsFrame = Instance.new("Frame")
chipsFrame.Size = UDim2.new(1, 0, 0, 24)
chipsFrame.Position = UDim2.new(0, 0, 1, -58)
chipsFrame.BackgroundTransparency = 1
chipsFrame.Parent = main
local cl = Instance.new("UIListLayout", chipsFrame)
cl.FillDirection = Enum.FillDirection.Horizontal
cl.HorizontalAlignment = Enum.HorizontalAlignment.Center
cl.Padding = UDim.new(0, 5)
local foot = label(main, "All languages supported • auto translate", Enum.Font.Gotham, 10, WHITE, 0.45)
foot.Size = UDim2.new(1, 0, 0, 14)
foot.Position = UDim2.new(0, 0, 1, -26)

local posts, avatarImages, order = {}, {}, 0
local cards = {} -- eskiden yeniye; son eleman en yeni duyuru

-- Küçük mod: sadece son çeviri görünür. Büyük mod: hepsi.
local compact = false
local function resize()
	if compact then
		local latest = cards[#cards]
		local h = latest and latest.AbsoluteSize.Y or 0
		main.Size = UDim2.new(0, 340, 0, 107 + h + 16)
		list.Size = UDim2.new(1, -30, 1, -123)
	else
		main.Size = UDim2.new(0, 340, 0, 495)
		list.Size = UDim2.new(1, -30, 1, -170)
	end
	chipsFrame.Visible = not compact
	foot.Visible = not compact
	for i, c in ipairs(cards) do c.Visible = (not compact) or i == #cards end
	modeBtn.Text = compact and "+" or "-"
	if clampMain then clampMain() end
end
modeBtn.MouseButton1Click:Connect(function()
	compact = not compact
	resize()
end)
local AVATAR_ASSET
local chips = {}

local function ago(t)
	local d = os.time() - t
	if d < 60 then return "now" end
	if d < 3600 then return math.floor(d / 60) .. " min ago" end
	if d < 86400 then return math.floor(d / 3600) .. " h ago" end
	return math.floor(d / 86400) .. " d ago"
end

local function addPost(text)
	order = order - 1
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, 0, 0, 0)
	card.AutomaticSize = Enum.AutomaticSize.Y
	card.BackgroundColor3 = Color3.fromRGB(14, 15, 18)
	card.BackgroundTransparency = 0.04
	card.LayoutOrder = order
	card.Parent = list
	cards[#cards + 1] = card
	card:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if compact and cards[#cards] == card then resize() end
	end)
	if compact then resize() end
	corner(card, 13)
	stroke(card, 1, 0.55)
	local pad = Instance.new("UIPadding", card)
	pad.PaddingTop, pad.PaddingBottom, pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 10), UDim.new(0, 10), UDim.new(0, 10), UDim.new(0, 10)

	local av = Instance.new("ImageLabel")
	av.Size = UDim2.new(0, 38, 0, 38)
	av.BackgroundColor3 = Color3.fromRGB(70, 72, 78)
	av.Image = AVATAR_ASSET or ""
	av.Parent = card
	corner(av, 19)
	stroke(av, 1.5, 0.1)
	table.insert(avatarImages, av)

	local content = Instance.new("Frame")
	content.Position = UDim2.new(0, 48, 0, 0)
	content.Size = UDim2.new(1, -48, 0, 0)
	content.AutomaticSize = Enum.AutomaticSize.Y
	content.BackgroundTransparency = 1
	content.Parent = card
	local cll = Instance.new("UIListLayout", content)
	cll.Padding = UDim.new(0, 4)
	cll.SortOrder = Enum.SortOrder.LayoutOrder

	local head = Instance.new("Frame")
	head.Size = UDim2.new(1, 0, 0, 16)
	head.BackgroundTransparency = 1
	head.LayoutOrder = 1
	head.Parent = content
	local name = label(head, CONFIG.AnnouncerName, Enum.Font.GothamBold, 13)
	name.Size = UDim2.new(0.6, 0, 1, 0)
	name.TextXAlignment = Enum.TextXAlignment.Left
	local time = label(head, "now", Enum.Font.Gotham, 10, WHITE, 0.55)
	time.Size = UDim2.new(0.4, 0, 1, 0)
	time.Position = UDim2.new(0.6, 0, 0, 0)
	time.TextXAlignment = Enum.TextXAlignment.Right

	local tag = label(content, "ANNOUNCEMENT", Enum.Font.GothamBold, 9)
	tag.AutomaticSize = Enum.AutomaticSize.XY
	tag.Size = UDim2.new(0, 0, 0, 14)
	tag.BackgroundColor3 = WHITE
	tag.BackgroundTransparency = 0.85
	tag.LayoutOrder = 2
	corner(tag, 7)
	stroke(tag, 1, 0.65)
	local tp = Instance.new("UIPadding", tag)
	tp.PaddingLeft, tp.PaddingRight = UDim.new(0, 8), UDim.new(0, 8)

	local body = label(content, "...", Enum.Font.Gotham, 13)
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.TextWrapped = true
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.LayoutOrder = 3

	local toggle = Instance.new("TextButton")
	toggle.Size = UDim2.new(1, 0, 0, 14)
	toggle.BackgroundTransparency = 1
	toggle.Text = "Show original"
	toggle.Font = Enum.Font.Gotham
	toggle.TextSize = 10
	toggle.TextColor3 = WHITE
	toggle.TextTransparency = 0.5
	toggle.TextXAlignment = Enum.TextXAlignment.Left
	toggle.LayoutOrder = 4
	toggle.Parent = content

	local orig = label(content, text, Enum.Font.Gotham, 11, WHITE, 0.4)
	orig.Size = UDim2.new(1, 0, 0, 0)
	orig.AutomaticSize = Enum.AutomaticSize.Y
	orig.TextWrapped = true
	orig.TextXAlignment = Enum.TextXAlignment.Left
	orig.Visible = false
	orig.LayoutOrder = 5
	toggle.MouseButton1Click:Connect(function()
		orig.Visible = not orig.Visible
		toggle.Text = orig.Visible and "Hide original" or "Show original"
	end)

	local post = { text = text, label = body, time = time, t = os.time() }
	posts[#posts + 1] = post
	return post
end

local function refresh(post)
	task.spawn(function()
		local t = translate(post.text, CONFIG.Language)
		post.label.Text = t or post.text
	end)
end

local function setLanguage(code)
	code = code:lower():gsub("%s", "")
	if code == "" then langBox.Text = CONFIG.Language:upper() return end
	CONFIG.Language = code
	langBox.Text = code:upper()
	for c, b in pairs(chips) do
		local sel = (c == code)
		b.BackgroundColor3 = sel and Color3.fromRGB(238, 238, 238) or Color3.new(0, 0, 0)
		b.BackgroundTransparency = sel and 0 or 0.4
		b.TextColor3 = sel and Color3.fromRGB(20, 20, 22) or WHITE
	end
	for _, p in ipairs(posts) do p.label.Text = "..."; refresh(p) end
end

for _, c in ipairs({ "tr", "en", "de", "fr", "es", "ru", "ar", "ja" }) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 34, 0, 22)
	b.Text = c:upper()
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.AutoButtonColor = false
	b.Parent = chipsFrame
	corner(b, 11)
	stroke(b, 1, 0.7)
	chips[c] = b
	b.MouseButton1Click:Connect(function() setLanguage(c) end)
end
langBox.FocusLost:Connect(function() setLanguage(langBox.Text) end)
do
	local c = CONFIG.Language
	CONFIG.Language = ""
	setLanguage(c)
end

local function announce(text)
	refresh(addPost(text))
end

task.spawn(function()
	while gui.Parent do
		task.wait(30)
		for _, p in ipairs(posts) do p.time.Text = ago(p.t) end
	end
end)

-- Görselleri arka planda yükle (arayüz hemen açılır)
task.spawn(function()
	pcall(function()
		local bgA = asset("bg.jpg", BG64)
		if bgA then bg.Image = bgA; grad:Destroy() end
		AVATAR_ASSET = asset("av.jpg", AV64)
		if AVATAR_ASSET then for _, a in ipairs(avatarImages) do a.Image = AVATAR_ASSET end end
	end)
end)

-- ===== Yönetici mesajlarını yakala =====
local function isAdmin(player)
	for _, a in ipairs(CONFIG.Admins) do
		local s = tostring(a):lower()
		if player.Name:lower() == s or player.DisplayName:lower() == s or tostring(player.UserId) == s then
			return true
		end
	end
	return false
end

if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
	TextChatService.MessageReceived:Connect(function(msg)
		local src = msg.TextSource
		if not src then return end
		local p = Players:GetPlayerByUserId(src.UserId)
		if p and isAdmin(p) then announce(msg.Text) end
	end)
else
	local function hook(p)
		p.Chatted:Connect(function(m) if isAdmin(p) then announce(m) end end)
	end
	for _, p in ipairs(Players:GetPlayers()) do hook(p) end
	Players.PlayerAdded:Connect(hook)
end


-- ===== Ekrandaki duyuruyu yakala =====
-- Sadece ekranın üst ortasında çıkan yazıları çevirir (kod penceresine dokunmaz).
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local labels = {}  -- izlenen TextLabel'lar
local state = {}   -- her label'ın son durumu
local recent, mine, known = {}, {}, {}

local function guiAllowed(l)
	if #CONFIG.OnlyGuis == 0 then return true end
	local sg = l:FindFirstAncestorWhichIsA("ScreenGui")
	if not sg then return false end
	for _, n in ipairs(CONFIG.OnlyGuis) do
		if sg.Name:lower():find(tostring(n):lower(), 1, true) then return true end
	end
	return false
end

local function visible(l)
	local o = l
	while o and o ~= PlayerGui do
		if o:IsA("GuiObject") and not o.Visible then return false end
		if o:IsA("LayerCollector") and not o.Enabled then return false end
		o = o.Parent
	end
	return l.TextTransparency < 0.9
end

-- <font color=...> gibi zengin metin etiketlerini temizler
local function clean(l)
	local t = l.Text
	if l.RichText then
		t = t:gsub("<br%s*/?>", "\n"):gsub("<[^>]->", "")
		t = t:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&quot;", '"'):gsub("&apos;", "'"):gsub("&amp;", "&")
	end
	return (t:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Bu ifadeleri içeren yazılar ÇEVRİLMEZ (küçük harfle yaz)
local SKIP = {
	"inventory",
	"envanter",
	"rebirth",
	"yeniden doğ",
	"most steals",
	"most stolen",
	"most cash",
	"most money",
	"most rebirth",
	"top donat",
	"top spender",
	"leaderboard",
	"en fazla",
	"en çok",
	"lider tablosu",
	"liderlik",
	"code is",
	"use code",
	"font color",
	"fontcolour",
	"fontcolor",
	"font colour",
	"sammy has activated bubblegum machine",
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
	"you locked your base",
	"you got a free spin",
	"broke into your base",
	"someone is stealing",
	"trade has been completed",
	"tradehasbeencompleted",
	"event has been activated",
	"has been activated",
	"has activated",
	"base is already locked",
	"you have locked your base",
	"locked your base",
	"brainrot express has arrived",
	"brainrot express has arrv",
	"brainrot express leaving in",
}

local function skipped(t)
	local low = t:lower():gsub("%s+", " ")
	for _, w in ipairs(SKIP) do
		if low:find(w, 1, true) then return true end
	end
	return false
end

-- Liderlik tablosu ve dünyadaki tabelalar çevrilmez
local function inBoard(l)
	local o = l
	while o and o ~= PlayerGui do
		if o:IsA("SurfaceGui") or o:IsA("BillboardGui") then return true end
		local n = o.Name:lower()
		for _, w in ipairs({ "leader", "ranking", "inventory", "backpack", "rebirth", "index", "shop", "trade" }) do
			if n:find(w, 1, true) then return true end
		end
		o = o.Parent
	end
	return false
end

local function isCode(t)
	-- tek kelimelik kodlar (T1C, T4c, MERRYXMAS) çevrilmez, bozulmasın
	return not t:find("%s") and (t:find("%d") ~= nil or t == t:upper())
end

local function inArea(l)
	local cam = workspace.CurrentCamera
	if not cam then return true end
	local vs = cam.ViewportSize
	local c = l.AbsolutePosition + l.AbsoluteSize / 2
	return math.abs(c.X - vs.X / 2) <= vs.X * 0.4 and c.Y <= vs.Y * CONFIG.TopArea
end

local function handle(l, raw, txt)
	local key = txt:lower()
	local ck = CONFIG.Language .. "|" .. key
	local res = known[ck]
	if res == nil then
		local r, src = translate(txt, CONFIG.Language)
		if not r or r == "" then -- bağlantı hatası: 1 saniye sonra tekrar dene
			task.wait(1)
			if state[l] and state[l].done == raw then state[l].done = nil end
			return
		end
		if (src and src:lower() == CONFIG.Language:lower()) or r:lower() == key then r = false end
		res = r
		known[ck] = res
	end
	if not res then return end -- zaten hedef dilde

	local now = os.clock()
	if not (recent[key] and now - recent[key] < 10) then
		recent[key] = now
		if CONFIG.Debug then print("[LEGEND] duyuru:", l:GetFullName(), "|", txt, "->", res) end
		addPost(txt).label.Text = res
	end

	if CONFIG.ReplaceOnScreen and l.Parent and l.Text == raw then
		local out = res
		if l.RichText then out = out:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") end
		mine[out] = true
		state[l].done = out
		l.Text = out
	end
end

local function check(l)
	local raw = l.Text
	local s = state[l]
	if not s then s = {}; state[l] = s end
	-- işlenmiş ya da elenmiş yazıya tekrar bakma
	if s.done == raw or s.skip == raw or mine[raw] then return end
	-- "unstable" / "hidden" dönerse az sonra tekrar bakılır
	if s.last ~= raw then s.last = raw; return "unstable" end -- yazı sabitlenene kadar bekle
	if s.board == nil then s.board = inBoard(l) or not guiAllowed(l) end -- label başına bir kez
	if s.board then return end
	if not visible(l) or not inArea(l) then return "hidden" end
	if not l.TextScaled and l.TextSize < CONFIG.MinTextSize then return end
	local txt = clean(l)
	if #txt < 3 or #txt > 300 or isCode(txt) or skipped(txt) then s.skip = raw; return end
	local _, letters = txt:gsub("[%a\128-\255]", "")
	if letters < 3 or letters < #txt * 0.5 then s.skip = raw; return end
	s.done = raw
	task.spawn(handle, l, raw, txt)
end

local pending = {} -- yeni değişen yazılar -> ne zamana kadar bakılacağı
local hooked = setmetatable({}, { __mode = "k" })

local function watch(d)
	if not d:IsA("TextLabel") or d:IsDescendantOf(gui) then return end
	labels[d] = true
	if hooked[d] then return end
	hooked[d] = true
	local function changed() pending[d] = os.clock() + 3 end
	d:GetPropertyChangedSignal("Text"):Connect(changed)
	d:GetPropertyChangedSignal("Visible"):Connect(changed)
end
for _, d in ipairs(PlayerGui:GetDescendants()) do watch(d) end
PlayerGui.DescendantAdded:Connect(function(d)
	watch(d)
	if labels[d] then pending[d] = os.clock() + 3 end
end)

-- Hızlı döngü: sadece yeni değişen yazılar (çeviri hemen gelir)
task.spawn(function()
	while gui.Parent do
		local batch = {}
		for l in pairs(pending) do batch[#batch + 1] = l end
		for _, l in ipairs(batch) do
			local keep = false
			if l:IsDescendantOf(PlayerGui) then
				local ok, r = pcall(check, l)
				keep = ok and r ~= nil and os.clock() < (pending[l] or 0)
			end
			if not keep then pending[l] = nil end
		end
		task.wait(0.05)
	end
end)

-- Yavaş yedek tarama: üst çerçevesi sonradan görünen yazılar için
task.spawn(function()
	while gui.Parent do
		local batch = {}
		for l in pairs(labels) do batch[#batch + 1] = l end
		for i, l in ipairs(batch) do
			if l:IsDescendantOf(PlayerGui) then
				local ok, r = pcall(check, l)
				if ok and r == "unstable" then pending[l] = os.clock() + 3 end
			else
				labels[l], state[l], pending[l] = nil, nil, nil
			end
			if i % 200 == 0 then task.wait() end
		end
		task.wait(0.5)
	end
end)

-- Panel ekran dışına taşmasın
do
	local busy = false
	clampMain = function()
		if busy then return end
		local g, sz = gui.AbsoluteSize, main.AbsoluteSize
		local p = main.AbsolutePosition - gui.AbsolutePosition
		local x = math.clamp(p.X, 0, math.max(0, g.X - sz.X))
		local y = math.clamp(p.Y, 0, math.max(0, g.Y - sz.Y))
		if x ~= p.X or y ~= p.Y then
			busy = true
			main.Position = UDim2.fromOffset(x, y)
			busy = false
		end
	end
	main:GetPropertyChangedSignal("Position"):Connect(clampMain)
end
