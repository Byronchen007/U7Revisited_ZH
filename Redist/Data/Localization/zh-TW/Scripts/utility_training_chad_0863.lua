--- Best guess: Manages a training session with Chad, checking player stats and gold, providing combat training if conditions are met.
function utility_training_chad_0863(P0, P1)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    var_0002 = get_player_name()
    var_0003 = get_lord_or_lady()
    var_0004 = "聖者"
    -- How Chad addresses the Avatar (original 0x85F: each set flag overrides
    -- the one before).
    var_0005 = ""
    if get_flag(497) then
        var_0005 = var_0002
    end
    if get_flag(499) then
        var_0005 = var_0004
    end
    if get_flag(498) then
        var_0005 = var_0003
    end
    var_0006 = utility_select_party_member_for_training_1056()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    var_0007 = utility_get_character_name_1039(var_0006)
    if var_0006 == 0 then
        return
    end
    var_0008 = 3
    var_0009 = utility_check_training_okay_1058(var_0008, var_0006, P0, P1)
    if var_0009 == 0 then
        add_dialogue("「看來你還需要多花點時間磨練反應。若你日後歷練更豐富時願意再回來，我很樂意指導你。」")
        return
    elseif var_0009 == 1 then
        var_000A = count_objects(-357, 644, -359, -359)
        add_dialogue("你收攏金幣並清點了一番，發現總共有 " .. var_000A .. " 枚金幣。")
        if var_000A < P0 then
            add_dialogue("「你身上的金幣不夠付給我。抱歉，我現在無法訓練你。」")
            return
        end
    elseif var_0009 == 2 then
        add_dialogue("「天哪！你動作真快。快到我已經沒辦法幫你變得更快了。很抱歉， " .. var_0005 .. ".\"")
        return
    end
    var_000B = remove_party_items(P0, 644, -359, -359, true)
    add_dialogue("你支付了 " .. P0 .. " 枚金幣，訓練課程隨即開始。")
    var_000C = var_0006 == -356 and "你" or var_0007
    var_000D = var_0006 == -356 and "你" or var_0007
    add_dialogue(var_000C .. " 與 Chad 對練了幾分鐘。他向 " .. var_000D .. " 傳授了幾招能在戰鬥中更靈活運用速度與敏捷的高深技法。")
    var_000E = utility_get_training_level_1040(1, var_0006)
    if var_000E < 30 then
        utility_train_combat_skill_1047(1, var_0006)
    end
    var_000F = utility_get_training_level_1040(4, var_0006)
    if var_000F < 30 then
        utility_train_dexterity_1045(2, var_0006)
    end
end