--- Best guess: Manages Kristy's dialogue, a toddler at an orphanage discussing her games and toys, with flag-based interactions involving another NPC.
function npc_kristy_0031(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            var_0001 = get_schedule_type(get_npc_name(31))
            if var_0001 == 25 then
                var_0002 = random2(4, 1)
                if var_0002 == 1 then
                    var_0003 = "「抓到囉！換你當鬼！」"
                elseif var_0002 == 2 then
                    var_0003 = "「抓不到我！」"
                elseif var_0003 == 3 then
                    var_0003 = "「略略略！換你當鬼！」"
                elseif var_0004 == 4 then
                    var_0003 = "「有本事就來抓我啊！」"
                end
                bark(-31, var_0003)
            end
        end
        add_dialogue("「掰掰！」")
        return
    end

    start_conversation()
    switch_talk_to(31)
    var_0000 = npc_id_in_party(34)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(160) then
        add_dialogue("這是一個抱著嬰兒玩偶的可愛幼兒。")
        set_flag(160, true)
    else
        add_dialogue("「嗨！」Kristy 大喊道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「Kwisty。」")
            if var_0000 then
                second_speaker(34, 0, "「Kristy 跟 Nicholas 一樣，是我們這裡的孤兒之一。她是被大議會的一名成員在 Paws 的一處廢棄屋舍中發現的。」")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            var_0001 = get_schedule_type(31)
            if var_0001 == 25 then
                add_dialogue("「鬼抓人！在玩鬼抓人！」")
                add_dialogue("這名幼兒跑開去尋找育兒室的玩伴了。")
                return
            else
                add_dialogue("Kristy 看起來一臉困惑。「唱歌。小馬。Rosa。贏家。」")
                add_answer({"贏家", "Rosa", "小馬", "唱歌"})
            end
        elseif answer == "唱歌" then
            add_dialogue("Kristy 非常樂意這麼做。「A-B-C-D-E-F-G！H-I-K-M-M-M-O-P！Q-T-W-Y-X-Z！」她對自己的歌感到很得意，儘管她並沒有完全唱對。")
            remove_answer("唱歌")
        elseif answer == "小馬" then
            add_dialogue("「我喜歡小馬！」她在搖搖馬上用力地搖晃著。")
            remove_answer("小馬")
        elseif answer == "Rosa" then
            add_dialogue("Kristy 緊緊抱住她的嬰兒玩偶。「Rosa！」")
            remove_answer("Rosa")
        elseif answer == "贏家" then
            add_dialogue("「我是贏家！」她大聲宣告。")
            if var_0000 then
                second_speaker(34, 0, "「她一直這麼說。我也不太清楚那是什麼意思。大概跟某種比賽有關吧。」")
            end
            remove_answer("贏家")
        elseif answer == "告辭" then
            break
        end
    end
    return
end