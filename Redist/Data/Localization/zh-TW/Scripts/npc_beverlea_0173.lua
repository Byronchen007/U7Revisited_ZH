--- Best guess: Manages Beverlea's dialogue in Paws, an elderly shopkeeper selling antiques at the House of Items, with items like a cradle, lute, and sextant.
function npc_beverlea_0173(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_BEVERLEA)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(NPC_BEVERLEA))
        var_0003 = find_nearest(-1, 839, 356)
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(FLAG_MET_BEVERLEA) then
            add_dialogue("你看見一位老婦人，朝你露出祖母般慈祥和藹的微笑。你一眼便能看出她的視力不太好。")
            set_flag(FLAG_MET_BEVERLEA, true)
        else
            add_dialogue("「哎呀，又見面了， " .. var_0000 .. "。能見到你真是太好了！」Beverlea 說道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我的名字是 Beverlea。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「哎呀，我在 Paws 這裡經營這間『舊物之家』呢。」")
                add_answer({"Paws", "舊物之家"})
            elseif answer == "舊物之家" then
                add_dialogue("「這是一間專賣古董與二手物件的商店。經營這間店能讓我保持年輕與活力。能把鎮上窮苦人家原本買不起的東西賣給他們，著實令人感到欣慰。」")
                remove_answer("舊物之家")
                add_answer("買賣")
            elseif answer == "Paws" then
                add_dialogue("「在 Paws 這兒，大夥兒手頭都不寬裕，但這無妨，因為人們彼此關懷照應。」")
                remove_answer("Paws")
            elseif answer == "買賣" then
                if var_0002 == 7 then
                    add_dialogue("「我這間店裡有許多稀有又精美的東西可買，在整個不列顛尼亞別無分號的便宜好貨呢。」")
                    add_answer("精美好貨")
                else
                    add_dialogue("「我的店現在打烊了。我通常在下午營業。」")
                end
                remove_answer("買賣")
            elseif answer == "精美好貨" then
                add_dialogue("「讓我想想……店裡有搖籃要賣。還有一匹木馬、一只銅鈴、一個沙漏、一個痰盂、一把魯特琴、還有一具六分儀……這陣子我行動遲緩了些，所以我都讓客人自己動手拿買下的東西。當然，前提是得先付錢給我。我很信任大家會付足正確的金額，唉，我這眼睛幾乎快看不見了。」")
                remove_answer("精美好貨")
                add_answer({"六分儀", "魯特琴", "痰盂", "沙漏", "銅鈴", "木馬", "搖籃"})
            elseif answer == "搖籃" then
                add_dialogue("「那只舊搖籃啊，當年野蠻人 Gorn 還是個小嬰兒時，晚上就是睡在裡面搖晃入夢的。你可以看到側邊有道裂縫，這證明了 Gorn 從小就是個力大無窮的小傢伙。十枚金幣我就讓給你了。你想買這只搖籃嗎？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    var_0005 = remove_party_items(true, 359, 644, 359, 10)
                    if var_0005 then
                        add_dialogue("「那你拿去吧，希望你會喜歡。」")
                    else
                        add_dialogue("「你的金幣不夠呢！」")
                    end
                else
                    add_dialogue("Beverlea 臉上閃過一絲慍色。「好吧，或許店裡還有別的東西能合你心意。」")
                end
                remove_answer("搖籃")
            elseif answer == "木馬" then
                add_dialogue("「這匹木馬曾屬於一位來自 Britain、名叫 Diane 的小女孩。她長大後成了世上最出色的女騎手之一。這件罕見又特別的物件我算你十二枚金幣就好。你想買嗎？」")
                var_0006 = ask_yes_no()
                if var_0006 then
                    var_0007 = remove_party_items(true, 359, 644, 359, 12)
                    if var_0007 then
                        add_dialogue("「那你可以隨意把這匹木馬帶走了，它是你的了！」")
                    else
                        add_dialogue("「你的錢不夠付帳呢！」")
                    end
                else
                    add_dialogue("Beverlea 翻了個白眼。「只是想隨便逛逛是嗎？那你慢慢看吧。」")
                end
                remove_answer("木馬")
            elseif answer == "銅鈴" then
                add_dialogue("「那只銅鈴來自 Yew 的最高法院，以前開庭時就是敲響它來宣告的。這件頗具話題性的擺設我算你六枚金幣。你想買嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    var_0009 = remove_party_items(true, 359, 644, 359, 6)
                    if var_0009 then
                        add_dialogue("「你可以拿走你的銅鈴了，祝你身體健康、用得順心！」")
                    else
                        add_dialogue("「你的錢不夠買下它呢！」")
                    end
                else
                    add_dialogue("「今天沒興致買銅鈴嗎？」她勉強抿起嘴唇擠出一個微笑。「或許別的東西能引起你的興趣。」")
                end
                remove_answer("銅鈴")
            elseif answer == "沙漏" then
                if var_0003 then
                    add_dialogue("「我這裡還有一個古董沙漏。是一個糊塗透頂的老頭賣給我的，他老糊塗到連怎麼用都記不得了！我只賣你五枚金幣。你想買嗎？」")
                    var_000A = ask_yes_no()
                    if var_000A then
                        var_000B = remove_party_items(true, 359, 644, 359, 5)
                        if var_000B then
                            add_dialogue("「多謝你。你可以拿走你的沙漏了。」")
                            set_flag(FLAG_GOT_HOURGLASS, true)
                        else
                            add_dialogue("「你的錢不夠。」")
                        end
                    else
                        add_dialogue("「你對這個沙漏不感興趣嗎？」她嘆了口氣，「好吧，隨便看看吧。反正我有的是時間。」你從她的語氣中聽出了一絲諷刺。")
                    end
                else
                    add_dialogue("「該死的老糊塗和破記性！難道那沙漏已經賣掉了嗎？！不對！一定是被人偷走了！準是鎮上那少數幾個不老實的傢伙順手牽羊去了！」")
                end
                remove_answer("沙漏")
            elseif answer == "痰盂" then
                add_dialogue("「我還有一個舊痰盂。它曾經被……嗯，被許多人用過。只要一枚金幣就賣給你，帶走它吧！拜託了！」")
                var_000C = ask_yes_no()
                if var_000C then
                    var_000D = remove_party_items(true, 359, 644, 359, 1)
                    if var_000D then
                        add_dialogue("「太感謝你了！現在你可以走了，離開時可千萬別忘了把它一起帶走啊！」")
                    else
                        add_dialogue("「你居然連一枚金幣都沒有！連告訴我別白費口舌跟你在這兒耗時間的基本禮貌也沒有。」")
                        clear_answers()
                        return
                    end
                else
                    add_dialogue("「我店裡還有許多別的東西，其中不乏品質上乘、價值連城的寶貝呢。請繼續看看吧。」")
                end
                remove_answer("痰盂")
            elseif answer == "魯特琴" then
                add_dialogue("「我這兒有把魯特琴要賣，原主是個四處流浪的吟遊詩人，他在擲骰子賭輸後把琴輸掉了。我只開價二十枚金幣，簡直跟白送一樣！你想買下它嗎？」")
                var_000E = ask_yes_no()
                if var_000E then
                    var_000F = remove_party_items(true, 359, 644, 359, 20)
                    if var_000F then
                        add_dialogue("「多謝你，仁慈的客人。你可以把魯特琴拿走了。我看得出你是一位真正懂得鑑賞品質的行家。」")
                    else
                        add_dialogue("「你買不起這把魯特琴！」")
                    end
                else
                    add_dialogue("「那好吧，請繼續逛逛。畢竟我開這家店就是為了讓人看貨嘛。」她說完後，你彷彿聽見 Beverlea 自言自語嘀咕了幾句，但不太確定。")
                end
                remove_answer("魯特琴")
            elseif answer == "六分儀" then
                add_dialogue("「我這裡還有一具六分儀，出自聞名天下的 Minoc 造船大師 Owen 之手。聽說大家正準備為他立一座紀念碑呢。總之，把它賣給我的那名水手當時剛在海上經歷了一場駭人的劫難，他賣掉六分儀時說自己打算金盆洗手退休了，顯然完全沒意識到這件物品的價值。不過我只算你二十枚金幣就好。你想買嗎？」")
                var_0010 = ask_yes_no()
                if var_0010 then
                    var_0011 = remove_party_items(true, 359, 644, 359, 20)
                    if var_0011 then
                        add_dialogue("「你可以拿走你的六分儀了！願你今後永遠一帆風順！」")
                    else
                        add_dialogue("「你的錢不夠！」")
                    end
                else
                    add_dialogue("「我敢肯定店裡總有能吸引你的物件，盡情挑選吧。」")
                end
                remove_answer("六分儀")
            elseif answer == "告辭" then
                add_dialogue("「祝你有個美好的一天， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        var_0002 = get_schedule_type(get_npc_name(NPC_BEVERLEA))
        var_0012 = random2(4, 1)
        if var_0002 == 7 then
            if var_0012 == 1 then
                var_0013 = "「要看看古董嗎？」"
            elseif var_0012 == 2 then
                var_0013 = "「珍奇玩意？還是小飾品？」"
            elseif var_0012 == 3 then
                var_0013 = "「小擺設？還是古董？」"
            elseif var_0012 == 4 then
                var_0013 = "「收藏品？還是古董？」"
            end
            bark(NPC_BEVERLEA, var_0013)
        else
            utility_npc_random_bark_1070(NPC_BEVERLEA)
        end
    end
end
