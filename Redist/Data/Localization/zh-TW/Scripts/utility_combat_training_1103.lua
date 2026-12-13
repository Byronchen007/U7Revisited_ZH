--- Best guess: Manages a combat training session, checking player strength and gold, enhancing strength if conditions are met.
function utility_combat_training_1103(P0, P1)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    var_0002 = utility_select_party_member_for_training_1056()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody" (usecode 0x94F).
    var_0003 = utility_get_character_name_1039(var_0002)
    if var_0002 == 0 then
        return
    end
    var_0004 = 3
    var_0005 = utility_check_training_okay_1058(var_0004, var_0002, P0, P1)
    if var_0005 == 0 then
        add_dialogue("跑了一小段路後，他轉過身來說道：「你的體力還不夠呢。若你有意，改日我再為你訓練吧。」")
        return
    elseif var_0005 == 1 then
        var_0006 = count_objects(-357, 644, -359, -359)
        add_dialogue("你收攏身上的金幣清點一番，發現總共有 " .. var_0006 .. " 枚金幣。")
        if var_0006 < P0 then
            add_dialogue("「看來你目前的金幣還不夠支付訓練費用。」")
            return
        end
    elseif var_0005 == 2 then
        add_dialogue("小跑了一陣後，他轉過身來說道：「你已經和我一樣強壯了！恐怕我已沒有什麼能再教你的了。」")
        return
    end
    var_0007 = remove_party_items(P0, 644, -359, -359, true)
    add_dialogue("你支付了 " .. P0 .. " 枚金幣，訓練隨即開始。")
    var_0008 = var_0002 == -356 and "你覺得 " or var_0003 .. " 覺得 "
    var_0009 = var_0002 == -356 and "你已經 " or (is_player_female() and "她 " or "他 ") .. "已經 "
    add_dialogue("對練了半個時辰後， " .. var_0008 .. " 彷彿 " .. var_0009 .. "領悟了如何在戰鬥中更有效地發力。")
    var_000C = utility_get_training_level_1040(0, var_0002)
    if var_000C < 30 then
        utility_init_training_0_3_1044(1, var_0002)
    end
    var_000D = utility_get_training_level_1040(4, var_0002)
    if var_000D < 30 then
        utility_train_combat_skill_1047(2, var_0002)
    end
end