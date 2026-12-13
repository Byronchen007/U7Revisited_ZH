--- Best guess: Manages Quan's dialogue in Terfin, the Fellowship leader who is unaware of Runeb's plot and promotes the group's philosophy.
function npc_quan_0185(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(185)
        var_0000 = get_player_name()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = utility_party_has_items_1073(1, 359, 981, 1, 357)
        if var_0001 == 7 then
            add_dialogue("這名石像鬼似乎正忙著主持友誼會聚會，無暇與你交談。")
            utility_ship_0974()
            return
        end
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if get_flag(495) then
            add_answer("Elizabeth 與 Abraham")
        end
        if not get_flag(586) then
            add_dialogue("你看見一名長著翅膀的石像鬼。察覺到你的存在後，他轉過身說道：「歡迎蒞臨，人類。需要協助嗎？」")
            set_flag(586, true)
        else
            add_dialogue("「詢問有何能協助之處，人類。」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Quan。」")
                remove_answer("姓名")
                add_answer("Quan")
            elseif answer == "Quan" then
                add_dialogue("「在石像鬼語中並無含意。乃專屬自身之特別名諱，」他微笑道。")
                remove_answer("Quan")
            elseif answer == "職業" then
                add_dialogue("「執掌 Terfin 之友誼會。」")
                add_answer("Terfin")
                if get_flag(501) then
                    add_answer("聲音")
                end
            elseif answer == "聲音" then
                add_dialogue("「乃是棲息於萬物生靈體內的引導之聲。隨著與友誼會的羈絆愈深，此聲便會愈發清晰且頻繁。」")
                remove_answer("聲音")
            elseif answer == "Terfin" then
                add_dialogue("「乃不列顛尼亞境內唯一的石像鬼城市。此地如今的石像鬼數量，已較人類你上次造訪不列顛尼亞時更少。」他搖了搖頭。")
                add_answer({"石像鬼", "數量減少"})
                remove_answer("Terfin")
            elseif answer == "數量減少" then
                add_dialogue("「皆因近日肆虐不列顛尼亞的瘟疫與饑荒所致。告知於你，石像鬼繁衍本就較為稀少，吾族尚無足夠時間彌補人口的折損。」")
                add_dialogue("「然而如今有了新希望，」他咧嘴笑道：「仰賴友誼會。」")
                remove_answer("數量減少")
            elseif answer == "石像鬼" then
                add_dialogue("「建議與友誼會書記 Runeb 或 Quaeven 交談。此二位之職責皆須通曉 Terfin 眾人之事。」他帶著歉意咧嘴一笑。")
                add_dialogue("「事務繁忙，無暇盡知 Terfin 眾人。」")
                remove_answer("石像鬼")
            elseif answer == "友誼會" then
                var_0003 = is_player_wearing_fellowship_medallion()
                if var_0003 then
                    add_dialogue("「每晚九時舉行聚會，與其他分會同心齊聚，人類。歡迎前來參與聚會。」")
                else
                    add_dialogue("「對石像鬼與人類而言皆是一大福祉。此理念旨在幫助所有種族的一切生靈，發揮各自至高之潛能。」")
                    add_answer("理念")
                end
                if get_flag(572) and not get_flag(578) then
                    add_answer("祭壇衝突")
                end
                remove_answer("友誼會")
            elseif answer == "Elizabeth 與 Abraham" then
                if not get_flag(612) then
                    add_dialogue("「恰好錯過了前來此處募款的友誼會人類官員。已動身前往 Serpent's Hold 附近的冥想靜修院。深感遺憾。」")
                    set_flag(579, true)
                else
                    add_dialogue("「已有許多時日未曾見過友誼會的人類官員。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "理念" then
                add_dialogue("他臉上浮現出近乎欣喜的神情。")
                add_dialogue("「與合一祭壇極為相似。擁有三項準則，稱為『內在力量三原則』。若能齊一踐行此三原則，便能更具創造力且更為喜樂。」")
                add_dialogue("「看出相似之處了嗎？將控制、熱情與勤勉融為一體——即是『合一』。而『三原則』——力求團結、信任手足、盡責先於回報——亦須齊一踐行！」")
                remove_answer("理念")
            elseif answer == "祭壇衝突" then
                add_dialogue("「未能理解，」他困惑地說道。")
                if get_flag(595) then
                    add_answer("祭壇毀損")
                end
                remove_answer("祭壇衝突")
            elseif answer == "祭壇毀損" then
                add_dialogue("「對此事一無所知！難以置信！絕無可能。」")
                add_dialogue("「深知所有成員皆安於現狀，絕不可能做出此等行徑，縱使那些祭壇早已過時亦然。」")
                add_dialogue("「請你親自與成員們交談，便能眼見為憑。」")
                add_answer({"成員", "過時"})
                remove_answer("祭壇毀損")
                if get_flag(575) then
                    add_answer("Sarpling 的紙條")
                end
                if get_flag(576) then
                    add_answer("Runeb 暗殺")
                end
            elseif answer == "過時" then
                add_dialogue("「需要三原則，方能妥善施用於每名石像鬼個體——或是人類！」")
                remove_answer("過時")
            elseif answer == "成員" then
                add_dialogue("「去與 Runeb、Sarpling 及 Quaeven 交談吧。」")
                add_answer({"Quaeven", "Sarpling", "Runeb"})
                remove_answer("成員")
            elseif answer == "Runeb" then
                var_0004 = is_dead(get_npc_name(184))
                if var_0004 then
                    add_dialogue("「曾為此地友誼會之書記。」")
                else
                    add_dialogue("「乃此地友誼會之書記。」")
                end
                remove_answer("Runeb")
            elseif answer == "Sarpling" then
                add_dialogue("「於其店鋪販售魔法物品之類。」")
                remove_answer("Sarpling")
                set_flag(577, true)
            elseif answer == "Quaeven" then
                add_dialogue("「掌管學習中心。」")
                remove_answer("Quaeven")
            elseif answer == "Sarpling 的紙條" then
                add_dialogue("「絕無可能是 Runeb 所為。」他慈祥地微笑著。「定是一場惡作劇罷了。」")
                remove_answer("Sarpling 的紙條")
                set_flag(578, true)
            elseif answer == "Runeb 暗殺" then
                add_dialogue("「此計謀過於惡毒，絕非 Runeb 所能為。」他皺起眉頭。「定是某種惡劣的玩笑。」")
                remove_answer("Runeb 暗殺")
                set_flag(578, true)
            elseif answer == "告辭" then
                add_dialogue("「願你尋得合一。」")
                if var_0002 then
                    add_dialogue("與 Quan 交談期間，方塊一次也沒有震動。你意識到他對上層那些危險勢力的所作所為完全不知情，實乃無辜之人。")
                end
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(185)
    end
    return
end