--[[----------------------------------------------------------------------------
ShowLogLocation.lua
Diagnostic script to show where the plain text log file is located

This helps troubleshoot logging issues by showing exactly where the plugin
writes its log file. Unlike LrLogger which creates binary files, we use
plain text logging that can be opened in any text editor.
--------------------------------------------------------------------------------]]

local LrDialogs = import 'LrDialogs'
local LrPathUtils = import 'LrPathUtils'
local LrFileUtils = import 'LrFileUtils'
local LrDate = import 'LrDate'

-- Get the standard documents folder path
-- This should match the location used in FilmPreviewMain.lua
local docsPath = LrPathUtils.getStandardFilePath('documents')

-- Build the expected log file path
local logFilePath = nil
if docsPath then
    logFilePath = LrPathUtils.child(docsPath, 'FilmPreview.log')
else
    logFilePath = 'Unknown (Documents folder not found)'
end

-- Check if the log file exists
local fileExists = false
local fileSize = 0
if docsPath and logFilePath then
    fileExists = LrFileUtils.exists(logFilePath)
    if fileExists then
        local fileAttrs = LrFileUtils.fileAttributes(logFilePath)
        if fileAttrs then
            fileSize = fileAttrs.fileSize or 0
        end
    end
end

-- Build the diagnostic message
local message = 'FILM PREVIEW LOG FILE LOCATION\n' ..
    '================================\n\n' ..
    'Format: Plain Text (readable in any text editor)\n\n' ..
    'Documents Folder:\n' ..
    tostring(docsPath) .. '\n\n' ..
    'Log File Path:\n' ..
    tostring(logFilePath) .. '\n\n' ..
    'File Status: ' .. (fileExists and '✓ EXISTS' or '✗ NOT FOUND') .. '\n'

if fileExists then
    -- Show file details
    message = message .. '\nFile Size: ' .. tostring(fileSize) .. ' bytes\n\n' ..
        'TO VIEW THE LOG:\n' ..
        '1. Navigate to the path shown above\n' ..
        '2. Open FilmPreview.log in Notepad, VS Code, or any text editor\n' ..
        '3. Look for ERROR or WARN messages\n\n' ..
        'The log contains timestamps and detailed information about\n' ..
        'what the plugin is doing at each step.'
else
    -- File doesn't exist - provide guidance
    message = message .. '\n\nThe log file has not been created yet.\n\n' ..
        'This could mean:\n' ..
        '• The plugin has not been run since the last update\n' ..
        '• There may be a permissions issue preventing file creation\n\n' ..
        'NEXT STEPS:\n' ..
        '1. Try running "Create Preview Collection from Folder"\n' ..
        '2. Check the path above again\n' ..
        '3. If still missing, check folder permissions in:\n' ..
        '   ' .. tostring(docsPath)
end

-- Also write to the log file to test if we can
if docsPath and logFilePath then
    local testSuccess = pcall(function()
        local timestamp = LrDate.timeToUserFormat(LrDate.currentTime(), '%Y-%m-%d %H:%M:%S')
        local file = io.open(logFilePath, 'a')
        if file then
            file:write('[' .. timestamp .. '] [INFO] Log location diagnostic tool was run\n')
            file:close()
        end
    end)

    if testSuccess then
        message = message .. '\n\n✓ Successfully wrote a test line to the log file.'
    else
        message = message .. '\n\n✗ Unable to write to the log file (permissions issue?).'
    end
end

-- Show the diagnostic information
LrDialogs.message('Log File Location', message, 'info')
