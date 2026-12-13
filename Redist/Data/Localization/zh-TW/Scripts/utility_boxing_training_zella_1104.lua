--- Boxing training with Zella. Usecode 0x950.
---@param training_cost integer The gold cost for the training session
---@param max_stat_value integer The stat checked by the training check
function utility_boxing_training_zella_1104(training_cost, max_stat_value)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0011, var_0012

    start_conversation()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    var_0002 = utility_select_party_member_for_training_1056()
    var_0003 = utility_get_character_name_1039(var_0002)
    -- The original takes a companion's he/she from the Avatar's gender.
    var_0004 = is_player_female()
    if var_0002 == -356 then
        var_0003 = "你"
        var_0005 = "你"
        var_0006 = "模仿"
        var_0007 = "領悟"
        var_0008 = "你"
        var_0009 = "你"
        var_000A = "感覺"
        var_000B = "已"
        var_000C = "學會"
    else
        if var_0004 then
            var_0005 = "她"
            var_0009 = "她"
        else
            var_0005 = "他"
            var_0009 = "他"
        end
        var_0006 = "模仿"
        var_0007 = "領悟"
        var_0008 = "他們"
        var_000A = "感覺"
        var_000B = "已"
        var_000C = "學會"
    end
    if var_0002 == 0 then
        return
    end
    var_000D = 2
    var_000E = utility_check_training_okay_1058(var_000D, var_0002, training_cost, max_stat_value)
    if var_000E == 0 then
        add_dialogue("「看來你目前的實戰經驗尚不足以在此受訓。等你累積更多經驗後再回來，我便能指點你了。」")
        return
    elseif var_000E == 1 then
        var_000F = count_objects(-357, 644, -359, -359)
        add_dialogue("你清點了身上的金幣，共有 " .. var_000F .. " 枚金幣。")
        if var_000F < training_cost then
            add_dialogue("「看來你身上的金幣似乎不足以在此受訓。等你的荷包充實些之後再回來吧……」")
            return
        end
    elseif var_000E == 2 then
        add_dialogue("「看來你的身手已經與我不分軒輊了！恐怕這裡已經沒有能再教給你的東西。」")
        return
    end
    add_dialogue("你支付了 " .. training_cost .. " 枚金幣。")
    remove_party_items(training_cost, 644, -359, -359, true)
    add_dialogue("Zella 展開訓練，先向 " .. var_0003 .. " 示範「拳擊」時的正確站姿。~~「關鍵全在於重心平衡。以體重帶動你的步伐。腳步要輕盈，宛如起舞一般。」Zella 向 " .. var_0003 .. " 示範了幾套步法，對著空氣揮拳比劃。 " .. var_0005 .. " " .. var_0006 .. " 他的動作，漸漸 " .. var_0007 .. " 這門技巧的手感。過了一會兒，這一切便成了自然反應。隨後 " .. var_0008 .. " 兩人互相出拳試探，而 " .. var_0003 .. " " .. var_000C .. " 正確的防禦招式。當訓練課程結束時， " .. var_0009 .. " " .. var_000A .. " " .. var_0009 .. " " .. var_000B .. " 更能掌握「拳擊」的要領了。")
    var_0011 = utility_get_training_level_1040(1, var_0002)
    var_0012 = utility_get_training_level_1040(4, var_0002)
    if var_0011 < 30 then
        utility_train_dexterity_1045(1, var_0002)
    end
    if var_0012 < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
end
