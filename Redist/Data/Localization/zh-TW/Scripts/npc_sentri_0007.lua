--- Best guess: Handles dialogue with Sentri in Britain, discussing his role as a combat trainer, with options to join, train, or leave.
function npc_sentri_0007(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    if eventid == 1 then
        switch_talk_to(7)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = is_player_female()
        var_0002 = get_party_members()
        var_0003 = get_npc_name(7) --- Guess: Retrieves object reference from ID
        var_0004 = get_player_name()
        var_0005 = get_schedule(7) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if npc_id_in_party(7) then
            add_answer("離隊")
        end
        if not get_flag(26) then
            add_dialogue("你看見一名英俊瀟灑、身材修長的男子，衣著時髦，風度翩翩。")
            set_flag(26, true)
        else
            add_dialogue("「我能為你效什麼勞呢， " .. var_0004 .. "？」Sentri 問道。")
        end
        while true do
            var_0006 = get_answer()
            if var_0006 == "姓名" then
                add_dialogue("「你不記得我了嗎？我是 Sentri！我們過去曾一起去冒險呢！」")
                remove_answer("姓名")
            elseif var_0006 == "職業" then
                add_dialogue("「沒和老朋友去冒險的時候，我在 Britain 擔任訓練師。我專精於劍術戰鬥。正如你所記得的，我在這方面相當拿手。」")
                if not npc_id_in_party(7) then
                    add_dialogue("「不過只要你的隊伍還不算太擁擠，我願意放下手邊的一切加入你們。」")
                    add_answer("入隊")
                end
                add_answer({"朋友", "訓練", "劍術", "Britain"})
            elseif var_0006 == "朋友" then
                add_dialogue("「我不太常見到我們的老朋友 Iolo、Shamino 或是 Dupre。」")
                remove_answer("朋友")
                add_answer({"Dupre", "Shamino", "Iolo"})
            elseif var_0006 == "劍術" then
                add_dialogue("Sentri 拔劍的速度快如閃電。他俐落地舞出幾招華麗的劍花，劍鋒劃破空氣。「凡是領教過我劍法的人，沒有一個敵人能站得住腳！」")
                remove_answer("劍術")
            elseif var_0006 == "入隊" then
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 6 then
                    add_dialogue("Sentri 躬身行禮。「我非常榮幸能加入你的隊伍。」")
                    set_flag(219, true)
                    add_to_party(7) --- Guess: Removes object from game
                    add_answer("離隊")
                else
                    add_dialogue("「我喜歡人少一點的隊伍，聖者。你現在同行的夥伴對我來說太多了。若是途中有人離隊，再回來找我，我很樂意加入你。」")
                end
                remove_answer("入隊")
            elseif var_0006 == "離隊" then
                add_dialogue("「你希望我在這裡等候，還是先回家去？」")
                save_answers()
                var_000A = ask_answer({"回家", "在這裡等候"})
                if var_000A == "在這裡等候" then
                    add_dialogue("「很好。我會一直在這裡等著，直到你回來為止。」")
                    set_flag(219, false)
                    remove_from_party(7) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(7, 15) --- Guess: Sets a generic object property
                    abort()
                else
                    add_dialogue("「後會有期， " .. var_0004 .. "。若是你日後還需要我的劍術相助，我定當欣然效勞。」")
                    set_flag(219, false)
                    remove_from_party(7) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(7, 11) --- Guess: Sets a generic object property
                    abort()
                end
            elseif var_0006 == "Britain" then
                add_dialogue("「我對這座城市已經感到厭倦了。它正經歷著城裡的中產階級所不知道的成長陣痛。一切並不像貴族老爺們所粉飾的那般平靜祥和。」")
                remove_answer("Britain")
                add_answer("並不平靜")
            elseif var_0006 == "並不平靜" then
                add_dialogue("「嗯，舉個例子吧，試著去看看那些較小的城鎮，好比說 Paws。那是窮人居住的地方，到處都散發著惡臭，而且它就緊鄰著 Britain 的城鎮邊界之外。我們應該把更多資金投入改善整片國土的民生，而不是只在首都大興土木。真不知道不列顛王在想些什麼！」")
                remove_answer("並不平靜")
                add_answer("不列顛王")
            elseif var_0006 == "訓練" then
                if not get_flag(219) then
                    var_0005 = get_schedule(7) --- Guess: Gets object state
                    if var_0005 == 27 or var_0005 == 11 or var_0005 == 15 then
                        add_dialogue("「我每次訓練的費用是 30 枚金幣。這樣可以嗎？」")
                        var_000B = select_option()
                        if var_000B then
                            utility_combat_training_sentri_0997(30, 1) --- Guess: Trains a skill
                        else
                            add_dialogue("「那我就去敲詐別人囉！」Sentri 放聲大笑。")
                        end
                    else
                        add_dialogue("「恐怕我必須遵守規定，只在營業時間內進行訓練。這條規矩適用於我『所有的』朋友。」")
                        remove_answer("訓練")
                    end
                else
                    add_dialogue("「既然我已是你的隊友，我就免費為你訓練吧！」")
                    utility_combat_training_sentri_0997(0, 1) --- Guess: Trains a skill
                end
            elseif var_0006 == "Iolo" then
                var_000C = npc_id_in_party(1) --- Guess: Checks player status
                if var_000C then
                    add_dialogue("「近來可好啊，朋友？你看起來自己也該好好訓練一下了呢！」")
                    second_speaker(1, 0, "「這是怎麼回事？每個人都要拿我的身材開玩笑嗎！」")
                    add_dialogue("「我可沒在開玩笑，Iolo。我是認真的！」Sentri 笑著說。")
                else
                    add_dialogue("「我真想念那傢伙！」")
                end
                remove_answer("Iolo")
            elseif var_0006 == "Shamino" then
                var_000D = npc_id_in_party(3) --- Guess: Checks player status
                if var_000D then
                    add_dialogue("「說起來，Shamino，你現在還整天穿著女裝到處晃嗎？」")
                    second_speaker(3, 0, "「——什麼？！？！」")
                    add_dialogue("「還是說你現在步入中年了，正把大好時光虛耗在治療師的小屋裡？」")
                    second_speaker(3, 0, "「說話小心點，朋友。你這是在挑釁嗎！」")
                    add_dialogue("Sentri 友善地輕捶了一下 Shamino。「這不過就是幾句玩笑話罷了，我親愛的朋友！真高興見到你！」")
                else
                    add_dialogue("「真希望能和他一起說一兩個笑話呢！」")
                end
                remove_answer("Shamino")
            elseif var_0006 == "Dupre" then
                var_000E = npc_id_in_party(4) --- Guess: Checks player status
                if var_000E then
                    add_dialogue("「啊，我的好朋友 Dupre！你身上有沒有帶什麼好麥酒啊？」")
                    switch_talk_to(4)
                    var_000F = check_inventory(3, 359, 616, 1, 4)
                    if var_000F then
                        add_dialogue("「你在開玩笑嗎？我『隨時』都有帶麥酒！」")
                        switch_talk_to(7)
                        add_dialogue("「那我們得趕緊趁別人喝光之前先喝個痛快！」")
                        second_speaker(4, 0, "「這本是美事一樁。然而，我必須保持謹慎，把麥酒留到真正需要時再喝。」")
                        add_dialogue("Sentri 伸手摸了摸 Dupre 的額頭。「你沒發燒吧，Dupre？還是騎士頭銜把你的腦子給搞壞了？」")
                    else
                        add_dialogue("「沒那回事，不過我很樂意去酒館坐坐，陪你喝上幾品脫！」")
                        add_dialogue("「唔！這主意真不錯！下次路過酒館時，我們一定要進去歇歇腳！」")
                    end
                else
                    add_dialogue("「我真想見見那個愛惹麻煩的傢伙！我聽說他現在受封為騎士了！還真成了 Dupre 爵士呢！」")
                end
                remove_answer("Dupre")
            elseif var_0006 == "不列顛王" then
                add_dialogue("「我很少見到他。他整天就窩在他那座城堡裡，足不出戶。難怪他對這個國家正在發生什麼事一無所知。」")
                remove_answer("不列顛王")
            elseif var_0006 == "告辭" then
                break
            end
        end
        add_dialogue("「回頭見。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(7) --- Guess: Triggers a game event
    end
end