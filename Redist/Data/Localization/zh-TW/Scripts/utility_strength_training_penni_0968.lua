--- Best guess: Manages a strength training session with Penni, teaching physical exercises, potentially increasing strength and combat ability, with gold and experience checks.
function utility_strength_training_penni_0968(var_0000, var_0001)
    start_conversation()
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012

    var_0002 = utility_select_party_member_for_training_1056()
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody" (usecode 0x8C8).
    var_0003 = utility_get_character_name_1039(var_0002)
    if var_0002 == 0 then
        return
    end
    var_0004 = 2
    var_0005 = utility_check_training_okay_1058(var_0004, var_0002, var_0000, var_0001)
    if var_0005 == 0 then
        add_dialogue("「很抱歉，你的肌肉已經過度疲勞了。若你能擇日再來，我非常樂意為你進行訓練。」")
        return
    elseif var_0005 == 1 then
        var_0006 = get_party_gold()
        add_dialogue("你收攏金幣並清點了一番，發現總共有 " .. var_0006 .. " 枚金幣。")
        if var_0006 < var_0000 then
            add_dialogue("「真遺憾，看來你身上的金幣不足以在這裡受訓。或許等改天你的錢袋更飽滿些再說吧……」")
            return
        end
    elseif var_0005 == 2 then
        add_dialogue("她顯得十分驚訝。~~「你早已比我更加強壯了！抱歉，我已經無法幫你更進一步了。」")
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
    add_dialogue(var_0008 .. " 與 Penni 鍛鍊並對練了一段時間。做完伸展後， " .. var_0009 .. " 感覺" .. var_0010 .. "自己變得更強壯，戰鬥技巧也略微精進了些。")
    var_0011 = utility_get_training_level_1040(0, var_0002)
    if var_0011 < 30 then
        utility_init_training_0_3_1044(1, var_0002)
    end
    var_0012 = utility_get_training_level_1040(4, var_0002)
    if var_0012 < 30 then
        utility_train_combat_skill_1047(1, var_0002)
    end
    return
end