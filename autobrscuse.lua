

function drawAutoitemusage()
    love.graphics.setColor(0.5, 0.5, 0.5, 0.5)
    drawCornerBox(230, 10, 500, 30)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("Auto item usage", 400, 10)
    love.graphics.print("(MIGHT BE UNRELIABLE FOR SLOW DEVICES.)", 240, 50)
    love.graphics.setColor(0.5, 0.5, 0.5, 0.5)
    autobrusehitbox = drawCheckbox(
        350,
        120,
        "Auto use Biome Randomizer.",
        shouldusebr,
        {1,1,1, 1},
        -100
    )
    autoscusehitbox = drawCheckbox(
        650,
        120,
        "Auto use Strange Controller.",
        shouldusesc,
        {1,1,1, 1},
        -100
    )

    love.graphics.setColor(1, 1, 1, 1)
end
