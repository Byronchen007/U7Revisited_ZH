--- Best guess: Manages Kessler's dialogue in Britain, an apothecary studying silver snake venom, offering to buy vials and sell potions, with warnings about venom's dangers.
function npc_kessler_0237(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid == 1 then
        switch_talk_to(237)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(237))
        var_0002 = get_lord_or_lady()
        var_0003 = utility_party_has_items_1073(359, 359, 649, 1, 357)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if var_0003 then
            add_answer("毒液")
        end
        if not get_flag(177) then
            add_dialogue("你看見一位頗具威嚴的年長男子，正帶著思慮與關切的神情望著你。")
            set_flag(177, true)
        else
            add_dialogue("「很高興你又來看我了，」Kessler 說道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我的名字是 Kessler。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在 Britain 經營這家藥房。」")
                add_answer("藥房")
            elseif answer == "藥房" then
                add_dialogue("「藥房平常的職責雖是調配藥水與魔法藥材，但近來我幾乎專心替不列顛王效力，致力研究一個特定的問題。」")
                remove_answer("藥房")
                add_answer({"問題", "研究", "藥水"})
            elseif answer == "藥水" then
                add_dialogue("「藥水在不列顛尼亞絕非什麼新玩意！它是一種蘊含特定魔力的液體，用途十分廣泛，例如治療創傷與疾病。你若有興趣，我這兒還備有不少可供購買。」")
                remove_answer("藥水")
                add_answer({"購買藥水", "魔法特性"})
            elseif answer == "魔法特性" then
                add_dialogue("「自從法師們變得如此力不從心之後，我們便不得不尋求其他替代方法，來完成過去仰賴法師所辦的事。遺憾的是，這些新方法大多尚未經過驗證。」")
                remove_answer("魔法特性")
                add_answer("未經驗證")
            elseif answer == "未經驗證" then
                add_dialogue("「對於我們所使用的多數物質究竟有何效應，我們至今所知甚微。許多物質解決的問題還沒惹出的麻煩多，或者與其他成分一同服用時會產生異變。有些甚至會使人為了維持健康而對其產生依賴，更有甚者根本帶有劇毒。」")
                remove_answer("未經驗證")
            elseif answer == "研究" then
                add_dialogue("「我正在研究一種名為『銀蛇毒液』的特殊物質有何效應，但目前遇到了不少困難。」")
                remove_answer("研究")
                add_answer({"困難", "銀蛇"})
            elseif answer == "銀蛇" then
                add_dialogue("「顧名思義，這正是從危險的銀蛇體內所取出的毒液。許多人對這種生物著迷不已，也連帶對牠們的毒液產生了莫大的好奇。」")
                remove_answer("銀蛇")
                add_answer("好奇")
            elseif answer == "好奇" then
                add_dialogue("「有人聲稱石像鬼會服用這種毒液，好讓自己在戰鬥等方面變得更加強悍。這或許只是無稽之談，但人們對此的好奇心卻是實實在在的。」")
                remove_answer("好奇")
            elseif answer == "困難" then
                add_dialogue("「我面臨最大的困難，便是難以取得足夠份量的銀蛇毒液。但這絕非我唯一的難題。」")
                remove_answer("困難")
                add_answer({"其他困難", "尋獲毒液"})
            elseif answer == "尋獲毒液" then
                add_dialogue("「倘若你碰巧尋獲任何銀蛇毒液，請務必帶回來交給我。你每提供一小瓶，我便付給你五十枚金幣。」")
                var_0004 = true
                remove_answer("尋獲毒液")
            elseif answer == "其他困難" then
                add_dialogue("「必須警告世人銀蛇毒液究竟有多危險。為此，我希望能在不列顛王以及諸位領主與市長的會議上發表我的研究成果，但在那之前，我必須先完成這項研究。」")
                remove_answer("其他困難")
            elseif answer == "問題" then
                add_dialogue("「近來有一種極為古怪的物質使用量急劇攀升。人們竟開始刻意吞服銀蛇的毒液。」")
                remove_answer("問題")
                add_answer("吞服")
            elseif answer == "吞服" then
                add_dialogue("「銀蛇所產生的毒液劇毒無比，但若攝取低於致死劑量的份量，卻會引發各種奇異的反應。」")
                remove_answer("吞服")
                add_answer("反應")
            elseif answer == "反應" then
                add_dialogue("「這種毒液在短時間內能提升人的體能與心智表現，譬如讓人能更加賣力工作。然而一旦藥效退去，便會對服用者造成永久性的損害。」")
                remove_answer("反應")
                add_answer("損害")
            elseif answer == "損害" then
                add_dialogue("「它起初會使服用者感到極度疲倦，最終甚至導致皮膚潰爛脫落。這種毒液極其危險，無論如何你都絕不可沾染。」")
                remove_answer("損害")
            elseif answer == "毒液" then
                var_0005 = count_objects(359, 359, 649, 357)
                var_0006 = var_0005 * 50
                if var_0005 == 0 then
                    add_dialogue("「你身上根本沒有任何一瓶毒液！」")
                elseif var_0005 == 1 then
                    add_dialogue("Kessler 仔細檢視著那只小藥瓶。")
                else
                    add_dialogue("Kessler 仔細檢視著那些小藥瓶。")
                end
                add_dialogue("他抬起頭朝你點了點頭。「這確實是銀蛇毒液。每瓶我願付你 50 枚金幣，成交嗎？」")
                if ask_yes_no() then
                    var_0007 = remove_party_items(true, 359, 359, 649, var_0005)
                    if not var_0007 then
                        var_0008 = add_party_items(true, 359, 359, 644, var_0006)
                        if not var_0008 then
                            add_dialogue("Kessler 打開錢袋，付給你 " .. var_0006 .. " 枚金幣。")
                        else
                            add_dialogue("「你身上的負重太沉，再也拿不動更多錢幣了。」")
                        end
                    else
                        add_dialogue("「我看你手頭上似乎有些銀蛇毒液。或許我們該進一步談談。」")
                    end
                else
                    add_dialogue("「很好。」")
                end
                remove_answer("毒液")
            elseif answer == "購買藥水" then
                if var_0001 ~= 7 then
                    add_dialogue("「藥房已經打烊了。營業時間為正午至午夜，屆時歡迎再來。」")
                else
                    add_dialogue("「我向來備有新鮮的原料與配製好的藥水存貨，以備不時之需。你想買一瓶嗎？」")
                    var_0009 = ask_yes_no()
                    if var_0009 then
                        utility_shop_0936()
                    else
                        add_dialogue("「日後若需要任何藥水，請務必再來。」")
                    end
                end
                remove_answer("購買藥水")
            elseif answer == "告辭" then
                add_dialogue("「能與你交談真是愉快， " .. var_0002 .. ".\"")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(237)
    end
    return
end