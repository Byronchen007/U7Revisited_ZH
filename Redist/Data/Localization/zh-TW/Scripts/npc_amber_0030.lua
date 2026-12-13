--- Best guess: Manages Amber's dialogue, discussing her role as Sherry the Mouse, her relationship with Shamino, and her acting debut, with flag-based romantic interactions.
function npc_amber_0030(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid ~= 1 then
        if eventid == 0 then
            var_0002 = get_schedule_type(get_npc_name(30))
            var_0003 = random2(4, 1)
            if var_0002 == 29 then
                if var_0003 == 1 then
                    var_0004 = "「獅子 Hubert 曾經⋯⋯」"
                elseif var_0003 == 2 then
                    var_0004 = "「我為什麼要說這句台詞？」"
                elseif var_0003 == 3 then
                    var_0004 = "「這套戲服太大件了。」"
                elseif var_0003 == 4 then
                    var_0004 = "「我「討厭」我的台詞！」"
                end
                bark(-30, var_0004)
            else
                utility_npc_random_bark_1070(30)
            end
        end
        add_dialogue("「再會了！」")
        return
    end

    start_conversation()
    switch_talk_to(30)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    add_answer({"告辭", "職業", "姓名"})
    var_0001 = npc_id_in_party(3)
    if get_flag(107) or var_0001 then
        add_answer("Shamino")
    end
    if not get_flag(159) then
        add_dialogue("這位迷人的女演員正穿著一套老鼠戲服。")
        set_flag(159, true)
    else
        add_dialogue("「哈囉，你好！」Amber 說道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我是 Amber。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是皇家劇院的女演員。我在這齣新戲裡飾演小鼠 Sherry 的角色。」")
            add_answer({"戲劇", "Sherry", "皇家劇院"})
        elseif answer == "皇家劇院" then
            add_dialogue("「那是個適合演出的好地方。你知道的，我這輩子都奉獻給演藝事業了。」")
            remove_answer("皇家劇院")
            add_answer({"奉獻", "場地"})
        elseif answer == "場地" then
            add_dialogue("「Raymundo 本人也親自參與了這座劇院的設計。」")
            remove_answer("場地")
        elseif answer == "奉獻" then
            add_dialogue("「其實，這將會是我首次登上劇院舞台。之前我一直都在酒館當女侍，等待著第一次站上舞台的機會。」")
            remove_answer("奉獻")
        elseif answer == "戲劇" then
            add_dialogue("「私底下跟你說，我覺得這齣戲爛透了。」她對你眨了眨眼。")
            remove_answer("戲劇")
        elseif answer == "Sherry" then
            add_dialogue("「你能想像這麼荒謬的胡說八道嗎？我不相信世上曾經有過什麼小鼠 Sherry。誰聽過會說話的老鼠啊！尤其是這些台詞！我寧可去演個女王，這才比較適合我嘛。」")
            remove_answer("Sherry")
            add_answer({"女王", "台詞"})
        elseif answer == "台詞" then
            add_dialogue("「我得背下這段名叫《Hubert 驚心動魄的冒險》的荒唐兒童故事。」")
            remove_answer("台詞")
        elseif answer == "女王" then
            add_dialogue("「我為這事去問 Raymundo，結果他大發雷霆。他說那樣做就不符合歷史考證了。哈！說得好像那有多重要似的！」")
            remove_answer("女王")
        elseif answer == "Shamino" then
            var_0001 = npc_id_in_party(3)
            if var_0001 then
                add_dialogue("「大笨蛋！」她大喊道，隨後衝上前去，朝他嘴唇重重親了一口。Shamino 漲紅了臉，窘迫地挪動著雙腳。")
                second_speaker(3, 0, "「別在聖者面前這樣嘛，小傻瓜！」")
                add_dialogue("「管他的聖者！」她又親了他一下。「聖者最沒資格勸你安定下來了。」")
            else
                add_dialogue("「你認識我的意中人嗎？他這會兒大概正在藍野豬酒館裡借酒澆愁吧。這個懶鬼！我不會再讓他四處去冒險了。他早該定下來了。你可以轉告他這是我的原話！」")
            end
            set_flag(109, true)
            set_flag(110, true)
            remove_answer("Shamino")
        elseif answer == "告辭" then
            break
        end
    end
    return
end