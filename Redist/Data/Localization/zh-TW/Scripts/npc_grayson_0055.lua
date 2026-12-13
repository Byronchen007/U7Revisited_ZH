--- Best guess: Handles dialogue with Grayson, an armour and weapons merchant in Britain, discussing his shop and how The Fellowship transformed his business success, offering to sell armour and weapons.
function npc_grayson_0055(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(55)
        var_0000 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(55) --- Guess: Gets object state
        var_0004 = get_lord_or_lady()
        if var_0001 == 7 then
            var_0003 = utility_distance_under_20_1020(26, 55) --- Guess: Checks time for Fellowship meeting
            if var_0003 then
                add_dialogue("Grayson 對你噓了一聲，因為你打擾了友誼會的集會。")
                abort()
            else
                if get_flag(218) then
                    add_dialogue("「那個 Batlin 究竟跑哪兒去了？看來我們只好不等他就先開會了！」")
                else
                    add_dialogue("「我得快跑！我得快跑！真的來不及了！友誼會的集會我要遲到了！」")
                    abort()
                end
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(184) then
            add_dialogue("你看到一名精明幹練的男子，臉上掛著彷彿剛看見下一位上門主顧般的笑容。")
            set_flag(184, true)
        else
            add_dialogue("「又見面了，我的好朋友，」Grayson 說道。")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我就是 Grayson， " .. var_0004 .. "。一個謙遜又誠實的人。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「這個嘛，我在 Britain 這裡販賣用錢能買到的最上等護甲與武器。空閒的時候，我就替友誼會效勞。」")
                add_answer({"友誼會", "買賣"})
            elseif var_0003 == "護甲" then
                add_dialogue("Grayson 上下打量了你一番。「你真的覺得身上這身裝束能提供足夠的防護嗎？說真的，要是你捲入戰鬥，我真為你的安危擔憂。今天有興趣買點什麼嗎？」")
                if select_option() then
                    utility_armor_purchase_0919() --- Guess: Processes armour purchase
                else
                    add_dialogue("「那就改天吧。」")
                    restore_answers()
                end
                remove_answer("護甲")
            elseif var_0003 == "武器" then
                add_dialogue("Grayson 打量了你一眼後說道：「我看得出你急需趁手的兵器。今天想買點什麼嗎？」")
                if select_option() then
                    utility_weapon_purchase_0920() --- Guess: Processes weapon purchase
                else
                    add_dialogue("「那就改天吧。」")
                    restore_answers()
                end
                remove_answer("武器")
            elseif var_0003 == "買賣" then
                add_dialogue("「我這裡各類護甲與武器應有盡有。」")
                if var_0002 == 7 then
                    add_dialogue("「你想先看看哪一樣？」")
                    save_answers()
                    add_answer({"武器", "護甲"})
                else
                    add_dialogue("「請在店裡開門營業時再光臨。」")
                end
            elseif var_0003 == "友誼會" then
                if var_0000 then
                    add_dialogue("「我看得出你也是友誼會的一員！」")
                end
                add_dialogue("「它對我的人生大有助益。在入會之前，我的生意幾乎就要倒閉了，而現在卻比以往任何時候都要興隆。」")
                remove_answer("友誼會")
                add_answer({"幾乎倒閉", "大有助益"})
            elseif var_0003 == "大有助益" then
                add_dialogue("「以前我做生意總是不夠主動也不夠積極，所以一直沒辦法成功，但友誼會徹底改變了我。」")
                remove_answer("大有助益")
                add_answer("改變")
            elseif var_0003 == "改變" then
                add_dialogue("「只要將『內在力量三原則』的價值觀實踐在生活中，我就達成了自己立下的人生目標。我的武器護甲店蒸蒸日上，在友誼會裡也有了屬於我的一席之地。」")
                remove_answer("改變")
            elseif var_0003 == "幾乎倒閉" then
                add_dialogue("「你瞧，我深信自己過去的失敗全都是心態不佳所致。多虧了友誼會的教誨，才改變了我的思維方式，將我引向正確的道路。」")
                remove_answer("幾乎倒閉")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「再見了，珍重， " .. var_0004 .. ".\"")
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(55) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0005 = random(1, 4)
            if var_0005 == 1 then
                var_0006 = "「要買武器嗎？」"
            elseif var_0005 == 2 then
                var_0006 = "「要看護甲嗎？」"
            elseif var_0005 == 3 then
                var_0006 = "「來挑件裝備吧？」"
            elseif var_0005 == 4 then
                var_0006 = "「需要武器嗎？」"
            end
            bark(55, var_0006)
        else
            utility_npc_random_bark_1070(55) --- Guess: Triggers a game event
        end
    end
end