--- Best guess: Handles dialogue with De Maria, a bard in Cove, who sings tales about the townsfolk, particularly Nastassia and his love Zinaida, offering to perform a song or tale about Cove's people.
function npc_de_maria_0080(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(80)
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(227) then
            add_answer("Nastassia")
        end
        if get_flag(228) and get_flag(242) then
            add_answer("Zinaida")
        end
        if not get_flag(237) then
            add_dialogue("這位風度翩翩的吟遊詩人渾身散發著歡慶的氣息。")
            add_dialogue("「我曾在無數歌謠中傳唱過你的事蹟！而如今你竟活生生地出現在眼前！我一眼就認出你了。」男子鞠了個躬。「歡迎，聖者！」")
            set_flag(237, true)
        else
            add_dialogue("「再度向你問好，聖者！」De Maria 鞠了個躬。")
        end
        while true do
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我就是吟遊詩人 De Maria。」")
                remove_answer("姓名")
                if get_flag(228) then
                    add_answer("Zinaida")
                end
                set_flag(242, true)
            elseif var_0000 == "職業" then
                add_dialogue("「我編織故事，也高唱詩歌！」")
                if not get_flag(227) then
                    add_dialogue("「我對 Cove 鎮上的居民也頗有了解。」")
                    add_answer({"居民", "歌謠", "故事"})
                end
            elseif var_0000 == "居民" or var_0000 == "歌謠" or var_0000 == "故事" then
                add_dialogue("「如果我把這三者合而為一呢？要我唱一首關於 Cove 居民故事的歌謠嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("「那好極了！」")
                    save_answers()
                    npc_nastassia_story_0887() --- Guess: Performs a song or tale
                    restore_answers()
                else
                    add_dialogue("「這是你的選擇……也是你的損失！」")
                end
                remove_answer({"居民", "歌謠", "故事"})
            elseif var_0000 == "Nastassia" then
                add_dialogue("「啊，親愛的 Nastassia。你想聽聽她的故事嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("「那好極了！」")
                    save_answers()
                    npc_nastassia_story_0887() --- Guess: Performs a song or tale
                    restore_answers()
                    remove_answer("Nastassia")
                else
                    add_dialogue("「哦，我還以為你會好奇呢。那就算了。」")
                    remove_answer("Nastassia")
                end
            elseif var_0000 == "Zinaida" then
                add_dialogue("「我的摯愛！我的花朵！我的天使！那賜予我世間最甜美甘露的佳人！她是我白晝的光芒！是我歌謠的音符！是我血肉中的……」")
                var_0002 = npc_id_in_party(79) --- Guess: Checks player status
                if var_0002 then
                    second_speaker(79, 0, "「夠了，親愛的。我想聖者已經明白你的心意了！」")
                end
                add_dialogue("De Maria 停下遐想，嘆了口氣，對你微笑著。「你明白我的意思吧……」")
                remove_answer("Zinaida")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「務必保重自己！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(80) --- Guess: Triggers a game event
    end
end