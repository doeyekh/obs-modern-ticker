obs = obslua

local visible = true
local show_clock = true
local show_location = true
local location_text = "BANDUNG, JAWA BARAT"
local show_logo = true
local logo_file = "logo.png"
local logo_text = "LIVE CHANNEL"
local logo_transparent_bg = false
local badge_text = "LIVE UPDATE"
local accent_color = "#2563eb"
local speed = 110
local items_text = "Selamat datang di live streaming hari ini!\nJangan lupa klik tombol Like, Share, dan Subscribe untuk mendukung channel ini.\nIkuti update terbaru kami melalui media sosial resmi."

function escape_json(str)
    if not str then return "" end
    str = string.gsub(str, "\\", "\\\\")
    str = string.gsub(str, '"', '\\"')
    str = string.gsub(str, "\r", "")
    str = string.gsub(str, "\n", "\\n")
    return str
end

function write_ticker_data()
    local path = script_path() .. "ticker_data.js"
    local file = io.open(path, "w")
    if file then
        local json = string.format(
            'window.TICKER_DATA = {"visible":%s,"showClock":%s,"showLocation":%s,"location":"%s","showLogo":%s,"logoFile":"%s","logoText":"%s","logoTransparentBg":%s,"badge":"%s","accentColor":"%s","speed":%d,"items":"%s"};',
            tostring(visible),
            tostring(show_clock),
            tostring(show_location),
            escape_json(location_text),
            tostring(show_logo),
            escape_json(logo_file),
            escape_json(logo_text),
            tostring(logo_transparent_bg),
            escape_json(badge_text),
            escape_json(accent_color),
            speed,
            escape_json(items_text)
        )
        file:write(json)
        file:close()
    end
end

function preset_live(props, p)
    badge_text = "LIVE UPDATE"
    accent_color = "#2563eb"
    items_text = "Selamat datang di live streaming hari ini!\nJangan lupa klik tombol Like, Share, dan Subscribe untuk mendukung channel ini.\nTuliskan pertanyaan atau komentar Anda di kolom live chat."
    sync_settings_to_ui()
    write_ticker_data()
    return true
end

function preset_breaking(props, p)
    badge_text = "BREAKING NEWS"
    accent_color = "#dc2626"
    items_text = "LAPORAN LANGSUNG: Pantau terus perkembangan informasi terkini bersama tim redaksi kami.\nTetap ikuti siaran ini untuk pembaruan data dan fakta terbaru di lapangan."
    sync_settings_to_ui()
    write_ticker_data()
    return true
end

function preset_promo(props, p)
    badge_text = "SPECIAL PROMO"
    accent_color = "#d97706"
    items_text = "Dapatkan diskon spesial khusus penonton live streaming hari ini!\nGunakan kode voucher: LIVEHEMAT saat melakukan checkout.\nStok terbatas — promo berakhir saat siaran ditutup."
    sync_settings_to_ui()
    write_ticker_data()
    return true
end

local current_settings = nil
function sync_settings_to_ui()
    if current_settings then
        obs.obs_data_set_string(current_settings, "badge_text", badge_text)
        obs.obs_data_set_string(current_settings, "accent_color", accent_color)
        obs.obs_data_set_string(current_settings, "items_text", items_text)
    end
end

function script_description()
    return "<b>vMix-Style Modern Broadcast Controller</b><br>Kontrol running text, jam digital, lokasi (kiri atas), dan logo (kanan atas) langsung dari OBS."
end

function script_properties()
    local props = obs.obs_properties_create()

    -- Kontrol Visibilitas Utama
    obs.obs_properties_add_bool(props, "visible", "ON AIR: Tampilkan Running Text")
    obs.obs_properties_add_bool(props, "show_clock", "Tampilkan Jam Digital (Kanan Bawah)")

    -- Kontrol Lokasi (Kiri Atas)
    obs.obs_properties_add_bool(props, "show_location", "Tampilkan Lokasi (Pojok Kiri Atas)")
    obs.obs_properties_add_text(props, "location_text", "Nama Lokasi", obs.OBS_TEXT_DEFAULT)

    -- Kontrol Logo (Kanan Atas)
    obs.obs_properties_add_bool(props, "show_logo", "Tampilkan Logo (Pojok Kanan Atas)")
    obs.obs_properties_add_text(props, "logo_file", "Nama File Logo (di folder yang sama)", obs.OBS_TEXT_DEFAULT)
    obs.obs_properties_add_text(props, "logo_text", "Teks Cadangan (Jika file logo kosong)", obs.OBS_TEXT_DEFAULT)
    obs.obs_properties_add_bool(props, "logo_transparent_bg", "Hilangkan Kotak Background Logo")

    -- Preset Cepat
    obs.obs_properties_add_button(props, "btn_live", "Preset 1: Live Stream (Biru)", preset_live)
    obs.obs_properties_add_button(props, "btn_breaking", "Preset 2: Breaking News (Merah)", preset_breaking)
    obs.obs_properties_add_button(props, "btn_promo", "Preset 3: Special Promo (Oranye)", preset_promo)

    -- Konten Ticker
    obs.obs_properties_add_text(props, "badge_text", "Label Badge Kiri", obs.OBS_TEXT_DEFAULT)
    obs.obs_properties_add_text(props, "accent_color", "Warna Aksen (Hex)", obs.OBS_TEXT_DEFAULT)
    obs.obs_properties_add_int_slider(props, "speed", "Kecepatan Jalan (px/detik)", 40, 250, 5)
    obs.obs_properties_add_text(props, "items_text", "Daftar Teks (Enter = Poin Baru)", obs.OBS_TEXT_MULTILINE)

    return props
end

function script_defaults(settings)
    obs.obs_data_set_default_bool(settings, "visible", true)
    obs.obs_data_set_default_bool(settings, "show_clock", true)
    obs.obs_data_set_default_bool(settings, "show_location", true)
    obs.obs_data_set_default_string(settings, "location_text", "BANDUNG, JAWA BARAT")
    obs.obs_data_set_default_bool(settings, "show_logo", true)
    obs.obs_data_set_default_string(settings, "logo_file", "logo.png")
    obs.obs_data_set_default_string(settings, "logo_text", "LIVE CHANNEL")
    obs.obs_data_set_default_bool(settings, "logo_transparent_bg", false)
    obs.obs_data_set_default_string(settings, "badge_text", "LIVE UPDATE")
    obs.obs_data_set_default_string(settings, "accent_color", "#2563eb")
    obs.obs_data_set_default_int(settings, "speed", 110)
    obs.obs_data_set_default_string(settings, "items_text", items_text)
end

function script_update(settings)
    current_settings = settings
    visible = obs.obs_data_get_bool(settings, "visible")
    show_clock = obs.obs_data_get_bool(settings, "show_clock")
    show_location = obs.obs_data_get_bool(settings, "show_location")
    location_text = obs.obs_data_get_string(settings, "location_text")
    show_logo = obs.obs_data_get_bool(settings, "show_logo")
    logo_file = obs.obs_data_get_string(settings, "logo_file")
    logo_text = obs.obs_data_get_string(settings, "logo_text")
    logo_transparent_bg = obs.obs_data_get_bool(settings, "logo_transparent_bg")
    badge_text = obs.obs_data_get_string(settings, "badge_text")
    accent_color = obs.obs_data_get_string(settings, "accent_color")
    speed = obs.obs_data_get_int(settings, "speed")
    items_text = obs.obs_data_get_string(settings, "items_text")
    write_ticker_data()
end

function script_load(settings)
    current_settings = settings
    script_update(settings)
end