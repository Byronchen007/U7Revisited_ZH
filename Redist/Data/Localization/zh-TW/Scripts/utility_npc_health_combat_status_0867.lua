--- Usecode Func0863: Iolo's Bows shop (Coop in Britain, "buy").
--- Rewritten from the original usecode; the earlier conversion of this
--- function was unrelated code, so Coop's "buy" did nothing.
--- Bows sell singly; arrows and bolts sell by the dozen (asks how many).
function utility_npc_health_combat_status_0867()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "弓", "十字弩", "三連弩", "箭矢", "弩箭"}
    var_0002 = {0, 597, 598, 647, 722, 723}
    var_0003 = -359
    var_0004 = {0, 40, 125, 400, 25, 30}
    var_0005 = {"", "a ", "a ", "a ", "", ""}
    var_0006 = {0, 0, 0, 0, 1, 1}
    var_0007 = {"", "", "", "", " 每一打", " 每一打"}
    var_0008 = {0, 1, 1, 1, 12, 12}
    add_dialogue("「閣下想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「好。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009])
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 閣下還想買嗎？」")
            var_000C = ask_yes_no()
            if var_000C then
                if var_0002[var_0009] == 722 or var_0002[var_0009] == 723 then
                    add_dialogue("「閣下想要幾打？」")
                    var_000B = utility_shop_1016(true, 1, 20, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009])
                else
                    var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009])
                end
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「閣下絕不可能攜帶這麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「閣下身上的金幣不足以購買此物！」")
            end
            add_dialogue("「閣下還需要其他東西嗎？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
end
