--- Best guess: Handles dialogue with Coop, manager of Iolo's Bows and member of The Avatars, discussing his shop, archery aspirations, and performances, with special interactions when Iolo is present.
function npc_coop_0054(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(54)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(54) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0004 = npc_id_in_party(39) --- Guess: Checks player status
            var_0005 = npc_id_in_party(40) --- Guess: Checks player status
            if var_0004 and var_0005 then
                add_dialogue("Coop 正與『聖者樂團』同台演出。他看見你便說道：「呃，今晚台下有位特別的聽眾，接下來這首曲子就獻給他們。」")
                add_dialogue("他向團員打個暗號，一行人隨即開始演奏。他開口唱起以下歌詞：")
                add_dialogue("「馳騁天下萬里行——戰吼響徹切莫輕！」")
                add_dialogue("「四海征戰為美德，引得佳人暗嘆情。」")
                add_dialogue("接著 Neno 與 Judith 一同加入副歌合唱：")
                add_dialogue("「喔，聖者正是吾等輩，美德高尚耀光輝！」")
                add_dialogue("「巨魔妖獸速退避，莫成席上盤中味！」")
                add_dialogue("「解救窈窕諸淑女，膽敢單挑海盜賊！」")
                add_dialogue("「邪惡巫妖何足懼，群魔盡滅我凱旋歸！」")
                add_dialogue("「我們就是聖——者！我們就是聖——者！我們就是聖——者——團！」")
                add_dialogue("台下掌聲雷動，歡聲震天。")
                var_0006 = npc_id_in_party(1) --- Guess: Checks player status
                if var_0006 then
                    second_speaker(1, 0, "「嗯哼。他們肯定是遠遠就看見你來了， " .. var_0001 .. ".\"")
                end
                abort()
            else
                add_dialogue("「現在可不能停下來聊天！我趕著去參加聖者樂團的演出，已經遲到了！記得來藍野豬酒館聽我們演奏啊！」")
                abort()
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        var_0006 = npc_id_in_party(1) --- Guess: Checks player status
        if var_0006 then
            add_answer("Iolo")
        end
        if not get_flag(183) then
            add_dialogue("你看見一位身材精瘦的年輕少年。")
            if var_0006 then
                second_speaker(1, 0, "「嗨，小子！這位就是 " .. var_0000 .. "，大名鼎鼎的聖者！而這是我的年輕學徒 Coop。最近生意如何啊，Coop？」")
                add_dialogue("「還不算太糟，大人。我今天早上賣出了一把三連弩呢。」")
                second_speaker(1, 0, "「太棒了！太棒了！財源滾滾來，這正是我常掛在嘴邊的話！」")
            end
            set_flag(183, true)
        else
            add_dialogue("「你好！」Coop 說道。")
        end
        while true do
            coroutine.yield()
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「我叫 Coop。」")
                remove_answer("姓名")
            elseif var_0007 == "職業" then
                add_dialogue("「我是 Iolo 弓箭店的店長！Iolo 大師把這份重任託付給了我！」")
                if var_0003 == 7 then
                    add_dialogue("「只要你有任何弓箭方面的需求，儘管開口吧！」")
                    add_answer({"買賣", "弓箭"})
                else
                    add_dialogue("「等店裡開門營業時，你可一定要過來逛逛！」")
                end
                add_answer({"重任", "Iolo 弓箭店"})
            elseif var_0007 == "Iolo 弓箭店" then
                add_dialogue("「Iolo 許多年以前就開了這家店。前陣子他還在 Serpent's Hold 開了分店『Iolo 南方分店』。他現在可真是個了不起的大老闆了！」")
                remove_answer("Iolo 弓箭店")
            elseif var_0007 == "重任" then
                add_dialogue("「我雖然平時賣貨，但也立志成為一名神射手，讓 Iolo 的美名流傳下去！Iolo 把我教得可好了！」")
                if var_0006 then
                    second_speaker(1, 0, "「沒錯，這小子很有天分！早在我教他第一堂課之前，他就已經很出色了。」")
                end
                add_dialogue("「我多麼希望能加入你們的隊伍去冒險啊！只可惜那樣一來就沒人顧店了，所以我走不開。但總有一天……總之，晚上我會和一支樂團一起唱歌自娛。」")
                remove_answer("重任")
                add_answer("唱歌")
            elseif var_0007 == "Iolo" then
                add_dialogue("「老闆好！」")
                second_speaker(1, 0, "「早啊，小子。你氣色不錯嘛。」")
                add_dialogue("「您也是啊，大人！」")
                remove_answer("Iolo")
            elseif var_0007 == "唱歌" then
                add_dialogue("「我的樂團名叫……呃，叫做『聖者樂團』。希望這不會冒犯到你。」")
                remove_answer("唱歌")
                add_answer("聖者樂團")
            elseif var_0007 == "聖者樂團" then
                add_dialogue("「樂團裡只有我和兩位來自音樂廳的樂手。我們每晚都在藍野豬酒館演出。我負責主唱和填詞，另外兩位負責演奏樂器。請務必來聽我們表演！」")
                remove_answer("聖者樂團")
            elseif var_0007 == "弓箭" then
                add_dialogue("「我們販售各式各樣的弓，還有箭矢與弩箭。如果你想要買些什麼，請儘管告訴我！」")
                remove_answer("弓箭")
            elseif var_0007 == "買賣" then
                utility_npc_health_combat_status_0867() --- Guess: Processes archery equipment purchase
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「再見！」")
    elseif eventid == 0 then
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(54) --- Guess: Gets object state
        if var_0003 == 7 then
            var_0007 = random(1, 4)
            if var_0007 == 1 then
                var_0008 = "「要箭嗎？還是弓？」"
            elseif var_0007 == 2 then
                var_0008 = "「Iolo 弓箭店開張囉！」"
            elseif var_0007 == 3 then
                var_0008 = "「弩箭？還是箭矢？」"
            elseif var_0007 == 4 then
                var_0008 = "「精良弓箭裝備！」"
            end
            bark(54, var_0008)
        else
            utility_npc_random_bark_1070(54) --- Guess: Triggers a game event
        end
    end
end