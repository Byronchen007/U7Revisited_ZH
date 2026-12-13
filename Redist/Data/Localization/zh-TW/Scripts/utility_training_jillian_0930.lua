--- Best guess: Manages a training session dialogue with Jillian, checking player stats and gold, and applying stat increases upon successful payment.
function utility_training_jillian_0930(var_0000, var_0001)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012

    var_0002 = utility_select_party_member_for_training_1056()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody" (usecode 0x8A2).
    var_0003 = utility_get_character_name_1039(var_0002)
    if var_0002 == 0 then
        return
    end
    var_0004 = 2
    var_0005 = utility_check_training_okay_1058(var_0004, var_0002, var_0000, var_0001)
    if var_0005 == 0 then
        add_dialogue("「很抱歉，看來你目前在基礎學識上的根基還不夠深，暫時無法接受訓練。若你能改日再來，屆時我便能指點你。」")
        return
    elseif var_0005 == 1 then
        var_0006 = get_party_gold()
        add_dialogue("你收攏金幣並清點了一番，發現總共有 " .. var_0006 .. " 枚金幣。")
        if var_0006 < var_0000 then
            add_dialogue("「很抱歉，你現在似乎沒有足夠的金幣來支付訓練費用。」")
            return
        end
    elseif var_0005 == 2 then
        add_dialogue("出了幾道測驗題目後，她驚呼道：「你的學識早已與我不相上下！我這裡已經沒有什麼能幫得上你的了。」")
        return
    end
    var_0007 = remove_party_items(true, 359, 359, 644, var_0000)
    add_dialogue("你支付了 " .. var_0000 .. " 枚金幣，訓練課程隨即開始。")
    if var_0002 == -356 then
        var_0008 = "你"
        var_0009 = "你"
        var_0010 = ""
    else
        var_0008 = var_0003
        var_0009 = var_0003
        var_0010 = "到"
    end
    add_dialogue(var_0008 .. " 與 Jillian 研習了一段時間。此外，她還教授了些許魔法理論。結束後， " .. var_0009 .. " 察覺" .. var_0010 .. "自己的學識與對魔法的理解有所提升。")
    var_0011 = utility_get_training_level_1040(6, var_0002)
    if var_0011 < 30 then
        utility_train_intelligence_1048(1, var_0002)
    end
    var_0012 = utility_get_training_level_1040(2, var_0002)
    if var_0012 < 30 then
        utility_init_training_2_7_1046(1, var_0002)
    end
    return
end