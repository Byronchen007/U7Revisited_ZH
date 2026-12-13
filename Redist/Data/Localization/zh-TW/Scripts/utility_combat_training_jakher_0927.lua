--- Tactics training with Jakher. Usecode 0x89F.
---@param training_cost integer The gold cost for the training session
---@param max_stat_value integer The stat checked by the training check
function utility_combat_training_jakher_0927(training_cost, max_stat_value)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0009, var_000A

    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    var_0002 = utility_select_party_member_for_training_1056()
    var_0003 = utility_get_character_name_1039(var_0002)
    var_0004 = get_player_name()
    if var_0003 == var_0004 then
        var_0003 = "你"
    end
    if var_0002 == 0 then
        return
    end
    var_0005 = 2
    var_0006 = utility_check_training_okay_1058(var_0005, var_0002, training_cost, max_stat_value)
    -- In the original every way out ends with "I look forward to thy return."
    local trained = false
    if var_0006 == 0 then
        add_dialogue("Jakher 直視著你的雙眼，打量著你的才智。「你還需要在戰場上多加歷練。若現在與你談論兵法，我只會是在浪費唇舌。你一個字也聽不懂的。」")
    elseif var_0006 == 1 and count_objects(-357, 644, -359, -359) < training_cost then
        var_0007 = count_objects(-357, 644, -359, -359)
        add_dialogue("你收攏金幣並清點了一番，發現總共有 " .. var_0007 .. " 枚金幣。")
        add_dialogue("「你身上的金幣似乎不足以支付我在此授課的費用。或許改天等你手頭寬裕些再說吧……」")
    elseif var_0006 == 2 then
        add_dialogue("「你對戰場戰術早已瞭若指掌。恐怕在這方面我已無法再教你更多了。」")
    else
        if var_0006 == 1 then
            var_0007 = count_objects(-357, 644, -359, -359)
            add_dialogue("你收攏金幣並清點了一番，發現總共有 " .. var_0007 .. " 枚金幣。")
        end
        trained = true
    end
    if trained then
        remove_party_items(training_cost, 644, -359, -359, true)
        add_dialogue("你支付了 " .. training_cost .. " 枚金幣，訓練隨即展開。")
        add_dialogue("Jakher 雙眼炯炯有神，開始講解古往今來幾場驚天動地的戰役中，偉大軍事統帥所使用的戰略。他在泥地上繪製地圖，同時壓低聲音神秘地向 " .. var_0003 .. " 耳語指點。過了一段時間， " .. var_0003 .. " 幾乎能感覺到他的部分過人智謀正逐漸被吸收轉化。")
        var_0009 = utility_get_training_level_1040(2, var_0002)
        var_000A = utility_get_training_level_1040(0, var_0002)
        if var_0009 < 30 then
            utility_init_training_2_7_1046(1, var_0002)
        end
        if var_000A < 30 then
            utility_init_training_0_3_1044(1, var_0002)
        end
    end
    add_dialogue("「我期待你的再次光臨。」")
end
