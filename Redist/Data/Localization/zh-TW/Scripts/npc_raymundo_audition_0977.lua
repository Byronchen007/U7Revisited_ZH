--- Best guess: Manages an acting audition with Raymundo, where the player rehearses lines as the Avatar, receiving a staff prop to improve performance.
function npc_raymundo_audition_0977()
    start_conversation()
    local var_0000, var_0001

    clear_answers()
    var_0000 = is_player_female()
    switch_talk_to(27)
    add_dialogue("Raymundo 遞給你一份劇本，你走上舞台中央。舞台燈光照得臉龐發燙。雖然你心裡有些緊張，還是清了清喉嚨，開始唸起紙上的台詞。")
    while true do
        add_answer({"我就是那位-聖者-！", "我就是-那位-聖者！", "我-就是-那位聖者！", "-我-就是那位聖者！"})
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        add_dialogue("「不、不、不！全錯了！你演的是『聖者』！你必須去感受聖者的氣場！你的聲音要像聖者！你必須『成為』聖者！再試一次。」")
        clear_answers()
        add_answer({"我就是那位-聖者-！", "我就是-那位-聖者！", "我-就是-那位聖者！", "-我-就是那位聖者！"})
        answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        add_dialogue("「好多了……好多了……不過我想你或許還缺了件道具。」")
        clear_answers()
        var_0001 = npc_id_in_party(28)
        if not var_0001 then
            add_dialogue("「Jesse，把你的法杖借給我們這位朋友。」")
            if var_0000 then
                second_speaker(28, 1, "「請拿好，女士。」")
            else
                second_speaker(28, 0, "「請拿好，大人。」")
            end
        else
            add_dialogue("Raymundo 遞給你一根法杖。")
        end
        switch_talk_to(27)
        add_dialogue("手握法杖，你再次唸出那句台詞。這回你覺得自己簡直成了真正的演員。台詞從唇邊自然流瀉，彷彿聖者本人親口道出一般。一股前所未有的悸動湧上心頭。你愛上了這種「演戲」的滋味。你渴望更多！你迫不及待地等待著 Raymundo 的點評……")
        add_dialogue("Raymundo 接過法杖說道：「嗯……不錯，挺好的。多謝你。很好。我們會再聯繫的，好嗎？感謝你前來試鏡。若你有履歷表，放在門邊即可，好嗎？多謝。」")
        utility_set_party_quest_prop8_1041(20)
        return
    end
    return
end