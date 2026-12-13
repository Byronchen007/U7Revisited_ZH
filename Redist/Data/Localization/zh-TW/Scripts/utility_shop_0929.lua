--- Best guess: Manages a shop dialogue for purchasing adventuring gear, handling item selection, pricing, and inventory checks with quantity prompts.
function utility_shop_0929()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "火把", "油瓶", "背包", "開鎖器", "火藥桶", "水壺", "砲彈"}
    var_0003 = {0, 595, 782, 801, 627, 704, 6, 703}
    var_0004 = {0, 4, 60, 13, 10, 30, 3, 10}
    var_0005 = {"", "a ", "", "a ", "a ", "a ", "a ", ""}
    var_0006 = {0, 0, 1, 0, 0, 0, 0, 1}
    var_0007 = {"", "", " 每一打", "", "", "", "", " 每個"}
    var_0008 = 359
    var_0009 = 1
    add_dialogue("「你想買些什麼？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「好吧， " .. var_0000 .. ".\"")
            var_0001 = false
        else
            var_0011 = utility_shop_1051(var_0007[var_0010], var_0004[var_0010], var_0006[var_0010], var_0002[var_0010], var_0005[var_0010])
            var_0012 = 0
            if var_0003[var_0010] == 782 or var_0003[var_0010] == 595 or var_0003[var_0010] == 627 then
                add_dialogue("^" .. var_0011 .. " 你同意嗎？")
                var_0013 = ask_yes_no()
                if var_0013 then
                    if var_0003[var_0010] == 782 then
                        add_dialogue("「你想要買幾打？」")
                    else
                        add_dialogue("「你想要買多少個？」")
                    end
                    var_0012 = utility_shop_1016(true, 1, 20, var_0004[var_0010], var_0009, var_0008, var_0003[var_0010])
                end
            else
                add_dialogue("^" .. var_0011 .. "。這樣你能接受嗎？")
                var_0014 = ask_yes_no()
                if var_0014 then
                    var_0012 = utility_shop_1016(true, 1, 0, var_0004[var_0010], var_0009, var_0008, var_0003[var_0010])
                end
            end
            if var_0012 == 1 then
                add_dialogue("「很好， " .. var_0000 .. ".\"")
            elseif var_0012 == 2 then
                add_dialogue("「可是， " .. var_0000 .. "，你根本拿不動那麼多東西！」")
            elseif var_0012 == 3 then
                add_dialogue("「抱歉，你的金幣不夠買這些！」")
            end
            add_dialogue("「還想再買點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end