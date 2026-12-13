--- Best guess: Manages a combat training session with Karenna, checking player stats and gold, and applying stat increases upon successful payment.
function utility_combat_training_karenna_0934(var_0000, var_0001)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0002 = utility_select_party_member_for_training_1056()
    var_0003 = get_player_name()
    if var_0002 == 0 then
        return
    end
    var_0004 = utility_get_character_name_1039(var_0002)
    if var_0004 == var_0003 then
        var_0004 = "你"
        var_0005 = "你"
        var_0006 = "你的"
        var_0007 = "發現"
    else
        var_0007 = "發現"
        -- Jaana, Julia, Katrina (the picker returns -N for NPC N).
        if var_0002 == -5 or var_0002 == -8 or var_0002 == -9 then
            var_0005 = "她"
            var_0006 = "她的"
        else
            var_0005 = "他"
            var_0006 = "他的"
        end
    end
    var_0008 = 3
    var_0009 = utility_check_training_okay_1058(var_0008, var_0002, var_0000, var_0001)
    if var_0009 == 0 then
        add_dialogue("Karenna 看著 " .. var_0004 .. " 並輕笑一聲。「你並非毫無本事，但現在還未火候十足。」")
        return
    elseif var_0009 == 1 then
        var_0010 = get_party_gold()
        add_dialogue("你把金幣湊齊數了一遍，發現你共有 " .. var_0010 .. " 枚金幣。")
        if var_0010 < var_0000 then
            add_dialogue("Karenna 惱怒地瞪了你一眼。「我可不是在開慈善堂。等湊夠了錢再回來吧！」")
            return
        end
    elseif var_0009 == 2 then
        add_dialogue("Karenna 怒視著 " .. var_0004 .. "。「你這是在浪費我的時間罷了。你的身手與機敏早已不亞於我，我敢說你自己心裡也清楚。我可沒空應付你這樣的人。」")
        return
    end
    var_0011 = remove_party_items(true, 359, 359, 644, var_0000)
    add_dialogue("你付了 " .. var_0000 .. " 枚金幣，訓練隨即展開。")
    add_dialogue("Karenna 如獵豹般在練武場的軟墊上騰躍翻飛。她的動作快到只剩一道殘影。她發動攻勢，起初招招隨心所欲地擊中要害，刺骨的疼痛打得 " .. var_0004 .. " 連連後退，但隨著訓練推進， " .. var_0005 .. " " .. var_0007 .. " " .. var_0006 .. " 反應速度已明顯變得更加敏銳。")
    add_dialogue("「多謝你陪我進行了一場痛快的對練。你一定還會回來的。」她自信地咧嘴一笑。")
    var_0012 = utility_get_training_level_1040(1, var_0002)
    var_0013 = utility_get_training_level_1040(4, var_0002)
    if var_0012 < 30 then
        utility_train_dexterity_1045(2, var_0002)
    end
    if var_0013 < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
    return
end