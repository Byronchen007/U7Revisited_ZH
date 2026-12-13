--- Best guess: Manages a shop dialogue for purchasing reagents or potions, handling item selection, pricing, and inventory checks based on the input parameter.
function utility_shopreagents_0956(eventid)
    start_conversation()
    local var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015

    save_answers()
    var_0001 = true
    if eventid == "藥材" then
        var_0002 = {"再看看", "大蒜", "人蔘", "曼陀羅根", "龍葵", "黑珍珠"}
        var_0003 = {0, 842, 842, 842, 842, 842}
        var_0004 = {359, 4, 5, 3, 2, 0}
        var_0005 = {0, 1, 2, 7, 6, 8}
        var_0006 = ""
        var_0007 = {"", " 一瓣", " 一份", " 每份", " 一顆", " 每份"}
    else
        var_0002 = {"再看看", "橘色藥水", "黑色藥水"}
        var_0003 = {0, 340, 340}
        var_0004 = {359, 4, 7}
        var_0005 = {0, 15, 90}
        var_0008 = {"", "a ", "a "}
        var_0007 = {"", " 一瓶", " 一瓶"}
    end
    var_0009 = 0
    var_0010 = 1
    var_0011 = -153
    add_dialogue("「閣下想買些什麼？」")
    while var_0001 do
        var_0012 = utility_select_option_index_1036(var_0002)
        if var_0012 == 1 then
            add_dialogue("「好的。」")
            var_0001 = false
        else
            var_0013 = utility_shop_1051(var_0007[var_0012], var_0005[var_0012], var_0009, var_0002[var_0012], var_0006 or var_0008[var_0012])
            var_0014 = 0
            add_dialogue("\"" .. var_0013 .. " 這價錢你滿意嗎？」")
            var_0015 = ask_yes_no()
            if var_0015 then
                if eventid == "藥材" then
                    add_dialogue("「你想要多少？」")
                    var_0014 = utility_shop_1016(false, 1, 20, var_0005[var_0012], var_0010, var_0004[var_0012], var_0003[var_0012])
                else
                    var_0014 = utility_shop_1016(false, 1, 0, var_0005[var_0012], var_0010, var_0004[var_0012], var_0003[var_0012])
                end
            end
            if var_0014 == 1 then
                add_dialogue("「成交！」")
            elseif var_0014 == 2 then
                add_dialogue("「你不可能拿得動這麼多！」")
            elseif var_0014 == 3 then
                add_dialogue("「你沒有足夠的金幣買這個！」")
            end
            add_dialogue("「還需要別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end