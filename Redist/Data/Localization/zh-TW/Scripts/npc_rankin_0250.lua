--- Best guess: Manages Rankin's dialogue in Moonglow, the Fellowship branch leader, addressing Balayna's accusations, her death, and a suspicious liqueur vial.
function npc_rankin_0250(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    if eventid == 1 then
        switch_talk_to(250)
        var_0000 = get_player_name()
        var_0001 = false
        var_0002 = npc_id_in_party(156)
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = utility_party_has_items_1073(1, 359, 981, 1, 357)
        if var_0003 == 7 then
            if get_flag(508) then
                add_dialogue("Rankin 此刻無法與你交談，因為他正在主持友誼會的集會。")
                utility_ship_0975()
                return
            else
                add_dialogue("這名男子此刻正忙得無暇與你交談，因為他正在主持友誼會的集會。")
                utility_ship_0975()
                return
            end
        end
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if get_flag(644) then
            add_answer("Elizabeth 與 Abraham")
        end
        if not get_flag(508) then
            add_dialogue("這名男子帶著和藹的微笑向你致意。")
            set_flag(508, true)
        else
            add_dialogue("Rankin 微笑著。「請告訴我能為你效什麼勞， " .. var_0000 .. ".\"")
            if get_flag(472) and not get_flag(522) and get_flag(523) then
                add_answer("Balayna 的指控")
            end
            if get_flag(527) then
                add_answer("商人")
            end
            if get_flag(522) and not get_flag(528) then
                add_answer("Balayna")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「你可以稱呼我為 Rankin， " .. var_0000 .. ".\"")
                set_flag(523, true)
                remove_answer("姓名")
                if not get_flag(472) and not get_flag(522) and not var_0001 then
                    add_answer("Balayna 的指控")
                end
            elseif answer == "職業" then
                add_dialogue("「我是友誼會駐 Moonglow 的新任分部長。」")
                if get_flag(501) then
                    add_answer("心聲")
                end
                if not get_flag(472) and not get_flag(522) and not var_0001 then
                    add_answer("Balayna 的指控")
                end
                add_answer({"Moonglow", "新任"})
            elseif answer == "Balayna" then
                utility_set_party_quest_prop8_1041(50)
                if get_flag(525) then
                    add_dialogue("「你想知道關於她的什麼事， " .. var_0000 .. "?\"")
                    add_answer("利口酒")
                elseif not get_flag(524) then
                    if get_timer(8) >= 6 then
                        add_dialogue("「她有要事前往 Britain 了，」他微笑著說。「我想她短期內應該不會回來。」")
                    else
                        add_dialogue("「喔？你最近也沒見到她嗎？真好奇她究竟在做些什麼。」他嘴角泛起一抹淺笑。")
                        if var_0004 then
                            add_dialogue("魔方震動了起來。「事實上，我非常清楚她人在哪裡。」")
                            add_answer("下落")
                        end
                    end
                elseif var_0002 then
                    add_dialogue("「她就在那裡啊，」他指著 Balayna 說道。")
                else
                    add_dialogue("「我有一段時間沒見到她了， " .. var_0000 .. "。也許你可以在她家裡找到她。」")
                    remove_npc(156)
                    set_flag(524, true)
                    set_timer(8)
                end
                remove_answer("Balayna")
            elseif answer == "下落" then
                add_dialogue("「她非常湊巧地斷氣了！」Rankin 大笑起來。")
                remove_answer("下落")
            elseif answer == "利口酒" then
                add_dialogue("「是的，我告訴過你那是商人從 Britain 帶來的。你已經交給她了嗎？」")
                var_0006 = ask_yes_no()
                if var_0006 then
                    add_dialogue("「那麼，」他問道，「問題出在哪裡？」")
                    save_answers()
                    add_answer({"沒什麼問題", "她死了"})
                else
                    add_dialogue("「啊，這樣啊。那我希望你待會兒有機會交給她。」他古怪地盯著你看了片刻，隨後又露出微笑。")
                end
            elseif answer == "沒什麼問題" then
                add_dialogue("「那就太好了。」")
                remove_answer("沒什麼問題")
                restore_answers()
            elseif answer == "她死了" then
                set_flag(528, true)
                remove_answer({"她死了", "沒什麼問題"})
                add_dialogue("「什麼！」他顯得大為震驚。「死了？這怎麼可能？」")
                add_answer({"利口酒", "不知道"})
            elseif answer == "不知道" then
                add_dialogue("「這真是太令人痛心的悲劇了！拜託， " .. var_0000 .. "，我現在想獨處一會兒。還請你行個方便……」")
                return
            elseif answer == "利口酒" then
                remove_answer({"不知道", "利口酒"})
                restore_answers()
                add_dialogue("「那瓶利口酒？怎麼，你難道是在暗示那名商人有動機殺害她嗎？簡直荒謬！」他露出若有所思的神情。")
                add_dialogue("「或者倒也未必。或許我們該好好調查一下這件事，你覺得如何？」")
                var_0007 = ask_yes_no()
                if var_0007 then
                    add_dialogue("「太好了。你若查到任何線索，務必告訴我。與此同時，我會著手安排她的葬禮。」他悲傷地搖了搖頭。")
                    set_flag(527, true)
                else
                    add_dialogue("「好吧，那我就只能自己去追查了——等我料理完葬禮之後。」")
                    return
                end
            elseif answer == "商人" then
                add_dialogue("「關於殺害 Balayna 的那個行商，你打聽到什麼消息了嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    add_dialogue("「很好， " .. var_0000 .. "。你帶了什麼消息來？」")
                    save_answers()
                    add_answer({"他死了", "還沒準備好"})
                else
                    add_dialogue("「啊，好吧。請繼續追查下去。我確信你很快就會發現線索的！」")
                end
                remove_answer("商人")
            elseif answer == "還沒準備好" then
                add_dialogue("「好吧， " .. var_0000 .. "，我可以等你打聽到更多消息再說。」")
                remove_answer("還沒準備好")
                restore_answers()
            elseif answer == "他死了" then
                add_dialogue("「真的嗎！」他看起來真心感到驚訝。「真是……啊，太好了。」「那麼我想這起謀殺案已經算雪恨了。」")
                set_flag(527, false)
                remove_answer("他死了")
                restore_answers()
            elseif answer == "新任" then
                add_dialogue("他咧嘴一笑，顯然有些尷尬。「抱歉。雖然這個分部幾年前就在這裡成立了，但它仍是不列顛尼亞最新的一座分部。我還是把自己當成剛上任的分部長。」")
                remove_answer("新任")
            elseif answer == "Moonglow" then
                add_dialogue("「啊，是的，Moonglow。這是座宜人的城鎮。在這裡可以遇見各式各樣的人。」")
                add_answer("居民")
                remove_answer("Moonglow")
            elseif answer == "居民" then
                add_dialogue("「抱歉，我向來不喜歡說人閒話。」")
                remove_answer("居民")
            elseif answer == "友誼會" then
                var_0009 = is_player_wearing_fellowship_medallion()
                if var_0009 then
                    if get_flag(6) then
                        add_dialogue("「依照慣例，我們的集會在晚上九點舉行。歡迎你隨時前來參加。」")
                    else
                        add_dialogue("「你應該把那枚徽章歸還給原本的主人。只有友誼會的成員才獲准佩戴這種徽章。」")
                    end
                else
                    utility_ship_1049()
                    add_dialogue("「你若有空閒時間，我會非常樂意與你探討我們的理念。」")
                    add_answer("理念")
                end
                remove_answer("友誼會")
            elseif answer == "理念" then
                utility_ship_1050()
                remove_answer("理念")
            elseif answer == "心聲" then
                if get_flag(6) then
                    add_dialogue("「放輕鬆，朋友，時機成熟時你自然會聽見的。」")
                else
                    add_dialogue("「在我們每個人的內心深處，都存在著一個內在之聲。這個聲音正是我們的良伴與指引。」")
                    add_dialogue("「一個人涉入友誼會越深，就越能頻繁地聽見自己內心的聲音。」")
                end
                remove_answer("心聲")
            elseif answer == "Elizabeth 與 Abraham" then
                if not get_flag(579) then
                    add_dialogue("「多麼親切的人啊！他們剛才還在這裡為我進行培訓呢。我才剛被任命為分部長。你也知道，這是個新分部。總之，Elizabeth 與 Abraham 已經動身，遠赴石像鬼島嶼 Terfin 去了。」")
                    set_flag(495, true)
                else
                    add_dialogue("「自從很多天前他們替我培訓完之後，我就沒再見過他們了。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "Balayna 的指控" then
                if var_0002 then
                    add_dialogue("「噓！這件事待會兒再跟我說，」他一邊低聲說著，一邊隱晦地朝 Balayna 示意，「等她不在場的時候再談。」")
                else
                    add_dialogue("他開始露出一副覺得好笑的神情。")
                    add_dialogue("「我勸你不必太為這件事掛心， " .. var_0000 .. "。恐怕 Balayna 的野心太大了些。我猜她大概無意間聽見了我的一場傳道演說，卻曲解了我的話意。等我比較有空時，我得找她好好談談，好打消她的疑慮。」他睜大雙眼，彷彿忽然想起了什麼。")
                    add_dialogue("「我差點忘了，她曾託一位途經 Britain 的行商替她帶一小瓶利口酒。他幾天前把酒送到了這裡，我一直沒抽空拿給她。你願意替我把這瓶酒轉交給她嗎， " .. var_0000 .. "?\"")
                    var_000A = ask_yes_no()
                    if var_000A then
                        add_dialogue("「太好了，我的朋友。」")
                        var_000B = add_party_items(false, 30, 359, 749, 1)
                        if var_000B then
                            add_dialogue("「多謝你。」他將那小瓶酒交給你。")
                            set_flag(526, true)
                        else
                            add_dialogue("「啊，好吧，你身上帶的東西太多了。我只好先留著，等我有時間找她談話時再給她了。總之還是謝謝你。」")
                            set_timer(8)
                            remove_npc(156)
                            set_flag(524, true)
                        end
                    else
                        add_dialogue("「好吧。我只好先留著，等我有時間找她談話時再給她了。總之還是謝謝你。」")
                        set_timer(8)
                        remove_npc(156)
                        set_flag(524, true)
                    end
                    set_flag(522, true)
                end
                remove_answer("Balayna 的指控")
                var_0001 = true
            elseif answer == "告辭" then
                if get_flag(6) then
                    add_dialogue("「願三原則指引你的人生。」")
                else
                    add_dialogue("「你若對友誼會產生了興趣， " .. var_0000 .. "，就去 Britain 找 Batlin 吧。後會有期， " .. var_0000 .. ".\"")
                end
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(250)
    end
    return
end