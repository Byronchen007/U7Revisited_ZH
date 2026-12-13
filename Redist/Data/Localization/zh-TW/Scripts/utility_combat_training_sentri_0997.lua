--- Best guess: Manages a combat training session with Sentri, teaching sword techniques, potentially increasing dexterity, with gold and experience checks.
function utility_combat_training_sentri_0997(var_0000, var_0001)
    start_conversation()
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014

    -- Original 0x8E5 passes Sentri so he is left out when he is in the party.
    var_0002 = utility_select_training_member_1057(-7)
    var_0003 = (var_0002 == -8 or var_0002 == -5 or var_0002 == -9)
    if var_0002 == 0 then
        return
    end
    var_0004 = 1
    var_0005 = utility_check_training_okay_1058(var_0004, var_0002, var_0000, var_0001)
    if var_0005 == 0 then
        add_dialogue("「很抱歉，你目前的實戰經驗還不足以接受訓練。等你多斬殺幾隻魔物後，改日再來吧。」")
        return
    elseif var_0005 == 1 then
        var_0006 = get_party_gold()
        if var_0006 < var_0000 then
            add_dialogue("「遺憾的是，你的金幣似乎不夠支付這裡的訓練費。或許改天等你手頭寬裕些再來吧。」")
            return
        end
    elseif var_0005 == 2 then
        add_dialogue("「你的身手已經和我一樣熟練了！恐怕我已沒有什麼能再教你的了！」")
        return
    end
    var_0007 = remove_party_items(true, 359, 359, 644, var_0000)
    var_0008 = get_npc_name(var_0002)
    -- The picker returns -356 for the Avatar (original: v02 == -356).
    if var_0002 == -356 then
        var_0008 = "你"
        var_0009 = "只得"
        var_0010 = "手邊最順手的武器"
        var_0011 = "你"
        var_0012 = "你的"
        var_0013 = "也能"
    else
        if var_0003 then
            var_0008 = "她"
            var_0011 = "她的"
            var_0012 = "她的"
        else
            var_0008 = "他"
            var_0011 = "他"
            var_0012 = "他的"
        end
        var_0009 = "只得"
        var_0010 = "手邊最順手的武器"
        var_0013 = "也能"
    end
    -- The original marks these sentence starts (^) to be capitalised.
    local function cap(word)
        return (word:gsub("^%l", string.upper))
    end
    add_dialogue("「接招！」Sentri 大喝一聲並拔出長劍。 " .. cap(var_0008) .. " " .. var_0009 .. " 迎戰，亮出 " .. var_0008 .. " " .. var_0010 .. "。Sentri 二話不說，朝 " .. var_0011 .. "步步進逼，揮舞長劍的架式看似狂野，實則收放自如。 " .. cap(var_0008) .. " " .. var_0009 .. " 格擋他的攻勢，竭盡 " .. var_0012 .. "全力。幸好，Sentri 總能在擊中 " .. var_0011 .. "的前一刻收劍，這也是他常有的高超水準。在訓練過程中，漸漸地， " .. var_0012 .. "格擋技巧日益精進，而且 " .. var_0008 .. " " .. var_0013 .. " 趁隙回敬幾記 " .. var_0012 .. "凌厲突刺。 " .. cap(var_0012) .. " 敏捷度有所提升，且這份進步顯而易見。")
    add_dialogue("「真是痛快！」這一切結束後，Sentri 讚嘆道。")
    var_0014 = utility_get_training_level_1040(1, var_0002)
    if var_0014 < 30 then
        utility_train_dexterity_1045(1, var_0002)
    end
    return
end