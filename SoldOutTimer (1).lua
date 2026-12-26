-- LocalScript: kendi oyunundaki kod ekranının ScreenGui'sine koy
-- İsimler: TextButton "Submit", sonuç yazısı TextLabel "Sonuc", sayaç TextLabel "Sure"
local RunService = game:GetService("RunService")
local gui = script.Parent

local buton = gui:FindFirstChild("Submit", true)
local sonuc = gui:FindFirstChild("Sonuc", true)
local sure = gui:FindFirstChild("Sure", true)

local basla, baglanti

local function guncelle()
	sure.Text = string.format("%.3f sn", os.clock() - basla)
end

local function durdur()
	if not baglanti then return end
	if string.find(string.lower(sonuc.Text), "sold out", 1, true) and sonuc.Visible then
		guncelle()
		baglanti:Disconnect()
		baglanti = nil
	end
end

-- Parmak/mouse değdiği anda başlar (bırakmayı beklemez)
buton.InputBegan:Connect(function(input)
	local t = input.UserInputType
	if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
	if baglanti then return end

	sonuc.Text = "" -- eski SOLD OUT sayacı hemen durdurmasın
	basla = os.clock()
	baglanti = RunService.RenderStepped:Connect(guncelle)
end)

-- Yazı çıktığı anda durur
sonuc:GetPropertyChangedSignal("Text"):Connect(durdur)
sonuc:GetPropertyChangedSignal("Visible"):Connect(durdur)
