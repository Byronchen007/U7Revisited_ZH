--- Best guess: Manages a combat training session with Markus, teaching sword techniques and potentially increasing combat ability, with gold and experience checks.
function utility_training_markus_0957(cost_to_train, stat_to_train)
    local npc_name, npc_id, npc_reference, training_points_required, var_0006, party_gold, var_0008, var_0009
    training_points_required = 1
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody" (usecode 0x8BD).
    npc_id = utility_select_party_member_for_training_1056()
    npc_name = utility_get_character_name_1039(npc_id)
    if npc_id == 0 then
        return
    end
    if npc_id == -356 then
        npc_reference = "你"
    else
        npc_reference = npc_name
    end
    var_0006 = utility_check_training_okay_1058(training_points_required, npc_id, cost_to_train, stat_to_train)
    if var_0006 == 0 then
        add_dialogue("「恐怕你目前的實戰經驗還不足以接受訓練。若你能擇日再來，我會非常樂意為你提供指導。」")
        return
    elseif var_0006 == 1 then
        party_gold = get_party_gold()
        add_dialogue("你收攏金幣並清點了一番，總共有 " .. party_gold .. " 枚金幣。")
        if party_gold < cost_to_train then
            add_dialogue("Markus 伸了個懶腰，聳聳肩說道：「真遺憾，你的金幣似乎付不起我的學費。等你在各地搜刮到足夠的財富後再來吧……」")
            return
        end
    end
    add_dialogue("你支付了 " .. cost_to_train .. " 枚金幣，訓練隨即展開。")
    if var_0006 == 2 then
        add_dialogue("Markus 眨了眨眼，似乎從百無聊賴中回過神來。「你的造詣已經和我一樣高深了！在這裡你已經沒有什麼可學的了。」")
        add_dialogue("Markus 將金幣退還給你。")
        return
    end
    var_0008 = remove_party_gold(cost_to_train)
    add_dialogue("「好吧，」Markus 強忍著一個哈欠說道。「我們開始吧。」")
    add_dialogue("Markus 握緊長劍，面向 " .. npc_reference .. "。他給了 " .. npc_reference .. " 幾個關於站姿與重心的指點，接著示範了幾招刺擊動作。")
    add_dialogue("沒過多久， " .. npc_reference .. " 與教頭便持械你來我往地過起招來。他顯然對此道駕輕就熟，這番實戰經驗對 " .. npc_reference .. ".")
    add_dialogue("訓練結束後，可以明顯感受到戰鬥能力有所提升。")
    var_0009 = utility_get_training_level_1040(4, npc_id)
    if var_0009 < 30 then
        utility_train_combat_skill_1047(1, npc_id)
    end
    return
end