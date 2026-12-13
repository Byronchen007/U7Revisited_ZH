--- Best guess: Handles dialogue with Geoffrey, Captain of the Guard and Lord British's bodyguard, discussing his role, past adventures, and advice on gaining experience, with comments on Nystul's mental state.
function npc_geoffrey_0064(eventid, objectref)
    local var_0000

    start_conversation()
    if eventid == 1 then
        switch_talk_to(64)
        var_0000 = get_player_name()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(153) then
            add_answer("Nystul")
        end
        if not get_flag(193) then
            add_dialogue("你看見你昔日的夥伴與摯友——禁衛隊長 Geoffrey。")
            set_flag(193, true)
        else
            add_dialogue("「有什麼事嗎， " .. var_0000 .. "？」Geoffrey 問道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("Geoffrey 輕笑一聲。「你在開玩笑嗎？我就是 Geoffrey 呀！」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「如今我依然擔任禁衛隊長一職。我是不列顛王的貼身護衛，並掌管城堡的防務。現在我沒什麼時間，也用不著再去冒險了。」")
                add_answer("冒險")
            elseif var_0000 == "冒險" then
                add_dialogue("「這兩百年來我已年邁不少，恐怕這次無法與你同行了。不過我會一直在心中掛念著你，若有任何能幫上忙的地方，我也十分樂意效勞。」")
                remove_answer("冒險")
                add_answer({"協助", "年邁"})
            elseif var_0000 == "年邁" then
                add_dialogue("「是啊，以不列顛尼亞的曆法算來，我已經很久沒見過自己的故鄉了。等你忙完手頭的事，務必回來告訴我咱們故土的近況。」")
                remove_answer("年邁")
            elseif var_0000 == "協助" then
                add_dialogue("「我給你的忠告是盡快累積經驗並磨練技藝。你離開不列顛尼亞已經太久了，你的體魄恐怕不如上次在此冒險結束時那般強健。」")
                remove_answer("協助")
                add_answer({"體魄", "經驗"})
            elseif var_0000 == "體魄" then
                add_dialogue("「這顯然是我們兩個世界之間的另一項差異。每當你重返此地時，你的肉身就彷彿是頭一次降臨一般。這也是為何你的許多夥伴即便在不列顛尼亞的時光中逐漸老去，仍選擇留在這裡的原因。」")
                remove_answer("體魄")
            elseif var_0000 == "經驗" then
                add_dialogue("「去搜尋怪物並將牠們擊敗，奪取牠們的金幣、累積經驗！拜訪訓練師時善用這些經驗，提升你的力量、敏捷與智力，還有戰鬥技巧與施法能力。缺少了這番必要的經驗鍛鍊，你將寸步難行！」")
                remove_answer("經驗")
            elseif var_0000 == "Nystul" then
                if not get_flag(3) then
                    add_dialogue("「他現在神智相當錯亂。依我看，這片土地上所有的法師恐怕都染上了某種怪病。你自己去看看便知。」")
                else
                    add_dialogue("「他現在好多了！」")
                end
                remove_answer("Nystul")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「心懷勇氣，堅定信念，保持剛毅與睿智。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(64) --- Guess: Triggers a game event
    end
end