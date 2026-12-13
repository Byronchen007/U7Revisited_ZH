--- Best guess: Manages a shop dialogue for purchasing magical reagents, handling item selection, pricing, and inventory checks with a casual tone.
function utility_shopreagents_0964()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "大蒜", "血苔", "蜘蛛絲", "曼陀羅根", "龍葵"}
    var_0002 = {0, 842, 842, 842, 842, 842}
    var_0003 = {359, 4, 1, 6, 3, 2}
    var_0004 = {0, 2, 3, 3, 5, 5}
    add_dialogue("「你想買些什麼？」")
    while var_0000 do
        var_0005 = utility_select_option_index_1036(var_0001)
        if var_0005 == 1 then
            add_dialogue("「好。」")
            var_0000 = false
        else
            var_0006 = ""
            var_0007 = 0
            var_0008 = ""
            var_0009 = 1
            var_0010 = utility_shop_1051(var_0008, var_0004[var_0005], var_0007, var_0001[var_0005], var_0006)
            var_0011 = 0
            add_dialogue("^" .. var_0010 .. " 沒問題吧？")
            var_0012 = ask_yes_no()
            if var_0012 then
                add_dialogue("「你想要多少份？」")
                var_0011 = utility_shop_1016(true, 1, 20, var_0004[var_0005], var_0009, var_0003[var_0005], var_0002[var_0005])
            end
            if var_0011 == 1 then
                add_dialogue("「成交！」")
            elseif var_0011 == 2 then
                add_dialogue("「你不可能帶得動那麼多東西！」")
            elseif var_0011 == 3 then
                add_dialogue("「你沒有足夠的金幣買那個！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
    return
end