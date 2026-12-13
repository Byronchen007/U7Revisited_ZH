--- Best guess: Manages archery training with Bradman, checking gold and skill levels, and improving hand-eye coordination.
-- Usecode 0x856. cost is the price; stat is passed through to the training check.
function utility_archery_training_bradman_0854(cost, stat)
    -- -356 for the Avatar, -N for NPC N, 0 for "Nobody".
    local npc = utility_select_party_member_for_training_1056()
    local is_avatar = (npc == -356)
    local name = is_avatar and "你" or utility_get_character_name_1039(npc)
    if npc == 0 then
        return
    end

    -- Iolo and Tseramed are archers themselves; Bradman charges them half.
    if npc == -1 or npc == -10 then
        cost = cost // 2
        add_dialogue("「我怎能向像你這樣的高手收取全額費用呢。」")
    end

    local result = utility_check_training_okay_1058(2, npc, cost, stat)
    if result == 0 then
        add_dialogue("經過一番打靶練習後，他說道：「很遺憾這麼說，但你還需要多加練習，我才能指導你。也許過段時間，你會更適合接受我的訓練。」")
        return
    elseif result == 1 then
        local gold = count_objects(-357, 644, -359, -359)
        add_dialogue("你聚攏身上的金幣清點一番，發現自己總共有 " .. gold .. " 枚金幣。")
        if gold < cost then
            add_dialogue("「你沒有足夠的金幣來接受訓練。」")
            return
        end
    elseif result == 2 then
        add_dialogue("射了幾箭靶子後，他驚呼道：「你的技藝已經跟我一樣精湛了！在手眼協調方面，我已經沒有什麼能教你的了！」")
        return
    end

    remove_party_items(cost, 644, -359, -359, true)
    add_dialogue("你支付了 " .. cost .. " 枚金幣，訓練課程隨即開始。")
    local subject = is_avatar and "你" or name
    local object = is_avatar and "你" or name
    local verb_s = is_avatar and "" or "了"
    add_dialogue(subject .. " 與 Bradman 花了一段時間用弓箭進行打靶練習。不久之後， " .. object .. " 察覺到" .. verb_s .. " 手眼協調能力有了顯著的提升。")
    if utility_get_training_level_1040(1, npc) < 30 then
        utility_train_dexterity_1045(2, npc)
    end
end
