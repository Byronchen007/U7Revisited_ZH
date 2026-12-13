--- Best guess: Handles dialogue with Denby, a trainer specializing in combat with minor magical effects, offering training for 75 gold and advocating for peace despite his fighter skills.
function npc_denby_0049(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(49)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(49) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(178) then
            add_dialogue("你看到一位眼神銳利、神情肅穆的戰士。")
            set_flag(178, true)
        else
            add_dialogue("「有何指教，聖者？」Denby 問道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「在下 Denby。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我是一名訓練師。我專精於一種戰鬥技法，著重於結合心智與體能來激發微弱的魔法效應。不過我並非魔法師，而是一名戰士。」")
                add_answer({"訓練", "戰士", "魔法效應"})
            elseif var_0000 == "魔法效應" then
                add_dialogue("「舉例來說，我所傳授的便是結合體能與心智的鍛鍊，藉以提升一個人的智力。這麼一來，若有人有意修習魔法，便能佔得先機。」")
                if not get_flag(3) then
                    add_dialogue("「然而你應當知曉，近來魔法在不列顛尼亞已漸漸失靈。這是一種正在消逝的現象，無人明白其緣由。即便如此，我的訓練仍能提升任何施法者施放法術的基本成功率，同時精進其戰鬥技藝。」")
                end
                remove_answer("魔法效應")
            elseif var_0000 == "戰士" then
                add_dialogue("「我雖身為戰士，卻畢生致力於和平。這世間的紛爭殺戮已然太多。人類好勇鬥狠的天性，就交由歷史去處置吧。我深信，習武之道在於止戈威懾。」")
                remove_answer("戰士")
            elseif var_0000 == "訓練" then
                if var_0001 == 7 then
                    add_dialogue("「我的訓練收費為 75 枚金幣。不知你的荷包可願意點頭？」")
                    if select_option() then
                        utility_stat_training_str_dex_int_0885(75, {1, 2, 6}) --- Guess: Trains magic-enhanced combat skill
                    else
                        add_dialogue("Denby 躬身一禮。「很遺憾我的學費對你而言過於高昂。或許日後你便能體會到在下所授之價值。」")
                    end
                else
                    add_dialogue("「若有意受訓，請於白晝時分再來。」")
                    remove_answer("訓練")
                end
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("Denby 雙掌合十，躬身行禮。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(49) --- Guess: Triggers a game event
    end
end