--- Best guess: Manages For-Lem's dialogue in Vesper, a gargoyle laborer preserving gargoyle legends and concerned about a human girl, Catherine.
function npc_forlem_0214(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        switch_talk_to(214)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        var_0000 = npc_id_in_party(213)
        if var_0000 then
            add_answer("女孩")
        end
        if not get_flag(659) then
            add_dialogue("你看見一隻體型龐大、強壯的無翼石像鬼。")
            set_flag(659, true)
        else
            add_dialogue("「祝你日安，人類，」For-Lem 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名喚 For-Lem。」")
                remove_answer("姓名")
                add_answer("For-Lem")
            elseif answer == "For-Lem" then
                add_dialogue("「意指『強壯者』。」")
                remove_answer("For-Lem")
            elseif answer == "職業" then
                add_dialogue("「替他人做些雜活。同時，也將石像鬼的傳說以文字記錄下來。」")
                add_answer({"傳說", "他人"})
            elseif answer == "他人" then
                add_dialogue("「與 Lap-Lem 結為好友，深知他是名優秀的礦工。亦結識 Ansikart，在這動盪之時，他總能令我們銘記歸一之道。」")
                add_answer("動盪之時")
                remove_answer("他人")
            elseif answer == "動盪之時" then
                add_dialogue("「對人類心懷憤怒。屢遭苛待與輕蔑，卻不知緣由，」他聳了聳肩。")
                remove_answer("動盪之時")
            elseif answer == "傳說" then
                add_dialogue("「族中流傳著許多有趣的故事。正為後世子孫將其筆錄於冊。」")
                remove_answer("傳說")
                add_answer({"後世子孫", "故事"})
            elseif answer == "故事" then
                add_dialogue("「早在聖者與我族相遇之前，便已有諸多激勵人心的神話。雖與人類同樣推崇英雄之概念，然我族自有歷史中不同的英雄人物。」")
                remove_answer("故事")
            elseif answer == "後世子孫" then
                add_dialogue("「為年輕一輩石像鬼的未來感到憂心。實不相瞞，他們對自身傳承所知甚少。深感必須將我族的道統與歷史教導給他們以及日後的子孫。」")
                remove_answer("後世子孫")
            elseif answer == "女孩" then
                add_dialogue("他臉上頓時浮現憂慮的神色。")
                add_dialogue("「是在說那名人類女孩 Catherine 嗎？絕無傷害她之意。」他攤開雙手。")
                add_dialogue("「僅在白天為她朗讀石像鬼神話。是她主動相求的！」他睜大了雙眼。")
                add_dialogue("「懇請勿告知其父母，否則她必遭責罰。」他滿懷期盼地望著你。「不會說出去的，對吧？」")
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「做出了正確的決定。」他顯得鬆了一口氣。「感謝你，人類。」他露出了微笑。")
                else
                    add_dialogue("「鑄下大錯了。」他看來十分失望。「那女孩如今要因我而受罰了。」他搖了搖頭。")
                    add_dialogue("「深感愧疚。悲痛萬分。」")
                end
                utility_set_party_quest_prop8_1041(50)
                set_flag(637, true)
                remove_answer("女孩")
            elseif answer == "告辭" then
                add_dialogue("「向你道別，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(214)
    end
    return
end