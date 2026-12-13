--- Combat training with De Snel: sleight of hand and strike feints.
-- Usecode 0x878. cost is the price; stat is passed through to the training check.
function utility_combat_training_feints_0888(cost, stat)
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    local npc = utility_select_party_member_for_training_1056()
    if npc == 0 then
        return
    end

    local result = utility_check_training_okay_1058(2, npc, cost, stat)
    if result == 0 then
        add_dialogue("「你目前的實戰經驗還不足以向我學習武藝！」他嗤笑一聲。")
        return
    elseif result == 1 then
        local gold = count_objects(-357, 644, -359, -359)
        add_dialogue("你把金幣湊齊數了一遍，發現你共有 " .. gold .. " 枚金幣。")
        if gold < cost then
            add_dialogue("「嗯……看來你手頭上的金幣還不夠呢。等你的錢袋再鼓一些時，或許我就能幫上你的忙了。」他冷笑著說。")
            return
        end
    elseif result == 2 then
        add_dialogue("「你的身手已經與我不相上下了！你已經發揮出自身的極限潛能，我已沒有什麼能再教你的了。」")
        return
    end

    remove_party_items(cost, 644, -359, -359, true)
    add_dialogue("你付了 " .. cost .. " 枚金幣，訓練隨即展開。")
    local name = utility_get_character_name_1039(npc)
    if name == get_player_name() then
        name = "你"
    end
    add_dialogue("這場包含各式靈巧手法與虛晃假動作的訓練花費的時間並不長。~ De Snel 猛然挺直身軀，收劍入鞘。「今天就到此為止。若你還想精進，定能從我的經驗中獲益良多。」他傲慢地上下打量著 " .. name .. " 一番。「你似乎是個頗有資質的門徒。日後可再回來進一步精進你的訓練。」")
    if utility_get_training_level_1040(4, npc) < 30 then
        utility_train_combat_skill_1047(2, npc)
    end
end
