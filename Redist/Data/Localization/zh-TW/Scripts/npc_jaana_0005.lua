--- Best guess: Handles dialogue with Jaana in Cove, discussing her role as a healer, magic issues, and relationship with Lord Heather, with options to join or heal.
function npc_jaana_0005(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    if eventid == 1 then
        switch_talk_to(5)
        var_0000 = get_lord_or_lady()
        var_0001 = get_npc_name(5) --- Guess: Retrieves object reference from ID
        var_0002 = get_player_name()
        add_answer({"告辭", "職業", "姓名"})
        if npc_id_in_party(5) then
            add_answer("離隊")
        elseif not get_flag(24) then
            add_answer("入隊")
        end
        if get_flag(228) and get_flag(239) then
            add_answer("Heather 領主")
        end
        if get_flag(40) then
            add_answer("治療")
        end
        if not get_flag(24) then
            add_dialogue("你驚訝地看見你的老夥伴 Jaana，自上次別後，她看起來只略添了幾分歲月痕跡。")
            set_flag(24, true)
        else
            add_dialogue("「怎麼了， " .. var_0002 .. "？」Jaana 問道。")
        end
        while true do
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「哎呀，我是 Jaana 呀。你該不會忘記我了吧！」")
                remove_answer("姓名")
                if get_flag(228) then
                    add_answer("Heather 領主")
                end
                set_flag(239, true)
            elseif var_0003 == "職業" then
                add_dialogue("「我擔任 Cove 的治療師已經有一段時日了，可以為你提供治療服務。自從魔法變得不再可靠，我一直渴望重新加入像老友們這樣的冒險隊伍。我真懷念過去的生活！」")
                add_answer({"魔法", "老友", "治療"})
                set_flag(40, true)
                if not npc_id_in_party(5) then
                    add_answer("入隊")
                end
            elseif var_0003 == "治療" then
                if npc_id_in_party(5) then
                    if get_flag(41) then
                        var_0004 = get_timer(10) --- Guess: Checks party status or conditions
                    else
                        var_0004 = 5
                    end
                    if var_0004 < 4 then
                        add_dialogue("「抱歉，我得先休息一會兒，才能再度施展治療。」")
                    else
                        utility_human_healer_services_0926(0, 0, 0) --- Guess: Heals party member
                    end
                else
                    utility_human_healer_services_0926(400, 15, 30) --- Guess: Heals party member
                end
            elseif var_0003 == "老友" then
                add_dialogue("「我們的老朋友——Iolo、Shamino 還有 Dupre。那些以不列顛王之名征討邪惡的勇士們！」")
                remove_answer("老友")
                add_answer({"不列顛王", "Dupre", "Shamino", "Iolo"})
            elseif var_0003 == "入隊" then
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 8 then
                    add_dialogue("「我很榮幸能與你同行， " .. var_0000 .. "!\"")
                    add_to_party(5) --- Guess: Removes object from game
                    add_answer("離隊")
                    remove_answer("入隊")
                else
                    add_dialogue("「我看你的隊伍裡同行的人數已經太多了。我會等到有人離隊，等你再次開口相邀。」")
                end
            elseif var_0003 == "離隊" then
                add_dialogue("「你希望我在這裡等候，還是先回家去呢？」")
                save_answers()
                var_0009 = ask_answer({"先回家", "在此等候"})
                if var_0009 == "在此等候" then
                    add_dialogue("「好的。我會在這裡靜候你歸來。」")
                    remove_from_party(5) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(5, 15) --- Guess: Sets a generic object property
                    abort()
                else
                    add_dialogue("「我會遵從你的意思。日後若你再來相邀，我隨時樂意歸隊。再會了。」")
                    remove_from_party(5) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(5, 11) --- Guess: Sets a generic object property
                    abort()
                end
            elseif var_0003 == "魔法" then
                if not get_flag(3) then
                    add_dialogue("「空氣中似乎有某種異樣干擾了我的魔法，但萬幸我的神智還算清醒。你可曾注意到，這片土地上的法師們都神智失常了嗎？這實在令人不安。不過，大多數時候我還是勉強能施展一兩個法術。」")
                else
                    add_dialogue("「我感覺乙太如今正順暢地流動著。魔法再度復甦了！」")
                end
                remove_answer("魔法")
            elseif var_0003 == "Heather 領主" then
                add_dialogue("Jaana 雙頰微紅。「是的，我與我們鎮上的市長已經交往好一陣子了。」")
                remove_answer("Heather 領主")
                var_000A = npc_id_in_party(77) --- Guess: Checks player status
                if var_000A then
                    second_speaker(77, 0, "「我看你似乎要離開 Cove 一陣子了，親愛的？」")
                    add_dialogue("「是的，大人。但我一定會回來的，我向你保證。」")
                    second_speaker(77, 0, "「我會試著不為你擔憂，但這恐怕很難做到。」")
                    add_dialogue("「別擔心。有聖者在身邊，我會很安全的。」")
                    second_speaker(77, 0, "「我也盼望如此。」市長輕擁了 Jaana。")
                end
            elseif var_0003 == "Iolo" then
                var_000B = npc_id_in_party(1) --- Guess: Checks player status
                if not var_000B then
                    add_dialogue("「他在哪裡呢？能見到他真是太好了！」")
                else
                    add_dialogue("「我看他還是老樣子嘛！或許腰圍比以前稍微寬了一點……不過太久沒出門冒險，這也是在所難免的啦！」")
                    second_speaker(1, 0, "「妳這話是什麼意思？還『稍微寬了一點』呢！」")
                    add_dialogue("「沒有冒犯的意思啦，Iolo！」")
                end
                remove_answer("Iolo")
            elseif var_0003 == "Shamino" then
                var_000C = npc_id_in_party(3) --- Guess: Checks player status
                if not var_000C then
                    add_dialogue("「哦，我真想見見他。不曉得他現在人在何處。」")
                else
                    add_dialogue("「Shamino，你看起來可不再是個『毛頭小子』了呢！發生什麼事啦？難道你已經邁入三十歲的『高齡』了嗎？」")
                    second_speaker(3, 0, "「哼。我內心依然是個少年。」")
                    add_dialogue("「那我就放心了。」她俏皮地咧嘴一笑。")
                end
                remove_answer("Shamino")
            elseif var_0003 == "Dupre" then
                var_000D = npc_id_in_party(4) --- Guess: Checks player status
                if not var_000D then
                    add_dialogue("「我真懷念跟那個壞傢伙喝上幾杯的日子！咱們去找那位騎士吧！」")
                else
                    add_dialogue("「身為一位新晉受封的騎士，他倒還保有那副俊朗的外貌和少年般的魅力，不是嗎？」")
                    second_speaker(4, 0, "「妳想說的是『男子漢』的魅力，對吧？」")
                    add_dialogue("「哦，失禮了，閣下。你這副幼稚的模樣一時讓我搞混了呢。」")
                    switch_talk_to(4)
                    add_dialogue("「難道你就這麼任由她取笑我嗎， " .. var_0002 .. "?\"")
                    var_000E = select_option()
                    if var_000E then
                        add_dialogue("Dupre 氣得啞口無言，賭氣轉過身去。")
                        hide_npc(4)
                    else
                        add_dialogue("「很好！」Jaana 在他背後朝你眨了眨眼。")
                        hide_npc(4)
                    end
                end
                remove_answer("Dupre")
            elseif var_0003 == "不列顛王" then
                add_dialogue("「我已經許多年未曾見過我們的君主了。」")
                remove_answer("不列顛王")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(5) --- Guess: Triggers a game event
    end
end