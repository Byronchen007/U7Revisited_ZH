--- Best guess: Manages an intelligence and magic training session with Perrin, teaching theoretical concepts, potentially increasing intelligence and mana, with gold and experience checks.
function utility_int_magic_training_0970(var_0000, var_0001)
    start_conversation()
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0002 = utility_select_party_member_for_training_1056()
    if var_0002 == 0 then
        return
    end
    var_0003 = 3
    var_0004 = utility_check_training_okay_1058(var_0003, var_0002, var_0000, var_0001)
    if var_0004 == 0 then
        add_dialogue("問答片刻後，他說道：「很抱歉，但你對我的理論掌握得還不夠深，我尚無法指導你。也許等你花更多時間研讀之後……」")
        return
    elseif var_0004 == 1 then
        var_0005 = get_party_gold()
        add_dialogue("你將金幣聚攏清點一番，發現自己共有 " .. var_0005 .. " 枚金幣。")
        if var_0005 < var_0000 then
            add_dialogue("「我必須致歉，但我需要全額的學費才能繼續我的研究。或許改日當你手頭寬裕些時，我就能指導你了。」")
            return
        end
    elseif var_0004 == 2 then
        add_dialogue("問答片刻後，他說道：「你的造詣早已超越我所能指點的境界了。我得謙卑地致歉，因為我已無任何新知能傳授給你。」")
        return
    end
    var_0006 = remove_party_items(true, 359, 359, 644, var_0000)
    add_dialogue("你支付了 " .. var_0000 .. " 枚金幣，訓練課程隨即展開。")
    var_0007 = utility_get_character_name_1039(var_0002)
    -- The picker returns -356 for the Avatar (original 0x8CA: v02 == -356).
    if var_0002 == -356 then
        var_0008 = "你"
        var_0009 = "你"
        var_0010 = ""
        var_0011 = "亦擁有"
    else
        var_0008 = var_0007
        var_0009 = var_0007
        var_0010 = "了"
        var_0011 = "亦擁有"
    end
    add_dialogue(var_0008 .. " 與 Perrin 興致勃勃地埋首於數本典籍之中。經過一番密集研習後， " .. var_0009 .. " 獲得" .. var_0010 .. " 較以往更強的理解與傳播大量資訊之能力。此外， " .. var_0009 .. " " .. var_0011 .. " 對施法背後理論的更深一層領悟。")
    var_0012 = utility_get_training_level_1040(2, var_0002)
    if var_0012 < 30 then
        utility_init_training_2_7_1046(2, var_0002)
    end
    var_0013 = utility_get_training_level_1040(6, var_0002)
    if var_0013 < 30 then
        utility_train_intelligence_1048(1, var_0002)
    end
    return
end