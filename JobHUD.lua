
_addon.name = 'JobHUD'
_addon.author = 'Apolidor'
_addon.version = '0.2'
_addon.description = 'Custom FFXI HUD background and job display'

local images = require('images')
local texts = require('texts')
local config = require('config')

-- ==========================================
-- SETTINGS
-- ==========================================

local defaults = {
    x = 100,
    y = 200,

    width = 377,
    height = 180,

    opacity = 255,

    main_offset_x = 24,
    main_offset_y = 10,

    sub_offset_x = 220,
    sub_offset_y = 10,

    font = 'Arial',
    font_size = 12,

    text_color = {
        red = 240,
        green = 255,
        blue = 255,
    },

    stroke = {
        width = 2,
        red = 6,
        green = 45,
        blue = 84,
        alpha = 200,
    },
}

local settings = config.load(defaults)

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
            fit = false,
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

local text_style = {
    bg = {
        visible = false,
    },

    flags = {
        draggable = false,
        bold = false,
    },

    text = {
        font = settings.font,
        size = settings.font_size,
        red = settings.text_color.red,
        green = settings.text_color.green,
        blue = settings.text_color.blue,
        alpha = 255,

        stroke = {
            width = settings.stroke.width,
            red = settings.stroke.red,
            green = settings.stroke.green,
            blue = settings.stroke.blue,
            alpha = settings.stroke.alpha,
        },
    },
}

local main_text = texts.new('', {
    pos = {
        x = x + settings.main_offset_x,
        y = y + settings.main_offset_y,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local sub_text = texts.new('', {
    pos = {
        x = x + settings.sub_offset_x,
        y = y + settings.sub_offset_y,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

-- ==========================================
-- STATUS TEXTBOXES
-- ==========================================

local gear_text = texts.new('Gear: Unknown', {
    pos = {
        x = x + 10,
        y = y + 35,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local weapon_text = texts.new('Weapon: Unknown', {
    pos = {
        x = x + 10,
        y = y + 50,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local other_text = texts.new('Other: Unknown', {
    pos = {
        x = x + 10,
        y = y + 65,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local maru_text = texts.new('Maru: Unknown', {
    pos = {
        x = x + 10,
        y = y + 95,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local follow_text = texts.new('Follow: Unknown', {
    pos = {
        x = x + 10,
        y = y + 110,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local attack_text = texts.new('Attack: Unknown', {
    pos = {
        x = x + 75,
        y = y + 110,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local mount_text = texts.new('Mount: Unknown', {
    pos = {
        x = x + 10,
        y = y + 125,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

local Interact_text = texts.new('NpcInt: Unknown', {
    pos = {
        x = x + 75,
        y = y + 125,
    },
    bg = text_style.bg,
    flags = text_style.flags,
    text = text_style.text,
})

gear_text:show()
weapon_text:show()
other_text:show()
maru_text:show()
follow_text:show()
attack_text:show()
Interact_text:show()
mount_text:show()
-- ==========================================
-- POSITION UPDATE
-- ==========================================

local function update_positions()

    bg_top:pos(x, y)
    bg_mid:pos(x, y + cap)
    bg_bottom:pos(x, y + h - cap)

    main_text:pos(
        x + settings.main_offset_x,
        y + settings.main_offset_y
    )

    sub_text:pos(
        x + settings.sub_offset_x,
        y + settings.sub_offset_y
    )

    gear_text:pos(
    x + 24,
    y + 65
    )

    weapon_text:pos(
        x + 24,
        y + 85
    )

end

-- ==========================================
-- GROUP DRAG
-- ==========================================

local dragging = false
local drag_offset_x = 0
local drag_offset_y = 0

windower.register_event('mouse', function(event, mouse_x, mouse_y, delta, blocked)

    if blocked then
        return
    end

    -- Linke Maustaste gedrückt
    if event == 1 then

        if mouse_x >= x and mouse_x <= x + w
        and mouse_y >= y and mouse_y <= y + h then

            dragging = true

            drag_offset_x = mouse_x - x
            drag_offset_y = mouse_y - y

            return true
        end

    -- Maus bewegen
    elseif event == 0 then

        if dragging then

            x = mouse_x - drag_offset_x
            y = mouse_y - drag_offset_y

            update_positions()

            return true
        end

    -- Maustaste losgelassen
    elseif event == 2 then

        if dragging then

            dragging = false

            -- Position dauerhaft speichern
            settings.x = x
            settings.y = y

            config.save(settings)

            windower.add_to_chat(207,
                '[JobHUD] Position saved.')

            return true
        end

    end

    return false
end)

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
-- VISIBILITY
-- ==========================================

local function set_visibility(state)

    if state then

        bg_top:show()
        bg_mid:show()
        bg_bottom:show()

        update_jobs()

        windower.add_to_chat(207, '[JobHUD] Shown')

    else

        bg_top:hide()
        bg_mid:hide()
        bg_bottom:hide()

        main_text:hide()
        sub_text:hide()

        windower.add_to_chat(207, '[JobHUD] Hidden')

    end
end

local function format_flag(value)
    value = tostring(value or 'Unknown')

    if value:lower() == 'on' then
        return '\\cs(255,220,80)' .. value .. '\\cr'
    end

    return value
end

-- ==========================================
-- EVENTS
-- ==========================================

windower.register_event('load', function()

    if windower.ffxi.get_info().logged_in then
        update_jobs()
    end

    coroutine.schedule(function()
        windower.send_command('lua r InvTracker')        
        windower.send_command('lua r GilTracker')
        windower.send_command('lua r EquipViewer')
        windower.send_command('lua r gearinfo')
        windower.send_command('lua r gearswap')
        windower.send_command('lua r mule')
    end, 2)

end)

windower.register_event('login', update_jobs)
windower.register_event('job change', update_jobs)

windower.register_event('logout', function()
    set_visibility(false)
end)

windower.register_event('addon command', function(command, ...)

    command = (command or ''):lower()

    local args = {...}

    if command == 'show' then

        set_visibility(true)

    elseif command == 'hide' then

        set_visibility(false)

elseif command == 'status' then

    local gear = args[1] or 'Unknown'
    local weapon = args[2] or 'Unknown'
    local other = args[3] or 'none'

    gear_text:text('Gear: \\cs(255,220,80)' .. gear .. '\\cr')
    weapon_text:text('Weapon: \\cs(255,220,80)' .. weapon .. '\\cr')
    other_text:text('Other: \\cs(255,220,80)' .. other .. '\\cr')

    gear_text:show()
    weapon_text:show()
    other_text:show()

elseif command == 'mule' then

    local maru = args[1] or 'Unknown'
    local follow = args[2] or 'Unknown'
    local attack = args[3] or 'Unknown'
    local interact = args[4] or 'Unknown'
    local mount = args[5] or 'Unknown'

    maru_text:text('Maru: ' .. format_flag(maru))
    follow_text:text('Follow: ' .. format_flag(follow))
    attack_text:text('Attack: ' .. format_flag(attack))
    Interact_text:text('NpcInt: ' .. format_flag(interact))
    mount_text:text('Mount: ' .. format_flag(mount))

    maru_text:show()
    follow_text:show()
    attack_text:show()
    Interact_text:show()
    mount_text:show()

else

    windower.add_to_chat(207,
        '[JobHUD] Commands: show / hide / status / mule')

end

end)

-- ==========================================
-- UNLOAD
-- ==========================================

windower.register_event('unload', function()

    main_text:destroy()
    sub_text:destroy()
    other_text:destroy()

    bg_top:destroy()
    bg_mid:destroy()
    bg_bottom:destroy()

end)
