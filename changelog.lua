local changelogText = love.filesystem.read("changelog.txt")
local changelogScroll = 0

function drawChangelog()
               drawCornerBox(235,75,490,485)
    love.graphics.setColor(0.5, 0.5, 0.5, 0.5)
    drawCornerBox(230, 10, 500, 30)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("CHANGELOG", 400, 10)

    love.graphics.setScissor(230, 80, 500, 470)
 
    love.graphics.printf(
        changelogText,
        240,
        80 - changelogScroll,
        480
    )


    love.graphics.setScissor()

end

function love.wheelmoved(x, y)
    if currentTab ~= "changelog" then
        return
    end

    changelogScroll = changelogScroll - y * 30

    if changelogScroll < 0 then
        changelogScroll = 0
    end
end
function releaseChangelog()
    changelogText = ""
end