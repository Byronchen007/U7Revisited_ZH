--- Best guess: Manages Mandy's dialogue in Buccaneer's Den, the innkeeper of the Fallen Virgin, offering food, drink, and rooms, with gossip about locals and suspicions about Hook.
function npc_mandy_0231(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_000A, var_000B, var_000C, var_000D, var_000E

    if eventid == 1 then
        switch_talk_to(231)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(231))
        var_0002 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if var_0001 == 23 then
            add_answer({"買賣", "房間", "飲料", "食物"})
        end
        if not get_flag(692) then
            add_dialogue("你看見一位五十多歲的婦人，年輕時或許曾是個海盜女郎。她雖然舉止粗獷，卻自有一股慈母般的氣質。")
            set_flag(692, true)
        else
            add_dialogue("「又見面了，」Mandy 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Mandy。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我經營這間『墮落處女旅店與酒館』。我們供應早餐、晚餐，也營業至深夜。」")
                if var_0001 == 23 then
                    add_dialogue("「你若想要吃點東西、喝點酒水，或是想住一晚，儘管開口便是。」")
                    var_0003 = npc_id_in_party(4)
                    if var_0003 then
                        add_dialogue("Mandy 打量著 Dupre 說道：「我是不是在哪見過你？」")
                        second_speaker(4, 0, "「是的，夫人。幾個月前我曾來過這裡。」")
                        add_dialogue("「我想起來了！你是替 Brommer 編撰《不列顛尼亞旅遊指南》的人！你是個酒館評論家！」")
                        second_speaker(4, 0, "「正是如此，夫人。」")
                        add_dialogue("「歡迎回來！菜單上的東西請隨意品嚐，味道依然好得很呢。」")
                        second_speaker(4, 0, "「多謝您了，夫人。」")
                        var_0004 = npc_id_in_party(1)
                        if var_0004 then
                            second_speaker(1, 0, "「你這頭豬玀，Dupre。」")
                        end
                        switch_talk_to(231)
                    end
                    add_answer({"買賣", "房間", "飲料", "食物"})
                else
                    add_dialogue("「那麼請到酒館來吧，我很樂意為你服務。」")
                end
                add_answer("墮落處女旅店")
            elseif answer == "食物" then
                add_dialogue("「不是我自誇，我們這裡的菜餚可是一等一的！那道銀葉更是絕品，你真該嚐嚐看。」")
                remove_answer("食物")
                add_answer("銀葉")
            elseif answer == "飲料" then
                add_dialogue("「我可以為你送上葡萄酒與麥酒。」")
                remove_answer("飲料")
            elseif answer == "房間" then
                add_dialogue("「我們的客房每人 10 枚金幣。現在只剩西南角的房間有空位，另外兩間已經有人住了。你要訂房嗎？」")
                if ask_yes_no() then
                    var_0005 = get_party_members()
                    var_0006 = 0
                    for _ = 1, var_0005 do
                        var_0006 = var_0006 + 1
                    end
                    var_000A = var_0006 * 10
                    var_000B = get_party_gold()
                    if var_000B >= var_000A then
                        var_000C = add_party_items(true, 359, 255, 641, 1)
                        if var_000C then
                            add_dialogue("「哎呀瞧瞧，你身上帶的東西太多了，拿不下房間鑰匙呢！」")
                        else
                            add_dialogue("「這是房間鑰匙。只要你一離開旅店，這把鑰匙就失效了。」")
                            var_000D = remove_party_items(true, 359, 359, 644, var_000A)
                        end
                    else
                        add_dialogue("「看來你手頭似乎有點緊啊， " .. var_0002 .. ".\"")
                    end
                else
                    add_dialogue("「好吧，那就改天再說。」")
                end
                remove_answer("房間")
            elseif answer == "買賣" then
                utility_shopinn_0953()
            elseif answer == "銀葉" then
                add_dialogue("「這可是全天下你能吃到的最棒的酒食了！」")
                remove_answer("銀葉")
            elseif answer == "墮落處女旅店" then
                add_dialogue("「沒錯，自從我不再混跡海盜船之後，就一直在經營這家酒館與旅店。」Mandy 大笑起來。「想當年我也是個大美人呢，雖然現在大概看不出來了。鎮上每個人我都認識，他們也全都認識我。你若想打聽誰的消息，儘管問我便是。」")
                remove_answer("墮落處女旅店")
                if get_flag(681) then
                    add_answer("Danag")
                end
                if get_flag(687) then
                    add_answer("Blacktooth")
                end
                if get_flag(688) then
                    add_answer("Mole")
                end
                if get_flag(690) then
                    add_answer("Budo")
                end
                if get_flag(683) then
                    add_answer("Glenno")
                end
                if get_flag(682) then
                    add_answer("Wench")
                end
                if get_flag(684) then
                    add_answer("Martine")
                end
                if get_flag(685) then
                    add_answer("Roberto")
                end
                if get_flag(689) then
                    add_answer("Lucky")
                end
                if get_flag(691) then
                    add_answer("Gordy")
                end
                if get_flag(686) then
                    add_answer("Sintag")
                end
                if get_flag(693) then
                    add_answer("Smithy")
                end
                if get_flag(309) or get_flag(260) then
                    add_answer("Hook")
                end
            elseif answer == "Danag" then
                add_dialogue("「他在友誼會那裡幫忙。不知怎地他總是擔任代理分會長，真正的會長是個叫 Abraham 的傢伙，但人從來不在這兒。Danag 這人倒還不錯，就是有點容易輕信別人。」")
                remove_answer("Danag")
            elseif answer == "Blacktooth" then
                add_dialogue("「他曾是個海盜兼惡棍，脾氣可以說相當惡劣。如果他一開始沒對你產生好感，那大概永遠都不會了。但只要他肯接納你，你就會發現他其實是個頗為細膩的人。」")
                remove_answer("Blacktooth")
            elseif answer == "Mole" then
                add_dialogue("「當年我還在 Mole 那夥海盜手下混的時候……唉，那感覺簡直像是上個世紀的事了。Mole 以前粗魯強橫，是個十足的麻煩製造者，直到他加入了友誼會。那徹底把他變成了……」Mandy 聳了聳肩。「我也不曉得該怎麼說，大概是個中年退役海盜之類的吧。」")
                remove_answer("Mole")
            elseif answer == "Budo" then
                add_dialogue("「他家族世世代代都住在 Buccaneer's Den。要我說的話，他招攬生意叫賣的勁頭實在有點過頭了。」")
                remove_answer("Budo")
            elseif answer == "Glenno" then
                add_dialogue("「他總能逗我開心，真是個討人喜歡的好人。在這座島上，你再也找不到比他更和氣、更懂得討好人的男子了。他出乎意料地是個大好人。」Mandy 頓了頓，接著補了一句：「以一個皮條客來說的話。」")
                remove_answer("Glenno")
            elseif answer == "Wench" then
                add_dialogue("「她這人很注重隱私，在浴場工作。聽說她贏了某場比賽，才有幸去那裡做事。據我所知，Glenno 在那兒給他們的待遇相當優渥。」")
                remove_answer("Wench")
            elseif answer == "Martine" then
                add_dialogue("「她這人很低調，在浴場工作。我這輩子跟她說過的話還不到三句呢。」")
                remove_answer("Martine")
            elseif answer == "Roberto" then
                add_dialogue("「他也是個很注重隱私的人，不過，哎呀，我得說他真是個迷人的男子！他在浴場工作。我承認我也是他的常客之一。他可真是把我服侍得服服貼貼，你懂我的意思吧。」")
                remove_answer("Roberto")
            elseif answer == "Lucky" then
                add_dialogue("「我敢跟你保證，他以前絕對是個不折不扣的惡棍！真想不到他現在居然靠教別人幹這行來謀生！」Mandy 聳聳肩。「人各有志嘛。」")
                remove_answer("Lucky")
            elseif answer == "Gordy" then
                add_dialogue("「我對他不算太熟，不過他看起來倒是個誠懇的人。他打理賭坊就像在指揮一艘船一樣井井有條。他以前也是個海盜，肯定當過船長。」")
                remove_answer("Gordy")
            elseif answer == "Smithy" then
                add_dialogue("「他以前也是個海盜。我知道他在賭坊工作，大概是實際負責主持賭局的人吧。我跟他不熟。」")
                remove_answer("Smithy")
            elseif answer == "Sintag" then
                add_dialogue("「嘶——！那可是個令人毛骨悚然的傢伙。一眼就能看出他手上沾過血。他是賭坊的護衛，你絕對不會想在出千時被他逮個正著的！」")
                remove_answer("Sintag")
            elseif answer == "Hook" then
                var_000E = utility_party_has_items_1073(1, 359, 981, 1, 357)
                if var_000E then
                    add_dialogue("你感覺手中的方塊微微震動，但不知為何，你心裡明白就算沒有它，Mandy 也會對你實話實說。")
                end
                add_dialogue("Mandy 湊近你低聲說道：「我知道你說的是誰。他住在島上某處，但我不確定確切位置。他很少來酒館，不過我偶爾還是見過他。」")
                add_dialogue("「他嚇得我半死。」")
                remove_answer("Hook")
                add_answer("嚇人")
            elseif answer == "嚇人" then
                add_dialogue("「嗯，他是個殺人犯。有人認為去年發生的那起謀殺案就是他幹的。」")
                remove_answer("嚇人")
                add_answer({"謀殺案", "殺人犯"})
            elseif answer == "殺人犯" then
                add_dialogue("「這個被稱作 Hook 的男人渾身上下都散發著殺手的氣息，從他眼神裡就能看出來。要是得罪了他，我肯定會萬分小心的。」")
                remove_answer("殺人犯")
            elseif answer == "謀殺案" then
                add_dialogue("「從前有個名叫 Duncan 的竊賊，偷了賭坊和浴場的錢財。我想他大概也潛入過友誼會大廳。總之，他後來被捕了。可是有天早上，當獄卒給他送早餐時，人卻不翼而飛！大夥兒都以為他越獄了，直到他的屍體在老 Blacktooth 現居的屋子裡被發現——那時 Blacktooth 還沒搬進去住。」")
                remove_answer("謀殺案")
                add_answer("屍體")
            elseif answer == "屍體" then
                add_dialogue("「屍體被殘忍肢解了——四肢全被砍斷，就連腦袋也真的不見了！直到今天，仍沒人知道是誰下的毒手。但只要 Hook 在附近，人們就會在背後竊竊私語。他絕對做得出這種事！」")
                remove_answer("屍體")
            elseif answer == "告辭" then
                add_dialogue("「跟你聊天真愉快。但願待會兒還能再見到你。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(231)
    end
    return
end