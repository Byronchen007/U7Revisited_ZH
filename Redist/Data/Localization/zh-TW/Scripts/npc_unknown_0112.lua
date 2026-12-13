--- Best guess: Handles dialogue with D'Rel, a prisoner in Yew's Abbey prison, discussing his incarceration for tax evasion, his disdain for the Britannian Tax Council, Sir Jeff, and Goth, and his connection to Hook from Buccaneer's Den.
function npc_unknown_0112(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(112)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = "Nystul"
        var_0004 = "Geoffrey"
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(330) then
            add_dialogue("你看見一名長相粗獷、臉上帶著怨憤神色的男子。")
            set_flag(330, true)
        else
            add_dialogue("D'Rel 對著你怒目而視。「見鬼了，你到底想幹嘛？」")
        end
        while true do
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「你管一個苦命傢伙叫什麼名字幹嘛？」")
                add_answer({"在乎", "苦命傢伙"})
                remove_answer("姓名")
            elseif var_0005 == "苦命傢伙" then
                add_dialogue("「他們把老子關在這裡等死，真是可惡！」")
                remove_answer("苦命傢伙")
                add_answer({"等死", "他們"})
            elseif var_0005 == "他們" then
                add_dialogue("「是不列顛尼亞稅務委員會幹的好事。就是他們，還有這裡的那兩個人——Jeff 爵士和 Goth。」")
                remove_answer("他們")
                add_answer({"Goth", "Jeff 爵士"})
                if not var_0002 then
                    add_answer("不列顛尼亞稅務委員會")
                end
            elseif var_0005 == "等死" then
                add_dialogue("「他們告訴我這輩子都別想出去了。而我也沒理由懷疑他們不是來真的！」")
                remove_answer("等死")
            elseif var_0005 == "Jeff 爵士" then
                add_dialogue("「那個自命不凡的混帳以為自己高人一等，凌駕於不列顛尼亞所有人之上。就憑他主持高等法院，就以為自己能對任何人大放厥詞、妄下判決。」")
                remove_answer("Jeff 爵士")
            elseif var_0005 == "Goth" then
                add_dialogue("「那個偷雞摸狗的無賴比我更該被關進這兒！要是你有得選，千萬別相信他。」")
                remove_answer("Goth")
            elseif var_0005 == "不列顛尼亞稅務委員會" then
                add_dialogue("「全是群強盜，一丘之貉！淨想著刮走別人辛苦賺來的金子。要是他們肯自己出去賺錢，或許就用不著搜刮我們的銀兩了！」")
                var_0002 = true
                remove_answer("不列顛尼亞稅務委員會")
            elseif var_0005 == "在乎" then
                add_dialogue("「你在乎，是嗎？那好吧。只要你報上你的大名，我就告訴你我叫什麼，一言為定？」")
                var_0005 = select_option()
                if var_0005 then
                    var_0006 = ask_answer({var_0000, var_0003, var_0004})
                    add_dialogue("\"" .. var_0006 .. "，是吧。好極了，一言既出，駟馬難追。我叫 D'Rel。」")
                else
                    add_dialogue("「我早料到了。」")
                end
                remove_answer("在乎")
            elseif var_0005 == "職業" then
                add_dialogue("「現在沒有。不過在把這鬼地方當成家之前，我是名水手，一名……來自 Buccaneer's Den 的私掠船員。」")
                add_answer({"Buccaneer's Den", "你的家"})
            elseif var_0005 == "你的家" then
                add_dialogue("「唉，其實我是因為沒繳稅才被關進來的。說到底，錢是……我賺來的，憑什麼要交給不列顛尼亞稅務委員會？」")
                remove_answer("你的家")
                if not var_0002 then
                    add_answer("不列顛尼亞稅務委員會")
                end
            elseif var_0005 == "Buccaneer's Den" then
                add_dialogue("「你聽說過 Buccaneer's Den 吧，沒錯吧？就是大陸正東方的那座島。那裡住著裝木頭義肢、手裝鐵鉤、肩膀上停著鸚鵡的那種漢子！哈！哈！」")
                remove_answer("Buccaneer's Den")
                if get_flag(67) then
                    add_answer("Hook")
                end
            elseif var_0005 == "Hook" then
                add_dialogue("「沒錯，我認識 Hook。你在找他嗎？他是 Buccaneer's Den 來的人。他平常都跟一隻名叫 Forskis 還是什麼的石像鬼結伴同行。要是你見到他，替我向他……問聲好啊。」他揮了揮緊握的拳頭。")
                remove_answer("Hook")
                set_flag(309, true)
                utility_set_party_quest_prop8_1041(10) --- Guess: Submits item or advances quest
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「滾吧，別讓老子再看見你的臉！」")
    elseif eventid == 0 then
        abort()
    end
end