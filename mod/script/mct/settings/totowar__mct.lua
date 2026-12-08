require("script._lib.mod.totowar__constant")

-- get_mct() is defined in the Mod Configuration Tool mod
local mct = get_mct()

if mct then
    local mctMod = mct:register_mod(TotoWar__Constant.modName)
    mctMod:set_author("Kefff")
    mctMod:set_description("totowar_mct_description")
    mctMod:set_title("TotoWar mods")

    -- Replacing the default page that lists all the options of all the mods.
    -- A default page needs to exist because by default, the first page always displays all the options of all the pages.
    -- We replace the default page to be able to customize the text of its menu entry and the page layout (1 column instead of 2).
    local defaultSettingsPage = mctMod:get_default_settings_page()
    mctMod:remove_settings_page(defaultSettingsPage)
    mctMod:create_settings_page("TotoWar - All options", 1)                           -- For some reason the key used to identify the page is displayed to the user, but using a localised text does not work

    local totoWarModPage = mctMod:create_settings_page("TotoWar - Global options", 1) -- For some reason the key used to identify the page is displayed to the user, but using a localised text does not work

    -- Debug section
    local debugAndLogsSection = mctMod:add_new_section(
        "totowar_section_debug",
        "totowar_mct_section_title_debug")
    totoWarModPage:assign_section_to_page(debugAndLogsSection)

    local debugEnabledOption = mctMod:add_new_option(
        TotoWar__Constant.optionName_debugEnabled,
        "checkbox")
    debugEnabledOption:set_default_value(TotoWar__Constant.optionDefaultValue_debugEnabled)
    debugEnabledOption:set_text("totowar_mct_option_caption_debugEnabled")
    debugEnabledOption:set_tooltip_text("totowar_mct_option_tooltip_debugEnabled")
    debugAndLogsSection:assign_option(debugEnabledOption)

    local mapRevealedOption = mctMod:add_new_option(
        TotoWar__Constant.optionName_mapRevealed,
        "checkbox")
    mapRevealedOption:set_default_value(TotoWar__Constant.optionDefaultValue_mapRevealed)
    mapRevealedOption:set_text("totowar_mct_option_caption_mapRevealed")
    mapRevealedOption:set_tooltip_text("totowar_mct_option_tooltip_mapRevealed")
    debugAndLogsSection:assign_option(mapRevealedOption)

    -- Logs section
    local logsSection = mctMod:add_new_section(
        "totowar_section_logs",
        "totowar_mct_section_title_logs")
    totoWarModPage:assign_section_to_page(logsSection)

    local logFilesCountOption = mctMod:add_new_option(
        TotoWar__Constant.optionName_logFilesCount,
        "slider")
    logFilesCountOption:slider_set_min_max(1, TotoWar__Constant.optionMaximumValue_logFilesCount)
    logFilesCountOption:slider_set_step_size(1)
    logFilesCountOption:set_default_value(TotoWar__Constant.optionDefaultValue_logFilesCount)
    logFilesCountOption:set_text("totowar_mct_option_caption_logFilesCount")
    logFilesCountOption:set_tooltip_text("totowar_mct_option_tooltip_logFilesCount")
    logsSection:assign_option(logFilesCountOption)
end
