--- Dell's armor shop (Trinsic). Restored from func_0873 after rename loss.
--- Same purchase pattern as utility_shopweapons_0882.
function utility_shoparmor_0873()
    local shopping = true
    local options = {
        "「你想買些什麼？」",
        "皮甲 - 40 G",
        "鎖子護腿 - 70 G",
        "皮護腿 - 25 G",
        "木盾 - 15 G",
        "皮盔 - 25 G",
        "再看看"
    }
    -- Shapes: leather armour, chain legs, leather legs, wooden shield, leather helm
    local shapes = {569, 575, 574, 572, 1004, 0}
    local prices = {40, 70, 25, 15, 25, 0}
    -- For the confirmation line (articles as in the original, func_0873).
    local names = {"皮甲", "鎖子護腿", "皮護腿", "一面木盾", "一頂皮盔"}

    while shopping do
        local choice = get_purchase_option(options)
        if choice == 0 then
            add_dialogue("「好。」")
            shopping = false
        else
            -- UI inserts answers in reverse; map back to 1-based shape index (5 items).
            choice = 6 - choice
            if choice < 1 or choice > 5 or shapes[choice] == 0 then
                add_dialogue("「好。」")
                shopping = false
            else
                local amount = 1
                if not ask_yes_no("\"" .. names[choice] .. " ，共 " .. prices[choice] .. " 枚金幣，這樣可以嗎？」") then
                    amount = 0
                end
                local result = purchase_object(shapes[choice], 0, prices[choice], amount)
                if result == 0 then
                    add_dialogue("「好。」")
                elseif result == 1 then
                    add_dialogue("「很好，總算有點進展了！」")
                elseif result == 2 then
                    add_dialogue("「你兩手都拿滿了，蠢貨！」")
                elseif result == 3 then
                    add_dialogue("「你身上連足夠的金幣都沒有，竟敢來我店裡買東西，真是好大的膽子！」")
                end
                shopping = ask_yes_no("「今天還需要別的東西嗎？」")
            end
        end
    end
end

func_0873 = utility_shoparmor_0873
