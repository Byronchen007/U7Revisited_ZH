--- Best guess: Manages Jillian's dialogue, a scholar and tutor in Moonglow, offering training sessions for 35 gold and discussing the town's geography and the lost continent of Ambrosia, with flag-based responses to training availability.
function npc_jillian_0159(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(159)
        end
        return
    end

    start_conversation()
    switch_talk_to(159)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    var_0002 = get_schedule_time() -- part of the day (0-7)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(513) then
        add_dialogue("你看見一位氣質知性的年輕女子。")
        set_flag(513, true)
    else
        add_dialogue("「向你問好， " .. var_0000 .. "。一如往常，我手邊有許多事務要忙。不過，如有需要的話，我倒是可以為你騰出片刻時間。」")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 Jillian， " .. var_0001 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是一名學者， " .. var_0001 .. "。同時我也在 Moonglow 教導並訓練那些求知若渴的人。」")
            add_answer({"指導", "Moonglow"})
            if get_flag(502) then
                add_answer("東北海域")
            end
        elseif answer == "Moonglow" then
            add_dialogue("「這座城鎮幾乎佔據了同名島嶼的全部面積。該島嶼位於 Britain 城的正東偏南幾度之處。」")
            remove_answer("Moonglow")
        elseif answer == "東北海域" then
            add_dialogue("「很久以前有一片小大陸——嚴格說來是座島嶼——名叫 Ambrosia。然而隕石擊中了那裡，毀滅了它最主要的城市。那座島嶼就位於東北海域。我猜想那些遺址至今仍深埋在瓦礫之下吧。」")
            remove_answer("東北海域")
        elseif answer == "指導" then
            var_0002 = get_schedule_time() -- part of the day (0-7)
            if var_0002 >= 3 or var_0002 <= 6 then
                add_dialogue("「我每次訓練的費用是 35 枚金幣。你願意支付這個價錢嗎？」")
                if ask_yes_no() then
                    utility_training_jillian_0930(35, {2, 6})
                else
                    add_dialogue("「那麼我真該回去繼續研究了。」")
                end
            else
                add_dialogue("「等我回到書房裡時，再來訓練你會比較合適。」")
            end
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「一路順風， " .. var_0000 .. "，」她說完，便轉身繼續先前手頭上的事務。")
end