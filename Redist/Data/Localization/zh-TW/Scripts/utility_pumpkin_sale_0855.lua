--- Best guess: Processes a pumpkin-selling transaction, checking inventory and rewarding gold.
function utility_pumpkin_sale_0855()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    save_answers() --- Guess: Saves current answers
    var_0000 = 1
    var_0001 = 1
    add_dialogue("「太好了！你帶了南瓜來給我嗎？」")
    var_0002 = utility_ask_yes_no_1034()
    if var_0002 then
        add_dialogue("「很好！讓我看看你帶來了幾個……」")
        var_0003 = count_objects(-357, 377, -359, 20)
        var_0004 = count_objects(-357, 377, -359, 21)
        var_0005 = var_0003 + var_0004
        if var_0005 == 0 then
            add_dialogue("「可你身上一個南瓜也沒有啊！你簡直跟 Mack 一樣瘋癲！」")
            abort()
        else
            var_0006 = var_0005 // var_0001 * var_0000
            add_dialogue("「太棒了！ " .. var_0005 .. "！這表示我該付給你 " .. var_0006 .. " 枚金幣。拿去吧！我現在就把南瓜收下了！」")
            var_0007 = add_party_items(var_0006, 644, -359, -359, true)
            if var_0007 then
                var_0008 = remove_party_items(var_0003, 377, -359, 20, true)
                var_0008 = remove_party_items(var_0004, 377, -359, 21, true)
                add_dialogue("「隨時歡迎你再回來幫我幹活！」")
                abort()
            else
                add_dialogue("「要是你能輕裝上路，現在就有空手來拿我的金幣了！」")
            end
        end
    else
        add_dialogue("「沒有？那你在我田裡到底在幹什麼？你簡直跟外頭那些沒用的工人一樣一無是處！」")
    end
    restore_answers() --- Guess: Restores saved answers
end