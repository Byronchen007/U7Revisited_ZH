--- Best guess: Manages a dialogue for exchanging eggs for gold, checking the player's inventory and handling payment or rejection.
function utility_eggs_for_gold_0952()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    save_answers()
    var_0000 = 1
    var_0001 = 1
    add_dialogue("「太好了！你帶了些雞蛋給我嗎？」")
    var_0002 = ask_yes_no()
    if not var_0002 then
        add_dialogue("「很好！讓我看看你有多少顆……」")
        var_0003 = count_objects(24, 359, 377, 357)
        if var_0003 == 0 then
            add_dialogue("「但你身上連一顆也沒有！你這是在浪費我的時間！」")
            return
        end
        var_0004 = var_0003 / var_0001 * var_0000
        add_dialogue("「太棒了！ " .. var_0003 .. "！這表示我欠你 " .. var_0004 .. " 枚金幣。拿去吧！這些雞蛋我現在就收下了！」")
        var_0005 = add_party_items(true, 359, 359, 644, var_0004)
        if var_0005 then
            var_0006 = remove_party_items(true, 24, 359, 377, var_0003)
            add_dialogue("「隨時歡迎回來為我效力！」")
            return
        else
            add_dialogue("「如果你身上的行囊輕便些，就有空手來拿我的金幣了！」")
        end
    else
        add_dialogue("「沒有？那你對我的雞群做了什麼？難道你是個專對家禽下手的變態嗎？」")
    end
    restore_answers()
    return
end