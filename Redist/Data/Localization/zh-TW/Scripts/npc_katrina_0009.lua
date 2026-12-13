--- Best guess: Handles dialogue with Katrina in New Magincia, discussing her life as a shepherd, local visitors, and a locket given to Henry, with options to join or leave.
function npc_katrina_0009(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(9)
        var_0000 = get_lord_or_lady()
        var_0001 = get_party_members()
        var_0002 = get_npc_name(9) --- Guess: Retrieves object reference from ID
        var_0003 = get_player_name()
        var_0004 = npc_id_in_party(3) --- Guess: Checks player status
        var_0005 = npc_id_in_party(1) --- Guess: Checks player status
        var_0006 = npc_id_in_party(4) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if npc_id_in_party(9) then
            add_answer("離隊")
        end
        if get_flag(397) then
            add_answer("Henry")
        end
        if get_flag(381) then
            add_answer("墜飾")
        end
        if get_flag(384) then
            add_answer("陌生人")
        end
        if not get_flag(28) then
            add_dialogue("你看見老夥伴 Katrina，她的容貌看起來只比你上次造訪時稍微年長了一點。")
            set_flag(28, true)
        else
            add_dialogue("「又見面了， " .. var_0003 .. "！」Katrina 微笑著向你打招呼。")
        end
        while true do
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「哎呀，」她朝你眨眨眼，「雖說已經過了許久，但你總不會把我忘了吧。我是 Katrina，你的老夥伴之一啊。」")
                add_dialogue("久別重逢，你們一同開懷地笑了起來。")
                add_answer({"時間", "老夥伴"})
                remove_answer("姓名")
            elseif var_0007 == "老夥伴" then
                add_dialogue("「啊，是的，Iolo、Shamino，還有 Dupre。」")
                remove_answer("老夥伴")
                add_answer({"Dupre", "Shamino", "Iolo"})
            elseif var_0007 == "時間" then
                add_dialogue("「雖說我們的世界與這裡的時間流逝相差甚大，但我敢肯定自己至少還是老了一點，」她和藹地說道。")
                remove_answer("時間")
            elseif var_0007 == "職業" then
                if not npc_id_in_party(9) then
                    add_dialogue("「唉呀，自從上次陪你冒險之後，我便在 New Magincia 定居下來，過著牧羊人寧靜的生活。」")
                    add_answer({"New Magincia", "牧羊人"})
                    if not npc_id_in_party(9) then
                        add_dialogue("「若你需要我，我可以再度加入你的隊伍。」")
                        add_answer("入隊")
                    end
                else
                    add_dialogue("「跟隨在你左右， " .. var_0000 .. "！我絕對不會想念 New Magincia 的！」")
                    add_answer("New Magincia")
                end
            elseif var_0007 == "牧羊人" then
                add_dialogue("「我照看著我的羊群，每當鎮民有需要時，我也會幫忙照料他們。」")
                remove_answer("牧羊人")
            elseif var_0007 == "入隊" then
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 6 then
                    add_dialogue("「這是我的榮幸， " .. var_0000 .. "!\"")
                    add_to_party(9) --- Guess: Removes object from game
                    add_answer("離隊")
                    remove_answer("入隊")
                else
                    add_dialogue("「我還是比較習慣人少一點的隊伍，聖者。或許改天吧。」")
                end
                remove_answer("入隊")
            elseif var_0007 == "離隊" then
                add_dialogue("「你要我在這兒等候，還是先回家去？」")
                save_answers()
                var_000B = ask_answer({"回家", "在此等候"})
                if var_000B == "在此等候" then
                    add_dialogue("「我很樂意在這裡等你回來。」")
                    remove_from_party(9) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(9, 15) --- Guess: Sets a generic object property
                    abort()
                else
                    add_dialogue("「既然你覺得這樣最好，那我就先回去。日後若還需要我，儘管開口便是。」")
                    remove_from_party(9) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(9, 11) --- Guess: Sets a generic object property
                    abort()
                end
            elseif var_0007 == "New Magincia" then
                add_dialogue("「我們在這裡與世隔絕，收不到任何外界的消息。這裡的生活跟你兩百年前上一次造訪不列顛尼亞時幾乎沒什麼兩樣。我在這兒交了不少朋友。」")
                add_answer("與世隔絕")
                remove_answer("New Magincia")
            elseif var_0007 == "與世隔絕" then
                add_dialogue("「我們就喜歡這份清靜。如今島上除了你之外，還來了另外三個陌生人。當然，你可算不上什麼陌生人。這已經是我們多年來見過最多訪客的一次了。~~不過別擔心， " .. var_0003 .. "，我很少感到孤單。」")
                remove_answer("與世隔絕")
                add_answer({"訪客", "孤單"})
            elseif var_0007 == "孤單" then
                add_dialogue("「我在這裡有很多朋友。覺得孤單時，我就會去找賢者 Alagner、造船匠 Russell 或小販 Henry 聊聊天。」")
                remove_answer("孤單")
                add_answer({"Henry", "Russell", "Alagner"})
            elseif var_0007 == "Alagner" then
                add_dialogue("「他是位博學多聞的智者，總能說出精彩的故事。Alagner 為了避開外界的紛擾而來到這裡，我也不清楚緣由。」")
                remove_answer("Alagner")
            elseif var_0007 == "Russell" then
                add_dialogue("「他有著水手的心胸、藝術家的靈魂和工匠的巧手。他始終未能實現揚帆環遊世界的夢想，只好讓自己打造的船隻替他去闖蕩。」")
                remove_answer("Russell")
            elseif var_0007 == "Henry" then
                add_dialogue("「多年來 Henry 一直是我非常要好的朋友。他是個單純善良的人，心中對任何人都不曾存有一絲怨恨。我很喜歡他，甚至送了他一件珍貴的傳家寶。」")
                remove_answer("Henry")
                add_answer("傳家寶")
            elseif var_0007 == "傳家寶" or var_0007 == "墜飾" then
                add_dialogue("「由於他手頭並不寬裕，我便把我的金墜飾送給 Henry，好讓他拿去向心上人 Constance 求愛。我最近都沒能跟他說上話，老實說，我有些擔心他。」")
                remove_answer({"墜飾", "傳家寶"})
                add_answer("擔心")
            elseif var_0007 == "擔心" then
                add_dialogue("「就在 Henry 帶著墜飾離開後不久，我看到島上那三個陌生人也朝著同一個方向晃了過去。」")
                remove_answer("擔心")
            elseif var_0007 == "陌生人" or var_0007 == "訪客" then
                add_dialogue("「那三位訪客來自 Buccaneer's Den。他們剛到不久時我碰見過他們，還簡短聊了幾句。Robin 就是那個打扮得像賭徒的傢伙，另外兩個名叫 Battles 和 Leavell 的人，看起來就像是流氓惡霸。」")
                remove_answer({"訪客", "陌生人"})
                set_flag(384, true)
            elseif var_0007 == "Iolo" then
                if not var_0005 then
                    add_dialogue("「Iolo 應該加入我們的隊伍，跟我們一起冒險才對。」")
                else
                    add_dialogue("「這許多年來你過得可好，Iolo？」")
                    second_speaker(1, 0, "「歲月對我可不像對妳這般仁慈啊，小姐。」")
                    add_dialogue("「哈！我看你還是跟從前一樣油嘴滑舌呢，Iolo。」")
                end
                remove_answer("Iolo")
            elseif var_0007 == "Shamino" then
                if not var_0004 then
                    add_dialogue("「Shamino 也應該在我們身邊才是。」")
                else
                    add_dialogue("「Shamino，我沒看錯吧，你頭上是不是長白頭髮了？」")
                    second_speaker(3, 0, "「才沒有！在哪裡？」")
                    add_dialogue("「或許只是光線的錯覺罷了。」")
                end
                remove_answer("Shamino")
            elseif var_0007 == "Dupre" then
                if not var_0006 then
                    add_dialogue("「我還真有點想念 Dupre 呢。自從他受封為騎士之後，我就再也沒見過他了。」")
                else
                    add_dialogue("「Dupre 爵士，你的『學業』修完了嗎？」")
                    second_speaker(4, 0, "Dupre 一臉困惑。「我的學業，小姐？」")
                    add_dialogue("「就是走遍不列顛尼亞各大酒館的研究啊！」")
                    second_speaker(4, 0, "「啊，對、當然，我的學業！持續進修對我來說一向是最要緊的事。」")
                end
                remove_answer("Dupre")
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「願你諸事順心， " .. var_0003 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(9) --- Guess: Triggers a game event
    end
end