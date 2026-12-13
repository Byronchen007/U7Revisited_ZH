--- Best guess: Manages a training session with Rayburt, teaching meditation and combat techniques, potentially increasing dexterity, intelligence, and combat ability, with gold and experience checks.
function utility_training_rayburt_0976(var_0000, var_0001)
    start_conversation()
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0002 = utility_select_party_member_for_training_1056()
    var_0003 = utility_get_character_name_1039(var_0002)
    var_0004 = "感覺"
    var_0005 = get_player_name()
    if var_0003 == var_0005 then
        var_0003 = "你"
        var_0006 = "你"
        var_0004 = "感覺"
    elseif var_0002 == -8 or var_0002 == -5 or var_0002 == -9 then
        var_0006 = "她"
    else
        var_0006 = "他"
    end
    if var_0002 == 0 then
        return
    end
    var_0007 = 3
    var_0008 = utility_check_training_okay_1058(var_0007, var_0002, var_0000, var_0001)
    if var_0008 == 0 then
        add_dialogue("「很抱歉，但你目前的歷練尚不足以進行訓練。改日再來吧，屆時我會很樂意為你主持一堂訓練課。」")
        return
    elseif var_0008 == 1 then
        var_0009 = get_party_gold()
        if var_0009 < var_0000 then
            add_dialogue("「看來你身上的金幣不夠。等你手頭寬裕些時再回來吧。」")
            return
        end
    elseif var_0008 == 2 then
        add_dialogue("「真是令我驚嘆！你的歷練早已與我不相上下！我已無法再進一步指導你了。」")
        return
    end
    var_0010 = remove_party_items(true, 359, 359, 644, var_0000)
    add_dialogue("Rayburt 收下你的金幣。「訓練現在開始。」")
    add_dialogue("Rayburt 先指示 " .. var_0003 .. " 躺在地板上放鬆身心。接著他教導 " .. var_0006 .. " 吐納呼吸的法門，以及滌淨心中一切雜念的技巧。")
    add_dialogue("過了一會兒，他請 " .. var_0006 .. " 站起身來，示範平衡與掌控之道，並將其與冥想及專注力相互印證。")
    add_dialogue("最後，他示範了數招實用的徒手搏擊與劍術招式。一個時辰結束後， " .. var_0003 .. " " .. var_0004 .. " 對這門獨特武藝的理解與造詣皆精進了不少。")
    var_0011 = utility_get_training_level_1040(1, var_0002)
    var_0012 = utility_get_training_level_1040(2, var_0002)
    var_0013 = utility_get_training_level_1040(4, var_0002)
    if var_0011 < 30 then
        utility_train_dexterity_1045(1, var_0002)
    end
    if var_0012 < 30 then
        utility_init_training_2_7_1046(1, var_0002)
    end
    if var_0013 < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
    return
end