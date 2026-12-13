--- Best guess: Handles dialogue with Diane, who manages the stables in Britain, selling horses and carriages, and discussing her friends (Greg, James, Brownie, Mack) and the Fellowship.
function npc_diane_0056(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(56)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0002 = get_schedule_time() -- part of the day (0-7)
        add_answer({"告辭", "職業", "姓名"})
        if var_0001 then
            add_answer("友誼會")
        end
        if not get_flag(185) then
            add_dialogue("你看到一位面容和善的年輕村姑。")
            set_flag(185, true)
        else
            add_dialogue("「向你問安， " .. var_0000 .. "，」Diane 說道。")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我叫 Diane。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我的工作是照料 Britain 這裡的馬廄，如果你想要的話，也可以賣給你一組馬匹和馬車。」")
                add_answer({"馬車", "Britain", "馬廄"})
            elseif var_0003 == "馬廄" then
                add_dialogue("「在這裡你可以找到不列顛王御用育馬師培育出的最精良駿馬。如果你想買一匹，我相信我們一定能談妥價錢。當然了，還附帶一輛馬車。」")
                remove_answer("馬廄")
            elseif var_0003 == "Britain" then
                add_dialogue("「Britain 是座如此宏偉的城市，不過要是誰都不認識的話，難免會覺得有些無所適從。幸好，我在這裡認識不少人。」")
                remove_answer("Britain")
                add_answer("熟人")
            elseif var_0003 == "馬車" then
                add_dialogue("「這套馬匹與馬車組合售價 120 枚金幣。馬車就停在馬廄正南方、馬路對面的一間小棚屋裡。你要買契據嗎？」")
                var_0003 = select_option()
                if var_0003 then
                    var_0004 = count_objects(359, 359, 644, 357) --- Guess: Checks player inventory or gold
                    if var_0004 >= 120 then
                        var_0005 = add_party_items(false, 359, 29, 797, 1) --- Guess: Checks inventory space
                        if var_0005 then
                            add_dialogue("「太好了。這是你的契據。」")
                            var_0006 = remove_party_items(true, 359, 359, 644, 120) --- Guess: Deducts gold and adds title
                        else
                            add_dialogue("「哎呀，你身上拿太多東西，騰不出手收下契據了！」")
                        end
                    else
                        add_dialogue("「喔，你身上的金幣不夠買這份契據。」")
                    end
                else
                    add_dialogue("「那就改天再說吧。」")
                end
                remove_answer("馬車")
            elseif var_0003 == "熟人" then
                add_dialogue("「我在不列顛尼亞有許多朋友，包括 Greg、James、Brownie 和 Mack。」")
                remove_answer("熟人")
                add_answer({"Mack", "Brownie", "James", "Greg"})
            elseif var_0003 == "Greg" then
                add_dialogue("「Greg 經營一間販賣補給品的店。如果你正打算出遠門探險，找他就對了。他似乎特別幸運，也許你也能沾沾他的好運。」")
                remove_answer("Greg")
            elseif var_0003 == "James" then
                add_dialogue("「在不遠處經營旅店的 James 一心嚮往冒險生活。他父親過世後，家裡要他接手旅店，從那時起他就一直鬱鬱寡歡。不過，我覺得他挺喜歡在造幣廠工作的 Cynthia。」")
                remove_answer("James")
            elseif var_0003 == "Brownie" then
                add_dialogue("「Brownie 是個正派又老實的人，要我說的話，他當市長絕對比 Patterson 稱職多了。他每年春天都會用我們的馬來耕田。」")
                remove_answer("Brownie")
            elseif var_0003 == "Mack" then
                add_dialogue("「關於 Mack，我得先提醒你一句：千萬別讓他聊起天空的話題。除此之外他整個人都很正常，這點我可以保證。」")
                remove_answer("Mack")
            elseif var_0003 == "友誼會" then
                add_dialogue("Diane 注意到了你的友誼會徽章。「真奇怪。若你不介意我這麼說的話，你看起來實在不像友誼會的成員。你身上有種說不上來的氣質。」")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(56) --- Guess: Triggers a game event
    end
end