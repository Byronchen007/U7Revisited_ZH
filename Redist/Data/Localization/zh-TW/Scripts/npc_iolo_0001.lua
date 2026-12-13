--- 處理在 Trinsic 與 Iolo 的完整對話，涵蓋謀殺案、夥伴與入隊/離隊選項
function npc_iolo_0001(eventid, objectref)
    local player_name, player_member_names, party_member_1_name, lord_or_lady, player_female, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    set_flag(20, true)
    player_name = get_player_name()
    player_member_names = get_party_members()
    party_member_1_name = get_npc_name(1)
    lord_or_lady = get_lord_or_lady()
    player_female = is_player_female()
    if eventid == 1 then
        start_conversation()
        debug_print("func_0401: eventid == 1")
        player_name = get_player_name()
        player_member_names = get_party_members()
        party_member_1_name = get_npc_name(1)
        lord_or_lady = get_lord_or_lady()
        var_000A = false
        var_000B = false
        add_answer({"告辭", "職業", "姓名"})
            if not get_flag(87) then
                add_answer("Trinsic")
            end
            if npc_id_in_party(1) then
                add_answer("離隊")
            end
            if not npc_id_in_party(1) then
                add_answer("入隊")
            end
            if get_flag(63) then
                add_answer("友誼會")
            end
            if var_0008 then
                add_answer("Petre")
            end
            if get_flag(60) and not get_flag(87) then
                add_answer("謀殺案")
            else
                add_answer("馬廄")
            end
            if get_flag(60) then
                remove_answer("馬廄")
            end
            add_dialogue("「有什麼事嗎，我的朋友？」 Iolo 問道。")

            while true do
                coroutine.yield()
                var_000C = get_answer()
                if var_000C == "姓名" then
                    add_dialogue("你的老友哼了一聲。「什麼，你在開玩笑嗎，" .. lord_or_lady .. "？你連老朋友 Iolo 都不認得了？而且我們都說中文了」")
                    remove_answer("姓名")
                elseif var_000C == "馬廄" then
                    add_dialogue("「你一定要親眼去看看， " .. player_name .. " 。做好心理準備，我的朋友，那景象真是慘不忍睹。」")
                    clear_answers()
                    return
                elseif var_000C == "職業" then
                    add_dialogue("「哎呀，現在的我正與傳說中最英勇無畏的傳奇英雄——聖者——一同冒險呢！」")
                    add_answer("聖者")
                    remove_answer("職業")
                elseif var_000C == "聖者" then
                    add_dialogue("「毫無疑問，『你』就是聖者， " .. player_name .. " ！不過，要在那些不認得你長相的人面前證明身分，恐怕會有點麻煩。」")
                    add_dialogue("「當然，在你的夥伴身邊絕對是安全無虞的！」")
                    remove_answer("聖者")
                    add_answer({"夥伴", "麻煩"})
                elseif var_000C == "麻煩" then
                    add_dialogue("「畢竟你已經離開兩百年了啊！當年認得你的人大多早已不在人世了！抱歉話說得太直，我的朋友，但事實就是如此。」")
                    remove_answer("麻煩")
                elseif var_000C == "謀殺案" then
                    if not get_flag(61) then
                        add_dialogue("「真是殘忍，不是嗎？據我所知， Christopher 和 Inamo 都不該落得如此淒慘的下場。你務必向鎮上的每個人打聽一下。」")
                        add_answer({"Inamo", "Christopher"})
                    else
                        add_dialogue("「祝你順利查出這背後究竟發生了什麼事。我是一點頭緒也沒有！」 Iolo 露齒一笑，拍了拍你的背。")
                    end
                    remove_answer("謀殺案")
                elseif var_000C == "不列顛王" then
                    var_000A = true
                    if get_flag(101) then
                        add_dialogue("「老實說，私底下講，我覺得他比我老得多啦！」")
                        add_dialogue("「那位老兄掌握了滿滿的情報，不過他現在好像再也不離開 Britain 了。」")
                    else
                        add_dialogue("「陛下見到你一定會欣喜若狂。我們應該盡快趕往 Britain 。我相信他能提供許多寶貴的情報，並告訴你這兩百年來你錯過的種種大事。」")
                    end
                    if not var_000B then
                        add_answer("Britain")
                    end
                    add_answer("情報")
                    remove_answer("不列顛王")
                elseif var_000C == "情報" then
                    add_dialogue("「當然。不列顛王向來是個驚人知識的寶庫，對吧？大概是因為他懂得傾聽而不只是空談吧。」")
                    if var_0009 then
                        add_dialogue("「沒錯吧， Shamino ？」~~ Shamino 嘟囔一聲並轉過頭去， Iolo 則露出頑皮的笑容。")
                    end
                    add_dialogue("「說到情報，讓我想起一件事！我手邊有個小東西或許能派上用場——這是一把算盤，可以用來清點我們所有的金幣。」")
                    remove_answer("情報")
                elseif var_000C == "夥伴" then
                    add_dialogue("「你一定是指 Shamino 和 Dupre 吧。」")
                    remove_answer("夥伴")
                    add_answer({"Dupre", "Shamino"})
                elseif var_000C == "Dupre" then
                    var_000C = npc_id_in_party(4)
                    if var_000C then
                        add_dialogue("「他不就在那裡嗎，" .. lord_or_lady .. "。」")
                        second_speaker(4, 0, "「我就在這裡呢，" .. lord_or_lady .. "。」")
                        add_dialogue("「瞧，我沒說錯吧！」")
                    else
                        if ask_yes_no("「我敢說我們一定會在某處找到他的。我最後一次聽說他的消息是在 Jhelom 。你聽說他被封為騎士了嗎？」") then
                            add_dialogue("「很難相信吧，對不對？」")
                        else
                            add_dialogue("「這是真的！不列顛王最近親自冊封了他。至於陛下為什麼要這麼做，我實在想不透！」")
                        end
                        if not var_000A then
                            add_answer("不列顛王")
                        end
                    end
                    remove_answer("Dupre")
                elseif var_000C == "Shamino" then
                    if var_0009 then
                        add_dialogue("「他不就在那裡嗎，" .. lord_or_lady .. "。」")
                        second_speaker(3, 0, "「我就在這裡呢，" .. lord_or_lady .. "。」")
                        add_dialogue("「瞧，我沒說錯吧！」")
                    else
                        add_dialogue("「要找那個傢伙，最好的辦法就是去 Britain 看看。他在皇家劇院有個當女演員的女朋友。」")
                        if not var_000B then
                            add_answer("Britain")
                        end
                    end
                    remove_answer("Shamino")
                elseif var_000C == "Trinsic" then
                    add_dialogue("「這座城鎮幾乎沒什麼變，是吧？不過大家看起來似乎都有點戒備。我們重逢的時候，我只是路過這裡，順道拜訪我的朋友 Finnigan 。」")
                    remove_answer("Trinsic")
                    add_answer({"Finnigan", "戒備"})
                elseif var_000C == "戒備" then
                    add_dialogue("「我想你最好親自和他們聊聊。自從你上次造訪以來，這裡改變了許多，聖者。我想你時不時會覺得自己……嗯，有點過時了。」")
                    remove_answer("戒備")
                elseif var_000C == "Britain" then
                    var_000B = true
                    add_dialogue("「它比你上次見到時擴張了許多。 Paws 現在幾乎成了 Britain 的一部分！它主宰了 Britannia 的東岸。~~「不列顛王的城堡依然是最氣派的地標。」")
                    remove_answer("Britain")
                    if not var_000A then
                        add_answer("不列顛王")
                    end
                    add_answer("Paws")
                elseif var_000C == "Paws" then
                    add_dialogue("「它依然位於 Britain 與 Trinsic 之間，不過現在已經進一步併入 Britain 腹地了。」")
                    remove_answer("Paws")
                elseif var_000C == "Finnigan" then
                    add_dialogue("「他是個好人，現任 Trinsic 的市長。我和他認識好多年了。」")
                    remove_answer("Finnigan")
                elseif var_000C == "Christopher" then
                    add_dialogue("「我不認識他，" .. lord_or_lady .. "。」")
                    remove_answer("Christopher")
                elseif var_000C == "Inamo" then
                    add_dialogue("「我沒和他說過話。這真是太遺憾了。本來就沒有多少石像鬼在人類之間生活，這件事只會讓大家更卻步。」")
                    remove_answer("Inamo")
                    add_answer("石像鬼")
                elseif var_000C == "離隊" then
                    add_dialogue("Iolo 看起來有些受傷。「你真的希望我離開嗎？」")
                    var_000D = select_option()
                    if var_000D then
                        add_dialogue("「你要我在這裡等，還是要我回 Yew 的家呢？」")
                        save_answers()
                        var_000E = ask_answer({"回家去", "在此等候"})
                        if var_000E == "在此等候" then
                            add_dialogue("「好吧，我就留在這裡等你回來再次召喚我。」")
                            remove_from_party(1)
                            set_schedule_type(1, 15)
                            abort()
                        else
                            add_dialogue("「那麼後會有期了。只要你需要我，我隨時都會重新加入。」 Iolo 轉身離去。")
                            remove_from_party(1)
                            set_schedule_type(1, 11)
                            abort()
                        end
                    else
                        add_dialogue("「呼，你真是嚇壞我了！」")
                    end
                elseif var_000C == "入隊" then
                    add_dialogue("「我早就等著你開口了！」")
                    local party = get_party_members()
                    local party_size = (type(party) == "table") and #party or 0
                    if party_size < 8 then
                        add_to_party(1)
                        remove_answer("入隊")
                        add_answer("離隊")
                    else
                        add_dialogue("「看來你身邊的夥伴已經滿員了！我會等到有人離開隊伍再說。」")
                    end
                elseif var_000C == "石像鬼" then
                    add_dialogue("「自從你上次離開 Britannia 以來，石像鬼已經開始融入人類社會。他們大多住在 Sutek 從前的島嶼上，那裡現在改名為『Terfin』。不過你在各地偶爾也能見到他們的身影。」")
                    remove_answer("石像鬼")
                elseif var_000C == "友誼會" then
                    add_dialogue("「我對他們了解不多，只知道這個組織大約在二十個 Britannia 年前成立。他們似乎常行善舉，幾乎受到眾人好評。他們在 Britannia 各地都設有分會，但我個人尚未與他們有過往來。」")
                    remove_answer("友誼會")
                elseif var_000C == "Petre" then
                    add_dialogue("「他只是個認識的人罷了。」")
                    remove_answer("Petre")
                elseif var_000C == "告辭" then
                    add_dialogue("「能與你交談總是令人愉快，我的朋友。」")
                    clear_answers()
                end
            end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(1)
    end
end
