-- Usecode 0x89A. The picker returns -356 for the Avatar, -N for NPC N, 0 for "Nobody".
--- Best guess: Manages a gargoyle-led magic training session, checking player intelligence and gold, enhancing mental capabilities if conditions are met.
function utility_gargoyle_magic_training_0922(P0, P1)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    var_0002 = utility_select_party_member_for_training_1056()
    var_0003 = utility_get_character_name_1039(var_0002)
    if var_0002 == 0 then
        return
    end
    var_0004 = 3
    var_0005 = utility_check_training_okay_1058(var_0004, var_0002, P0, P1)
    if var_0005 == 0 then
        add_dialogue("「看來你目前還需要累積更多歷練，方能在此修習。」")
        return
    elseif var_0005 == 1 then
        var_0006 = count_objects(-357, 644, -359, -359)
        add_dialogue("你收攏身上的金幣清點一番，發現總共有 " .. var_0006 .. " 枚金幣。")
        if var_0006 < P0 then
            add_dialogue("「你的金幣不足以在此修習。」")
            return
        end
    elseif var_0005 == 2 then
        add_dialogue("問了幾個問題後，他驚嘆道：「你的學識已與吾不相上下。深感遺憾，吾已無法再增進你的知識，對此實屬愛莫能助。」")
        return
    end
    var_0007 = remove_party_items(P0, 644, -359, -359, true)
    add_dialogue("你支付了 " .. P0 .. " 枚金幣，訓練隨即開始。")
    var_0008 = var_0002 == -356 and "你開始" or var_0003 .. " 開始"
    add_dialogue("這名石像鬼先從高強度的記憶練習開始，隨後逐步引導至法術理論的奧義。課程結束時， " .. var_0008 .. " 察覺到自身心智能力與思緒反應速度都有所提升。")
    var_0009 = utility_get_training_level_1040(2, var_0002)
    if var_0009 < 30 then
        utility_init_training_2_7_1046(2, var_0002)
    end
    var_000A = utility_get_training_level_1040(6, var_0002)
    if var_000A < 30 then
        utility_train_intelligence_1048(1, var_0002)
    end
end