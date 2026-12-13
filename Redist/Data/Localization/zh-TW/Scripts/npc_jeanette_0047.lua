--- Best guess: Manages Jeanette's dialogue, handling her role as a tavern wench at the Blue Boar, her romantic interests, and interactions with Dupre, with flag-based progression and corrections about Charles's social status.
function npc_jeanette_0047(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(47)
        end
        add_dialogue("「再會了！」")
        return
    end

    start_conversation()
    switch_talk_to(47)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(47))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(123) then
        add_answer("Charles")
    end
    if not get_flag(176) then
        add_dialogue("這名年輕貌美的酒館女侍既迷人又甜美。")
        set_flag(176, true)
    else
        add_dialogue("「又見面了！」活潑開朗的 Jeanette 說道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我是 Jeanette，隨時為您效勞！」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我在藍野豬酒館替 Lucy 工作，負責端送餐點和酒水。」")
            if var_0001 == 23 then
                add_dialogue("「如果這兒有什麼你想要的，儘管開口！而且，呃，只要你跟我買，我會算你便宜一點的！」")
                var_0002 = npc_id_in_party(4)
                if var_0002 then
                    add_dialogue("「呀，這不是 Dupre 爵士嗎！能再次見到你真是太好了！」")
                    second_speaker(4, 0, "「妳好，小姐！我想再來品嚐看看藍野豬酒館的美酒佳釀！」")
                    add_dialogue("「隨時歡迎，大人！隨時歡迎！」")
                end
                add_answer({"買賣", "飲料", "食物"})
            else
                add_dialogue("「我白天和晚上都在這兒工作。你那時候該常來酒館坐坐，咱們就能多聊聊了！」")
            end
        elseif answer == "食物" then
            add_dialogue("「Lucy 的手藝可好了。每樣菜我都推薦，尤其是銀葉。」")
            add_answer("銀葉")
            remove_answer("食物")
        elseif answer == "銀葉" then
            add_dialogue("「真是道絕佳的美味，一定要嚐嚐！」")
            remove_answer("銀葉")
        elseif answer == "飲料" then
            add_dialogue("「你看起來正需要好好喝上一杯呢！」")
            remove_answer("飲料")
        elseif answer == "買賣" then
            utility_shopfood_0928()
        elseif answer == "Charles" then
            add_dialogue("「他提起過我，是嗎？哼，他最好再想清楚點！我可沒法跟上流社會的人來往。那些資產階級的有錢男人既討厭又自負。況且，我已經心有所屬了。」")
            set_flag(125, true)
            remove_answer("Charles")
            add_answer({"另有他人", "上流社會"})
        elseif answer == "上流社會" then
            add_dialogue("「他們全是一個樣。整天在城堡裡做事，坐擁成堆的金幣，想要什麼樣的女人都能到手！相反地，一個樸實謙遜的商人才是理想的男人。」")
            remove_answer("上流社會")
        elseif answer == "另有他人" then
            add_dialogue("「就是麵包師傅 Willy 呀！不過他自己還不知道呢！」她咯咯地笑了起來。")
            set_flag(133, true)
            var_0003 = npc_id_in_party(37)
            if var_0003 then
                second_speaker(37, 0, "「等一下，Jeanette！你全搞錯了！Charles 是個——僕人——！你這糊塗蛋！Charles 才不是什麼『上流社會』！他跟你一樣都是勞動階層！Willy 才是那個有錢的商人！要我說，Willy 才是又討厭又自負的那個人。Charles 簡直是夢中情人！」")
            else
                add_dialogue("你向 Jeanette 指出 Charles 其實是一名僕人。")
            end
            add_dialogue("Jeanette 思索了一下方才所言。「你說得對！真不敢相信我以前竟然這麼有眼無珠！喔，Charles！原來我真的可以考慮 Charles！而且他……長得那麼英俊！」Jeanette 開心得尖叫起來。「下次他來酒館的時候，我一定要好好跟他調情一番！」")
            set_flag(126, true)
            utility_set_party_quest_prop8_1041(20)
            remove_answer("另有他人")
        elseif answer == "告辭" then
            break
        end
    end
    return
end