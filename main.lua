local ffi = require("ffi")


local discordimage = love.graphics.newImage("assets/images/discord.png")
local ffi = require("ffi")

ffi.cdef[[
    typedef void* HWND;
    typedef int BOOL;
    
    HWND FindWindowA(const char* lpClassName, const char* lpWindowName);

    typedef long HRESULT;

    HRESULT DwmSetWindowAttribute(
        HWND hwnd,
        unsigned int dwAttribute,
        const void* pvAttribute,
        unsigned int cbAttribute
    );
]]

local user32 = ffi.load("user32")
local dwmapi = ffi.load("dwmapi")
love.filesystem.setRequirePath(love.filesystem.getRequirePath() .. ";?.lua;?/init.lua")
love.filesystem.setCRequirePath(love.filesystem.getCRequirePath() .. ";?.dll")
local http = require("ssl.https")
print("1: main started")
warningtext = "temporaryplaceholder"

local ok, result = pcall(require, "ssl.https")

print("2: require finished")
print("OK:", ok)
print("RESULT:", result)

if not ok then
    error(result)
end
songstate = "play bgm?"
tabmenuX = 5

currentTab = "maincontrols"
function love.run() -- for anyone reading the source code, you may be wondering why i put a 60 fps limit on this, why the fuck would you want 240 fps on a macro app have some common sense dawg.

    if love.load then love.load(arg) end

    if love.timer then love.timer.step() end

    local dt = 0
    local targetFPS = 60
    local minDt = 1 / targetFPS

    return function()
        local frameStartTime = love.timer.getTime()

        if love.event then
            love.event.pump()
            for name, a, b, c, d, e, f in love.event.poll() do
                if name == "quit" then
                    if not love.quit or not love.quit() then
                        return arg or 0
                    end
                end
                love.handlers[name](a, b, c, d, e, f)
            end
        end

        if love.timer then dt = love.timer.step() end

        if love.update then love.update(dt) end

        if love.graphics and love.graphics.isActive() then
            love.graphics.clear(love.graphics.getBackgroundColor())
            love.graphics.origin()
            if love.draw then love.draw() end
            love.graphics.present()
        end

        local frameDuration = love.timer.getTime() - frameStartTime
        if frameDuration < minDt then
            love.timer.sleep(minDt - frameDuration)
        end
    end
end
local fontPaths = {
    regular = "assets/fonts/Sarpanch-Regular.ttf",
    medium = "assets/fonts/Sarpanch-Medium.ttf",
    semibold = "assets/fonts/Sarpanch-SemiBold.ttf",
    bold = "assets/fonts/Sarpanch-Bold.ttf",
    extrabold = "assets/fonts/Sarpanch-ExtraBold.ttf",
    black = "assets/fonts/Sarpanch-Black.ttf"
}


menuHitbox = {
    x = tabmenuX - 5,
    y = 5,
    w = 25,
    h = 22
}

local fonts = {}



local width = 1000
local height = 600
require("functions")
local TESS_PATHS = {
    "C:\\Program Files\\Tesseract-OCR\\tesseract.exe",
    "C:\\Program Files (x86)\\Tesseract-OCR\\tesseract.exe",
}

-- local function findTesseract()
--     -- 1) on PATH?
--     local r = os.execute("tesseract --version >nul 2>&1")
--     if r == true or r == 0 then return "tesseract" end

--     -- 2) default install locations
--     for _, p in ipairs(TESS_PATHS) do
--         local f = io.open(p, "rb")
--         if f then f:close() return p end
--     end
--     return nil
-- end

-- tesseractExe = findTesseract()

-- if not tesseractExe then
--    local choice = love.window.showMessageBox(
--        "Tesseract required",
--        "Tesseract OCR is required for this macro.\nInstall it now with winget?",
--        {"Install", "Cancel", enterbutton = 1, escapebutton = 2},
--        "warning"
--    )

--    if choice == 1 then
--        -- single line, opens its own console window and stays open
--        os.execute('start "Installing Tesseract" cmd /k "winget install --id UB-Mannheim.TesseractOCR --exact --accept-source-agreements --accept-package-agreements"')
--    end
--else
--    print("Tesseract is ready: " .. tesseractExe)
--end
if love.filesystem.getInfo("settings.json") then
    function love.load()
    loadSettings()
    
    fonts.bold20 = love.graphics.newFont(fontPaths.bold, 20)
end

function fontconfig()
    love.graphics.setFont(fonts.bold20)
end
function love.draw()

    love.graphics.clear(0.2,0.2,0.2,0.5)
    fontconfig("bold", 20)
    love.graphics.setColor(1, 1, 1, 1)

    love.graphics.print(
        "Welcome, " .. os.getenv("USERNAME") .. "!",
        750,
        0
    )
        love.graphics.print(
        songstate,
        880,
        30)
songHitbox = {
    x = 880,
    y = 30,
    w = 100,
    h = 25
}


    love.graphics.rectangle("fill", 5, 5, 20, 2)
    love.graphics.rectangle("fill", 5, 5, 2, 20)

    love.graphics.rectangle("fill", width - 25, 5, 20, 2)
    love.graphics.rectangle("fill", width - 7, 5, 2, 20)

    love.graphics.rectangle("fill", 5, height - 7, 20, 2)
    love.graphics.rectangle("fill", 5, height - 25, 2, 20)

    love.graphics.rectangle("fill", width - 25, height - 7, 20, 2)
    love.graphics.rectangle("fill", width - 7, height - 25, 2, 20)


    love.graphics.line(tabmenuX, 10, tabmenuX + 15, 10)
    love.graphics.line(tabmenuX, 16, tabmenuX + 15, 16)
    love.graphics.line(tabmenuX, 22, tabmenuX + 15, 22)
    love.graphics.rectangle("line", tabmenuX - 5, 5, 25, 22)


    love.graphics.setColor(0.5, 0.5, 0.5, 0.5)
    drawCornerBox(
        800,
        60,
        200,
        40
    )
    drawCornerBox(
        tabmenuX - 195,
        5,
        185,
        40
    )
        drawCornerBox(
        tabmenuX - 195, 50,
        185,
        40
    )
        drawCornerBox(
        tabmenuX - 195, 95,
        185,
        40
    )
            drawCornerBox(
        tabmenuX - 195, 140,
        185,
        40
    )
                drawCornerBox(
        tabmenuX - 195, 185,
        185,
        40
    )
                                drawCornerBox(
        tabmenuX - 195, 230,
        185,
        40
    )
                    drawCornerBox(
        tabmenuX - 195, 275,
        185,
        40
    )
                        drawCornerBox(
        tabmenuX - 195, 320,
        185,
        40
    )
                            drawCornerBox(
        tabmenuX - 195, 365,
        185,
        40
    )

    drawCornerBox (warningx - 500, 560, 500, 40)
    drawCornerBox(740,550,250,30)
    
    love.graphics.setColor(0.447, 0.537, 0.855)
        love.graphics.print("join the discord!",750,550)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(discordimage,925,547,0,0.070,0.070 )


    love.graphics.print(
        "Main controls",
        tabmenuX - 180,
        10
    )
    love.graphics.print("Save settings?",
        825,
        65 

    )
        love.graphics.print(
        "Webhook",
        tabmenuX - 180,
        55
    )
            love.graphics.print(
        "Aura detection",
        tabmenuX - 180,
        100
    )
                love.graphics.print(
        "Biome detection",
        tabmenuX - 185,
        145
    )
                    love.graphics.print(
        "Fishing (soon)",
        tabmenuX - 185,
        190
    )
                        love.graphics.print(
        "Auto item usage",
        tabmenuX - 185,
        235
    )
                        love.graphics.print(
        "Credits",
        tabmenuX - 185,
        280
    )
                            love.graphics.print(
        "Licenses",
        tabmenuX - 185,
        325
    )
                                love.graphics.print(
        "Changelogs",
        tabmenuX - 185,
        370
    )
                                love.graphics.print(
        warningtext,
        warningx - 490,
        565
    )
    
    if currentTab == "maincontrols" then
                require("maincontrols")
        drawMainControls()


    elseif currentTab == "webhook" then
                require("webhook")
        drawWebhook()

    elseif currentTab == "aura" then
                require("aura")
        drawAura()

    elseif currentTab == "biome" then

        drawBiome()
        
    elseif currentTab == "fishing" then
        require("fishing")
        drawFishing()
        
    elseif currentTab == "credits" then
        require("credits")
        drawCredits()
        
    elseif currentTab == "licenses" then
        require("licenses")
        drawLicenses()
    elseif currentTab == "autobrscuse" then
        require("autobrscuse")
        drawAutoitemusage()
    elseif currentTab == "changelog" then
        require("changelog")
        drawChangelog()
    end
end
        require("biome")

else
    require("room_dogcheck")
end





