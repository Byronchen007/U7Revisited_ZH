--- Best guess: Manages a strength training session, teaching weight training and combat techniques, potentially increasing strength and combat ability, with gold and experience checks.
---@param var_0000 integer The gold cost for the training session
---@param var_0001 integer The maximum stat value allowed for training
function utility_strength_training_0958(var_0000, var_0001)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011

    var_0002 = utility_select_party_member_for_training_1056()
    if var_0002 == 0 then
        return
    end
    var_0003 = 3
    var_0004 = utility_check_training_okay_1058(var_0003, var_0002, var_0000, var_0001)
    if var_0004 == 0 then
        add_dialogue("「很抱歉，你目前在負重鍛鍊方面的實戰經驗還不夠，無法接受訓練。也許將來等你準備好了，我就能訓練你。」")
        return
    elseif var_0004 == 1 then
        var_0005 = get_party_gold()
        add_dialogue("你聚攏身上的金幣清點一番，發現自己總共有 " .. var_0005 .. " 枚金幣。")
        if var_0005 < var_0000 then
            add_dialogue("「你的金幣不足，無法在這裡接受訓練。」")
            return
        end
    end
    var_0006 = utility_get_character_name_1039(var_0002)
    -- The picker returns -356 for the Avatar (original 0x8BE: v02 == -356).
    if var_0002 == -356 then
        var_0007 = "你開始"
        var_0008 = "你的"
    else
        var_0007 = var_0006 .. " 開始"
        var_0008 = var_0006 .. " 的"
    end
    if var_0004 == 2 then
        add_dialogue("「你已經跟我一樣強壯了！」他驚呼道，目光打量著 " .. var_0008 .. " 的肌肉與體格。「看來在鍛鍊強健體魄這方面，你懂得絕對不比我少。」")
        return
    end
    var_0009 = remove_party_items(true, 359, 359, 644, var_0000)
    add_dialogue("你支付了 " .. var_0000 .. " 枚金幣，訓練課程隨即開始。")
    add_dialogue("他先是安排了一段簡短卻密集的負重訓練，接著又進行了一場重型兵器的實戰對練。不久之後， " .. var_0007 .. " 感覺自己變得更加強壯，也更能將這股力量發揮在戰鬥之中。")
    var_0010 = utility_get_training_level_1040(0, var_0002)
    if var_0010 < 30 then
        utility_init_training_0_3_1044(2, var_0002)
    end
    var_0011 = utility_get_training_level_1040(4, var_0002)
    if var_0011 < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
    return
end