-- Code Sniper (Roblox) - Android / AnkuLua
-- Auto Detect -> Auto Type -> Auto Redeem
--
-- image klasörüne konacak dosyalar:
--   Tetikleyici ekran görüntüleri (duyurudan kırpılmış, sadece ifade):
--     kod_is.png        ("code is")
--     use_code.png      ("use code")
--     redeem_code.png   ("redeem code")
--   Harf/rakam şablonları (eski script'teki gibi):
--     A.png ... Z.png, 0.png ... 9.png, kucuk_a.png ... kucuk_z.png
--   İsteğe bağlı (koordinat girmek istemezsen otomatik bulur):
--     kod_kutusu.png    (kod yazılan kutunun ekran görüntüsü)
--     redeem_butonu.png (Redeem / Submit butonu)

-- ===== ARAYÜZ =====
dialogInit()
addTextView("CODE SNIPER  -  Roblox")
newRow()
addSeparator()
addTextView("Duyuru alanı  X / Y: ")
addEditNumber("duyuru_x", 380)
addEditNumber("duyuru_y", 30)
newRow()
addTextView("Duyuru alanı  Gen / Yük: ")
addEditNumber("duyuru_w", 1200)
addEditNumber("duyuru_h", 80)
newRow()
addSeparator()
addTextView("Tetikleyiciler: ")
addCheckBox("t_kod_is", "code is", true)
addCheckBox("t_use_code", "use code", true)
addCheckBox("t_redeem_code", "redeem code", true)
newRow()
addTextView("Kod uzunluğu  en az / en çok: ")
addEditNumber("kod_min", 4)
addEditNumber("kod_max", 14)
newRow()
addSeparator()
addTextView("Kod kutusu  X / Y: ")
addEditNumber("kutu_x", 330)
addEditNumber("kutu_y", 840)
newRow()
addTextView("Redeem butonu  X / Y: ")
addEditNumber("redeem_x", 330)
addEditNumber("redeem_y", 950)
newRow()
addCheckBox("auto_type", "Auto Type", true)
addCheckBox("auto_redeem", "Auto Redeem", true)
newRow()
addTextView("Tarama aralığı (ms): ")
addEditNumber("aralik", 150)
dialogShow("Code Sniper")

-- ===== AYARLAR =====
local DUYURU = Region(duyuru_x, duyuru_y, duyuru_w, duyuru_h)
local EKRAN = Region(0, 0, 1920, 1080)
local KUTU = Location(kutu_x, kutu_y)
local REDEEM = Location(redeem_x, redeem_y)
local BEKLE = aralik / 1000

local tetikleyiciler = {}
if t_kod_is then table.insert(tetikleyiciler, "kod_is.png") end
if t_use_code then table.insert(tetikleyiciler, "use_code.png") end
if t_redeem_code then table.insert(tetikleyiciler, "redeem_code.png") end

-- harf tablosu
local tablo = {}
local function ekle(karakterler, onek)
    for i = 1, #karakterler do
        local c = karakterler:sub(i, i)
        table.insert(tablo, { target = onek .. c .. ".png", char = c })
    end
end
ekle("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", "")
ekle("abcdefghijklmnopqrstuvwxyz", "kucuk_")

-- ===== YARDIMCILAR =====
local function okuKod(bolge)
    local ok, metin, bulundu = pcall(charOCRNoFindException, bolge, tablo)
    if ok and bulundu and metin and #metin >= kod_min and #metin <= kod_max then
        return metin
    end
    return nil
end

-- tetikleyiciyi bul, sağındaki bölgeden kodu oku
local function kodAra()
    for _, hedef in ipairs(tetikleyiciler) do
        local ok, m = pcall(function() return DUYURU:exists(hedef, 0) end)
        if ok and m then
            local sag = Region(m:getX() + m:getW() + 4, m:getY() - 6, 420, m:getH() + 12)
            return okuKod(sag)
        end
    end
    return nil
end

local function tikla(resim, yedek)
    local ok, m = pcall(function() return EKRAN:exists(resim, 0) end)
    if ok and m then
        click(m:getCenter())
    else
        click(yedek)
    end
end

-- ===== ANA DÖNGÜ =====
local denenen = {}
toast("Dinliyorum...")

while true do
    local kod = kodAra()
    if kod and not denenen[kod] then
        if kodAra() == kod then          -- iki kez aynı okunduysa al
            denenen[kod] = true
            toast("Kod yakalandı: " .. kod)

            if auto_type then
                tikla("kod_kutusu.png", KUTU)
                wait(0.25)
                type(kod)
                wait(0.2)
            end
            if auto_redeem then
                tikla("redeem_butonu.png", REDEEM)
                toast("Redeem: " .. kod)
            end
            wait(2)
        end
    end
    wait(BEKLE)
end
