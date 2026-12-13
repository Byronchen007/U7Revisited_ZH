--- Best guess: Handles dialogue with Leavell, a bodyguard for Robin in New Magincia, discussing his criminal past, his partner Battles, their employer Robin's gambling, and a locket possibly held by Robin.
function npc_leavell_0136(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        switch_talk_to(136)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = npc_id_in_party(134) --- Guess: Checks player status
        var_0003 = npc_id_in_party(135) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(381) then
            add_answer("墜飾")
        end
        if not get_flag(401) then
            add_dialogue("你看見一名年輕男子正將一把匕首立在指尖上保持平衡。他極力裝作沒看見你。")
            set_flag(401, true)
            if get_flag(384) then
                add_answer("陌生人")
            end
        else
            add_dialogue("Leavell 將匕首穩在指尖上。電光石火間，他凌空一把抓起匕首指向你，雙眼緊盯著你的眼睛。")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是 Leavell。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「我和 Battles 一樣，都是 Robin 老爺的保鑣。若不是他，我現在早就在大牢裡蹲著，而不是待在 New Magincia 了。」")
                add_answer({"New Magincia", "大牢", "Robin", "Battles"})
            elseif var_0001 == "陌生人" then
                add_dialogue("「我不知道你在說什麼。」")
                remove_answer("陌生人")
            elseif var_0001 == "Battles" then
                add_dialogue("「他眼神如鷹隼般銳利，身手比貓還要敏捷。你最好對他放尊重點。」")
                if var_0003 then
                    second_speaker(135, 0, "「哈！哈！你說得太對了，Leavell！」")
                end
                remove_answer("Battles")
                add_answer({"尊重", "敏捷", "眼神"})
            elseif var_0001 == "眼神" then
                add_dialogue("「若不是 Battles 提前察覺那場逼近的風暴，我們大夥兒肯定全都沒命了！」")
                remove_answer("眼神")
                add_answer("風暴")
            elseif var_0001 == "風暴" then
                add_dialogue("「那場風暴讓我們的船受創嚴重，但說實話，我見過更糟的場面。」")
                remove_answer("風暴")
            elseif var_0001 == "敏捷" then
                add_dialogue("「我親眼見過 Battles 的反應比毒蛇還快。」")
                remove_answer("敏捷")
            elseif var_0001 == "大牢" then
                add_dialogue("「沒錯，我幹過些足以蹲大牢的勾當。但我對自己的人生問心無愧，也沒必要向你交代什麼。」")
                remove_answer("大牢")
            elseif var_0001 == "尊重" then
                add_dialogue("「既然說到這份上，你對我也最好尊重點。」Leavell 冷笑著說道。")
                remove_answer("尊重")
            elseif var_0001 == "Robin" then
                add_dialogue("「他的本行是個賭徒，專在 Buccaneer's Den 的遊戲屋賭桌上贏錢。」")
                if var_0002 then
                    second_speaker(134, 0, "「很快我們就會回去，到時金幣又會像甘醇的美酒般源源不絕地流進口袋，是吧，Leavell？」")
                end
                add_answer({"Buccaneer's Den", "本行"})
                remove_answer("Robin")
            elseif var_0001 == "本行" then
                add_dialogue("「賭博是 Robin 賺錢的營生。但他整天把不列顛王掛在嘴邊，不知情的人還以為他自己是什麼皇室貴族呢！」")
                if var_0002 then
                    add_dialogue("Leavell 臉上突然露出一絲尷尬的神情，隨即閉口不言。")
                    second_speaker(134, 0, "「這件事到此為止，Leavell！」")
                end
                remove_answer("本行")
            elseif var_0001 == "Buccaneer's Den" then
                add_dialogue("「上次我們在那裡時碰上了點倒楣事。遊戲屋的『先生』識破了 Robin 老爺的必勝法，害他輸掉了大把金幣。」")
                add_answer({"必勝法", "先生"})
                remove_answer("Buccaneer's Den")
            elseif var_0001 == "必勝法" then
                add_dialogue("「他在幸運屋的各式賭局裡都想出了一套高明的出老千法子。我敢說，那幫他賺進了足足比他體重還重好幾倍的金幣。」")
                remove_answer("必勝法")
            elseif var_0001 == "先生" then
                add_dialogue("「當 Robin 老爺還不出賭債時，『先生』便派了他手下的打手 Sintag 和一幫惡棍來追殺我們。我們只好搭上第一班離開 Buccaneer's Den 的船逃命。至於他為什麼被叫做『先生』，我就不清楚了。」")
                add_answer({"船隻", "Sintag"})
                remove_answer("先生")
            elseif var_0001 == "Sintag" then
                add_dialogue("「我和 Battles 絕對有本事擺平 Sintag……」")
                if var_0003 then
                    second_speaker(135, 0, "「沒錯，你說得太對了，我們絕對收拾得了他！我們會像宰羊一樣割開他的喉嚨！哈！」")
                end
                add_dialogue("「但 Gordy 雇了一大群惡徒來追趕我們。真是可惜，我本來還想好好教訓他一兩頓呢。事實上，總有一天我會這麼做的。」")
                remove_answer("Sintag")
            elseif var_0001 == "船隻" then
                add_dialogue("「我們搭乘的船沉了，害我們受困在這裡。能保住小命逃到 New Magincia 已經算走運了！」")
                add_answer({"受困", "沉船"})
                remove_answer("船隻")
            elseif var_0001 == "沉船" then
                add_dialogue("「船員們簡直不敢相信！那艘船幾乎是全新的，從 Minoc 一路航行過來都沒出過半點問題。事實上，那是那艘船頭一次遇上風暴。船員們無一生還，真是一群可憐蟲。」")
                remove_answer("沉船")
            elseif var_0001 == "受困" then
                add_dialogue("「如果你有辦法送我們回 Buccaneer's Den，Robin 老爺一定會重重賞你。」")
                remove_answer("受困")
            elseif var_0001 == "New Magincia" then
                add_dialogue("「一群鄉巴佬蠢蛋和綿羊。這整座鎮上唯一值得多看一眼的，只有 Constance。」")
                add_answer({"Constance", "蠢蛋與綿羊"})
                remove_answer("New Magincia")
            elseif var_0001 == "蠢蛋與綿羊" then
                add_dialogue("「在這裡，不是蠢蛋就是綿羊。這鬼地方與世隔絕到極其落後，更糟的是，他們還樂在其中！」")
                remove_answer("蠢蛋與綿羊")
            elseif var_0001 == "Constance" then
                add_dialogue("「那姑娘可真讓男人走起路來都輕快了幾分！我們可都盯上她了，沒錯！」Leavell 急忙清了清嗓子，眼神短暫地從你身上移開。")
                remove_answer("Constance")
            elseif var_0001 == "墜飾" then
                add_dialogue("「雖然我自己沒見過什麼墜飾，但或許你該去問問 Robin 老爺。」")
                remove_answer("墜飾")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("說完，Leavell 又回去把玩他的匕首了。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(136) --- Guess: Triggers a game event
    end
end