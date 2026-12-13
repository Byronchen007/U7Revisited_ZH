--- Best guess: Manages flour delivery, counting sacks and rewarding gold if sufficient.
function utility_flour_delivery_reward_1096()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = 4
    var_0001 = 1
    add_dialogue("「太好了！你帶了麵粉給我嗎？」")
    var_0002 = get_dialogue_choice() --- Guess: Gets dialogue choice
    if not var_0002 then
        add_dialogue("「沒有？那你真是個只會『發麵』發呆的懶漢！哈哈哈！」")
    else
        add_dialogue("「很好！讓我看看你有幾袋……」")
        var_0003 = check_object_ownership(14, 359, 863, 357) --- Guess: Checks item ownership
        var_0004 = check_object_ownership(15, 359, 863, 357) --- Guess: Checks item ownership
        if var_0003 == 0 or var_0004 == 0 then
            add_dialogue("「但你身上連一袋也沒有！想耍我嗎？給我滾出我的店鋪！」")
            abort() --- Guess: Aborts script
        end
        var_0005 = var_0003 + math.floor(var_0004 / var_0001) * var_0000
        add_dialogue("「上好的麵粉！ " .. var_0003 .. "！這表示我欠你 " .. var_0005 .. " 枚金幣。拿去吧！這些麵粉我現在就收下了！」")
        var_0006 = add_object_to_inventory(true, 359, 644, var_0005, 359) --- Guess: Adds item to inventory
        if not var_0006 then
            add_dialogue("「如果你身上的行囊輕便些，就有空手來拿我的金幣了！」")
        else
            var_0007 = remove_object_from_inventory(true, 14, 359, 863, var_0003) --- Guess: Removes item from inventory
            var_0008 = remove_object_from_inventory(true, 15, 359, 863, var_0004) --- Guess: Removes item from inventory
            add_dialogue("「隨時歡迎回來為我效力！」")
            abort() --- Guess: Aborts script
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end