--- Best guess: Manages a gargoyle-led combat training session, checking player strength and gold, enhancing physical prowess if conditions are met.
---@param training_cost integer The gold cost for the training session
---@param max_stat_value integer The maximum stat value allowed for training
function utility_gargoyle_combat_training_0923(training_cost, max_stat_value)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    var_0002 = utility_select_party_member_for_training_1056()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody" (usecode 0x89B).
    var_0003 = utility_get_character_name_1039(var_0002)
    var_0004 = var_0002 == -356 and "你" or "對方"
    if var_0002 == 0 then
        return
    end
    var_0005 = 3
    var_0006 = utility_check_training_okay_1058(var_0005, var_0002, training_cost, max_stat_value)
    if var_0006 == 0 then
        add_dialogue("「汝等目前尚缺乏接受訓練所需的實戰經驗。」")
        return
    elseif var_0006 == 1 then
        var_0007 = count_objects(-357, 644, -359, -359)
        add_dialogue("你清點了身上的金幣，發現自己一共有 " .. var_0007 .. " 枚金幣。")
        if var_0007 < training_cost then
            add_dialogue("「汝所攜金幣不足。需備妥 50 枚金幣。」")
            return
        end
    elseif var_0006 == 2 then
        add_dialogue("仔細端詳了 " .. var_0004 .. " 的肌肉後，他說道：「已比吾更為強壯。無需再受戰鬥訓練。」")
        return
    end
    var_0008 = remove_party_items(training_cost, 644, -359, -359, true)
    add_dialogue("你支付了 " .. training_cost .. " 枚金幣，訓練隨即展開。")
    var_0009 = var_0002 == -356 and "你開始" or var_0003 .. " 開始了"
    add_dialogue("這名石像鬼先從高強度的舉重訓練開始，隨後進行投擲戰斧的打靶練習。結束時， " .. var_0009 .. " 察覺到體能與手眼協調皆有所提升。")
    var_000A = utility_get_training_level_1040(0, var_0002)
    if var_000A < 30 then
        utility_init_training_0_3_1044(1, var_0002)
    end
    var_000B = utility_get_training_level_1040(1, var_0002)
    if var_000B < 30 then
        utility_train_dexterity_1045(1, var_0002)
    end
    var_000C = utility_get_training_level_1040(4, var_0002)
    if var_000C < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
end