--- Best guess: Provides training in dexterity, intelligence and magic, with detailed dialogue and stat improvements.
-- Usecode 0x875 (Denby). cost is the price; stat is passed through to the training check.
function utility_stat_training_str_dex_int_0885(cost, stat)
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    local npc = utility_select_party_member_for_training_1056()
    local name = utility_get_character_name_1039(npc)
    if name == get_player_name() then
        name = "你"
    end
    if npc == 0 then
        return
    end

    local result = utility_check_training_okay_1058(3, npc, cost, stat)
    if result == 0 then
        add_dialogue("「很抱歉，但你目前的實戰經驗尚不足以在此受訓。若日後累積了足夠經驗再來，我將十分樂意指導你。」")
        return
    elseif result == 1 then
        local gold = count_objects(-357, 644, -359, -359)
        add_dialogue("你清點了身上的金幣，共有 " .. gold .. " 枚金幣。")
        if gold < cost then
            add_dialogue("「遺憾的是，你身上的金幣似乎不足以支付此次訓練費用。也許等日後手頭寬裕些時再來吧……」")
            return
        end
    elseif result == 2 then
        add_dialogue("「你的造詣已與我不相上下！恐怕我也無法在這方面再教導你更多了。」")
        return
    end

    remove_party_items(cost, 644, -359, -359, true)
    add_dialogue("你支付了 " .. cost .. " 枚金幣，訓練隨即展開。")
    local completes, feels, their, spends, them
    if name == "你" then
        completes, feels, their, spends, them = "完成", "feel", "your", "spend", "you"
    else
        completes, feels, their, spends, them = "完成", "feels", "their", "spends", "them"
    end
    add_dialogue("Denby 遞給 " .. name .. " 一張印有盧恩符文的圖表。「仔細研讀這些符文並牢記在心，」他說道。當 " .. name .. " " .. completes .. " 這項課題後， " .. name .. " " .. feels .. " 在 " .. their .. " 腦海裡多了一絲先前未曾有過的知識。")
    add_dialogue("「現在我們來鍛鍊體魄。我所教你的招式，每日至少勤加練習兩次。如此一來，你便會變得更加敏捷靈活。」")
    -- The original capitalises this sentence start (^).
    add_dialogue("^" .. name .. " " .. spends .. " 一會兒工夫模仿 Denby 示範給 " .. them .. " 看的動作。最後，Denby 又教導 " .. them .. " 幾句用於冥想時吟誦的咒語。當訓練課程結束時， " .. name .. " " .. feels .. " 精力更加充沛，準備好面對任何可能迎面而來的 " .. their .. " 挑戰……")
    local dex = utility_get_training_level_1040(1, npc)
    local intel = utility_get_training_level_1040(2, npc)
    local magic = utility_get_training_level_1040(6, npc)
    if dex < 30 then
        utility_train_dexterity_1045(1, npc)
    end
    if intel < 30 then
        utility_init_training_2_7_1046(1, npc)
    end
    if magic < 30 then
        utility_train_intelligence_1048(1, npc)
    end
end
