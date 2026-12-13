--- Best guess: Manages Vokes's dialogue, a fighter at the Library of Scars in Jhelom, discussing his role, the honor flag theft, and duels with Sprellic, with flag-based combat triggers and banter with Syria.
function npc_vokes_0125(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(125)
        end
        return
    end

    start_conversation()
    switch_talk_to(125)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_npc_name(125)
    var_0003 = get_npc_name(127)
    var_0004 = get_npc_name(126)
    var_0005 = npc_id_in_party(126)
    var_0006 = npc_id_in_party(127)
    if not get_flag(375) then
        add_dialogue("你看見一名武者。他向你致意時，嗓音如雷鳴般宏亮。「向你致敬， " .. var_0000 .. "!\"")
        set_flag(375, true)
    else
        add_dialogue("「那麼，我再度為你效勞，」Vokes 吼道。")
    end
    if not get_flag(360) then
        add_dialogue("「你若有意歸還傷痕圖書館的榮譽旗幟，按理自當將它交還給 Syria，旗幟失竊時正是她在看守著。請務必這麼做。」")
        return
    end
    if get_flag(368) then
        if var_0001 == 4 then
            add_dialogue("「這麼說，你想替膽小鬼 Sprellic 出戰了！那我也別無選擇，只好親自結果了你！」")
            utility_set_party_quest_prop8_1041(100)
            set_alignment(3, var_0002)
            set_alignment(3, var_0004)
            set_alignment(3, var_0003)
            set_schedule_type(0, var_0002)
            set_schedule_type(0, var_0003)
            set_schedule_type(0, var_0004)
            return
        else
            add_dialogue("「這麼說，你想替膽小鬼 Sprellic 出戰了！明日正午在決鬥場見吧！」")
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我名叫 Vokes， " .. var_0000 .. "。像山一樣魁梧，像牛一樣強壯，像……嗯，比你這輩子交手過的任何對手都還要兇猛！」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「職業！我可沒興趣耕田或是叫賣蔬菜， " .. var_0000 .. "！我靠這條揮劍的手臂賺取金幣，」他一邊說著，一邊秀出他強壯的二頭肌。「現在我正在 Jhelom 跟隨 De Snel 繼續深造我的本業，等我學成之後，我的身價可是會水漲船高的！」")
            add_answer("Jhelom")
        elseif answer == "Jhelom" then
            add_dialogue("「我就出生在這裡！這地方難道不棒嗎？！試想，無論任何一天、任何時辰，你都能毫無緣由地跟任何人展開決鬥！這才叫做文明的好處啊！」")
            add_answer("決鬥")
            remove_answer("Jhelom")
        elseif answer == "決鬥" then
            add_dialogue("「這是一種責任，沒錯，甚至是一種必要。身為榮譽之人的代價，就是必須捍衛自己的名譽。誰也說不準下一個玷污自己名譽的污點會在何時何地出現。就拿那個蠢貨 Sprellic 來說吧，正是絕佳的例子！」")
            if var_0005 then
                switch_talk_to(126)
                add_dialogue("「我肯定會在他的名譽上留下一道污點。一道血紅色的污點！」")
                _hide_npc(126)
                switch_talk_to(125)
            end
            add_answer("Sprellic")
            remove_answer("決鬥")
        elseif answer == "Sprellic" then
            if not get_flag(356) then
                add_dialogue("「那個該死的蠢貨壓根沒想到，他偷拿我們的榮譽旗幟時會被人撞見。因此，他從沒想過自己得為我們受辱的名譽打一場決鬥。但如今全鎮都在議論這件事，我們絕不可能忍氣吞聲、不替自己討回公道。更何況他還拒絕歸還他從我們這裡拿走的東西。」")
                if var_0006 then
                    switch_talk_to(127)
                    add_dialogue("「要不是他如此無恥，早該看出自己行徑的愚蠢了。現在就由我們來讓他見識見識吧！」")
                    _hide_npc(127)
                    switch_talk_to(125)
                end
                add_answer("榮譽旗幟")
                if get_flag(390) then
                    add_answer("誤會")
                end
            else
                add_dialogue("「要是他沒把榮譽旗幟還給我們，我敢對天發誓，我們非得殺了他不可。」")
            end
            remove_answer("Sprellic")
        elseif answer == "榮譽旗幟" then
            add_dialogue("「關於傷痕圖書館的榮譽旗幟，有一項人盡皆知且流傳已久的傳統。據說把旗幟從牆上取下，就意味著取旗之人宣稱自己能打贏這所武館裡的任何學員。這同時也是一種極為無禮的挑釁，等同於認定這所武館所授的戰技低人一等——而傷痕圖書館的武藝絕非如此！」")
            add_answer("傷痕圖書館")
            remove_answer("榮譽旗幟")
        elseif answer == "誤會" then
            add_dialogue("「我也聽過那套什麼全是誤會的鬼話。唯一被誤會的事，恐怕是等我們收拾完 Sprellic 後，他會有多難看！」")
            remove_answer("誤會")
        elseif answer == "傷痕圖書館" then
            add_dialogue("「傷痕圖書館傳授的是至高無上的戰鬥流派！能讓你藉助 De Snel 大師精妙絕倫的奇謀詭道，在對陣中佔盡上風，將敵手徹底擊潰！」")
            add_answer("De Snel")
            remove_answer("傷痕圖書館")
        elseif answer == "De Snel" then
            add_dialogue("「他是個天才。或許是有史以來最偉大的軍事奇才。他親口這麼跟我們說的！」")
            remove_answer("De Snel")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「要是我沒死成，而你也沒有喪命，或許將來哪天我們還能一起舉杯共飲呢！」")
    return
end