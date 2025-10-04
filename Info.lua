--[[----------------------------------------------------------------------------
Info.lua
Film Preview Plugin for Adobe Lightroom Classic

Plugin manifest file that defines:
- SDK version compatibility
- Plugin metadata (name, version, identifier)
- Menu items and their locations

TROUBLESHOOTING NOTE:
This version adds menu items in MULTIPLE locations to help diagnose
where they appear in your version of Lightroom:
1. Library > Plug-in Extras
2. File > Plug-in Extras

Look for "Create Preview Collection from Folder" in both places!
--------------------------------------------------------------------------------]]

return {
    -- Plugin version
    VERSION = {
        major = 1,
        minor = 2,
        revision = 2,
    },

    -- SDK version - using 10.0 for maximum compatibility
    -- This should work with Lightroom Classic 9.0 and newer
    LrSdkVersion = 10.0,
    LrSdkMinimumVersion = 6.0,

    -- Unique identifier (must be globally unique)
    LrToolkitIdentifier = 'com.filmpreview.lrplugin',

    -- Plugin name (appears in Plugin Manager)
    LrPluginName = 'Film Preview Collection Creator',

    -- Optional info URL
    LrPluginInfoUrl = '',

    -- Plugin info provider for settings UI in Plugin Manager
    LrPluginInfoProvider = 'PluginInfoProvider.lua',

    -- Menu item in Library module (Library > Plug-in Extras)
    -- This is where it SHOULD appear based on our use case
    LrLibraryMenuItems = {
        {
            title = 'Create Preview Collection from Folder',
            file = 'FilmPreviewMain.lua',
            -- Removed enabledWhen to always show the menu item
            -- The plugin itself will check if conditions are right
        },
        {
            title = 'Show Log File Location...',
            file = 'ShowLogLocation.lua',
        },
    },

    -- ALSO add to File > Plug-in Extras menu for troubleshooting
    -- If you see the menu here but not in Library menu, we know
    -- there's something specific about LrLibraryMenuItems
    LrExportMenuItems = {
        {
            title = 'Create Preview Collection from Folder (File Menu)',
            file = 'FilmPreviewMain.lua',
        },
        {
            title = 'Show Log File Location...',
            file = 'ShowLogLocation.lua',
        },
    },
}
