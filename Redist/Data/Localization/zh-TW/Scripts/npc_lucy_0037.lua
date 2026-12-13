--- Best guess: Handles dialogue with Lucy, the Blue Boar tavern owner, offering food and drink, discussing the tavern's history, and engaging playfully with the Avatar and Dupre.
function npc_lucy_0037(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(37)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(37) --- Guess: Gets object state
        if not get_flag(166) then
            add_dialogue("你看到一位五十多歲、風韻猶存的婦人，臉上掛著親切的微笑。「歡迎光臨！請問你是哪位呀，外地來的客人？」")
            var_0006 = ask_answer({var_0000, var_0001})
            if var_0006 == var_0000 then
                add_dialogue("「哎呀，你好呀， " .. var_0000 .. ".\"")
                set_flag(131, true)
                var_0005 = var_0000
            elseif var_0006 == var_0001 then
                if var_0003 == 23 then
                    add_dialogue("「哇塞！各位快看！這位可是聖者啊！」")
                    add_dialogue("藍野豬酒館裡的每個人都大笑了起來。")
                    add_dialogue("「我敢打賭你現在正需要喝一杯，對吧？」")
                    set_flag(132, true)
                    var_0007 = npc_id_in_party(4) --- Guess: Checks player status
                    if var_0007 then
                        second_speaker(4, 0, "「見鬼了！她怎麼會知道？」")
                    end
                else
                    add_dialogue("「喔，真的嗎？」她故作驚訝地說。「天哪，我一直都很想親眼見見聖者呢！」")
                    set_flag(132, true)
                end
                var_0005 = var_0001
            end
            set_flag(166, true)
        else
            if var_0002 <= 1 or var_0002 >= 2 then
                add_dialogue("「想點些什麼， " .. var_0005 .. "？」Lucy 問道。")
            else
                add_dialogue("「有什麼能為你效勞的， " .. var_0005 .. "？」Lucy 問道。")
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if var_0003 == 23 then
            add_answer({"買賣", "食物", "飲料"})
        end
        while true do
            coroutine.yield()
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我就是 Lucy！」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「這間藍野豬酒館是我開的，可是全不列顛尼亞最老字號的酒館。」")
                if var_0003 == 23 then
                    add_dialogue("「要是想吃點或喝點什麼，儘管開口就是了！」")
                    add_answer("藍野豬酒館")
                    var_0007 = npc_id_in_party(4) --- Guess: Checks player status
                    if var_0007 then
                        add_dialogue("她對 Dupre 眨了眨眼，嬌聲問道：「那你呢，大帥哥？想吃點什麼嗎？」")
                        second_speaker(4, 0, "「親愛的，有妳在場，哪個男人不會胃口大開呢！」")
                        add_dialogue("「我喜歡你的朋友們， " .. var_0005 .. ".\"")
                    end
                else
                    add_dialogue("「只要你在酒館營業時間過來，我很樂意為你端上好菜好酒！」")
                end
            elseif var_0004 == "藍野豬酒館" then
                add_dialogue("「這裡可是狂歡作樂的絕佳去處！它已經在這裡矗立了好幾個世代了！這間店是我從祖父那兒繼承來的。我很享受在這裡的生活，因為我最愛做菜，還有大吃一頓。」她笑了起來。「還要大喝一場！」她又笑了。")
                add_dialogue("「不過我最喜歡這裡的原因，還是能遇見好多有趣的人。就像你一樣， " .. var_0005 .. "!\"")
                remove_answer("藍野豬酒館")
                add_answer({"客人", "狂歡作樂"})
            elseif var_0004 == "狂歡作樂" then
                add_dialogue("「你看起來就是那種懂得好好享樂一番的人！」")
                if var_0002 ~= 7 then
                    add_dialogue("「晚上再來酒館吧，可以聽聽我們的駐店樂團——『聖者樂團』的演出！」")
                    add_answer("聖者樂團")
                else
                    add_dialogue("「我們的駐店樂團『聖者樂團』正在隔壁房間演出呢！」")
                end
                remove_answer("狂歡作樂")
                add_answer("享樂")
            elseif var_0004 == "享樂" then
                add_dialogue("Lucy 笑了起來。「作樂！唱歌！跳舞！大吃！痛飲！在這樣一個時光與場所裡，人人都能停下腳步，好好享受不列顛尼亞的生活！我看得出你已經太久沒有品嚐不列顛尼亞生活中這些單純的樂趣了！」")
                remove_answer("享樂")
            elseif var_0004 == "聖者樂團" then
                add_dialogue("「他們是本地很受歡迎的歌唱團體。我敢保證你一定會喜歡他們的， " .. var_0005 .. "!\"")
                remove_answer("聖者樂團")
            elseif var_0004 == "客人" then
                add_dialogue("「喔，我最喜歡結識喜歡出門『大開殺戒』的男子漢了！」")
                remove_answer("客人")
            elseif var_0004 == "食物" then
                add_dialogue("「我端出來的每道菜都美味極了。我強烈推薦你一定要嚐嚐銀葉佳餚，保證每一枚金幣都花得物超所值！」")
                remove_answer("食物")
                add_answer("銀葉")
            elseif var_0004 == "飲料" then
                add_dialogue("「我這裡供應全 Britain 最上等的麥酒和葡萄酒。」")
                remove_answer("飲料")
            elseif var_0004 == "銀葉" then
                add_dialogue("「那是用一種極為罕見的樹木根部做成的。味道好得沒話說！」")
                remove_answer("銀葉")
            elseif var_0004 == "買賣" then
                utility_shopfood_0951() --- Guess: Processes food or drink purchase
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「待會兒再聊吧！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(37) --- Guess: Triggers a game event
    end
end