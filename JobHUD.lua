
_addon.name = 'JobHUD'
_addon.author = 'Apolidor'
_addon.version = '0.1'
_addon.description = 'Custom FFXI HUD background and job display'

require('images')
require('texts')

-- ==========================================
-- SETTINGS
-- ==========================================

local settings = {
    x = 100,
    y = 200,

    width = 377,
    height = 180,

    opacity = 255,

    font = 'Arial',
    font_size = 12,

    text_color = {
        red = 255,
        green = 255,
        blue = 255,
    },
}

-- ==========================================
-- BACKGROUND
-- ==========================================

local x = settings.x
local y = settings.y
local w = settings.width
local h = settings.height

local cap = 21

local function create_background(file, px, py, pw, ph)
    local img = images.new({
        pos = {x = px, y = py},
        size = {width = pw, height = ph},
        color = {
            alpha = settings.opacity,
            red = 255,
            green = 255,
            blue = 255,
        },
        texture = {
            path = windower.addon_path .. 'assets/' .. file,
            fit = true,
        },
        draggable = false,
    })

    img:show()
    return img
end

local bg_mid = create_background(
    'BgMid.png',
    x, y + cap,
    w, h - (cap * 2)
)

local bg_top = create_background(
    'BgTop.png',
    x, y,
    w, cap
)

local bg_bottom = create_background(
    'BgBottom.png',
    x, y + h - cap,
    w, cap
)

-- ==========================================
-- JOB DISPLAY
-- ==========================================

local text_settings = {
    pos = {
        x = x + 8,
        y = y + 3,
    },

    bg = {
        visible = false,
    },

    flags = {
        draggable = false,
        bold = true,
    },

    text = {
        font = settings.font,
        size = settings.font_size,
        red = settings.text_color.red,
        green = settings.text_color.green,
        blue = settings.text_color.blue,
        alpha = 255,
    },
}

local main_text = texts.new('', text_settings)

local sub_settings = {
    pos = {
        x = x + 220,
        y = y + 3,
    },

    bg = {
        visible = false,
    },

    flags = {
        draggable = false,
        bold = true,
    },

    text = {
        font = settings.font,
        size = settings.font_size,
        red = settings.text_color.red,
        green = settings.text_color.green,
        blue = settings.text_color.blue,
        alpha = 255,
    },
}

local sub_text = texts.new('', sub_settings)

-- ==========================================
-- UPDATE
-- ==========================================

local function update_jobs()
    local player = windower.ffxi.get_player()

    if not player then
        return
    end

    main_text:text(string.format(
        '%d %s',
        player.main_job_level,
        player.main_job_full:upper()
    ))

    sub_text:text(string.format(
        '%d %s',
        player.sub_job_level or 0,
        (player.sub_job_full or ''):upper()
    ))

    main_text:show()
    sub_text:show()
end

-- ==========================================
-- EVENTS
-- ==========================================

windower.register_event('load', function()
    if windower.ffxi.get_info().logged_in then
        update_jobs()
    end
end)

windower.register_event('login', update_jobs)

windower.register_event('job change', update_jobs)

windower.register_event('logout', function()
    main_text:hide()
    sub_text:hide()
end)

windower.register_event('unload', function()
    main_text:destroy()
    sub_text:destroy()

    bg_top:destroy()
    bg_mid:destroy()
    bg_bottom:destroy()
end)

windower.register_event('addon command', function(command)
    if command == 'show' then
        bg_top:show()
        bg_mid:show()
        bg_bottom:show()
        update_jobs()

    elseif command == 'hide' then
        bg_top:hide()
        bg_mid:hide()
        bg_bottom:hide()
        main_text:hide()
        sub_text:hide()
    end
end)
