--- Best guess: Manages Tiery's dialogue, a quirky gravedigger at Empath Abbey, discussing his job, the graveyard, and local residents, with flag-based progression and humorous misunderstandings of names like “Umpeth Abby” and “Barry.”
function npc_tiery_0106(eventid, objectref)
    local var_0000, var_0001

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
    end

    start_conversation()
    switch_talk_to(106)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(324) then
        add_dialogue("你看見一名衣衫不整卻又頗為講究的男子，正自言自語著。")
        set_flag(324, true)
    else
        add_dialogue("「嗯，啥事？喔，是你啊， " .. var_0001 .. ".\"")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「俺叫 Tiery， " .. var_0001 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「啥，你說啥？喔，問俺的職業啊。哎呀，俺在共情修道院這兒的墓園裡，把俺那些老兄照顧得可好了，俺確實是這樣。」")
            add_answer({"老兄", "共情修道院"})
        elseif answer == "共情修道院" then
            add_dialogue("「你問俺有沒有『共寢 Abby』是什麼意思？俺當然沒有！俺從沒靠近過 Abby 半步。誰跟你亂講的？」")
            add_answer("共寢 Abby")
            remove_answer("共情修道院")
        elseif answer == "共寢 Abby" then
            add_dialogue("「共情修道院？哎呀，這兒正是共情修道院呀， " .. var_0001 .. "。俺不是愛打聽，但你要是連自個兒在哪兒都不曉得，幹嘛跑這兒來？」他搖了搖頭。「這就跟俺前幾天對 Darek 說的一樣，俺說：『如果你永遠不想迷路，就哪兒也別去。』」")
            remove_answer("共寢 Abby")
        elseif answer == "老兄" then
            add_dialogue("「那些屍體有啥不對？俺除了埋葬他們以外啥也沒幹！像這樣散播謠言可是會讓人惹上大麻煩的。」")
            add_answer({"屍體", "埋葬"})
            remove_answer("老兄")
        elseif answer == "埋葬" then
            add_dialogue("「Barry？喔，他啊。俺不曉得你在講啥。俺從來沒見過 Barry 的老婆！那全是他們到處亂傳來抹黑俺的謊話。」")
            remove_answer("埋葬")
            add_answer("Barry")
        elseif answer == "Barry" then
            add_dialogue("「俺早跟你說過了，那就是俺的差事嘛。」")
            remove_answer("Barry")
        elseif answer == "屍體" then
            add_dialogue("「沒錯，就是俺那些老兄！俺負責埋葬他們。這是俺的差事。」他瞇起眼瞅著你。「除非， " .. var_0001 .. "，你是在打聽這裡的人們？」")
            add_answer("人們")
            remove_answer("屍體")
        elseif answer == "人們" then
            add_dialogue("「不！俺當然不用偷窺孔！哪有人這樣問一個正經人的， " .. var_0001 .. "?\"")
            add_answer("偷窺孔")
            remove_answer("人們")
        elseif answer == "偷窺孔" then
            add_dialogue("「嗯，俺在這裡只認識幾個人，不過俺會盡力幫你的。你想知道誰的事？俺最好的兩個朋友是 Garth 和 Darek，不過一有機會，俺也常跟 Nina 和 Bart 聊天。~~「最近對門那個叫 Perrin 的傢伙常來陪俺消磨時間。他是個挺不錯的哥們。也許有點書呆子氣， " .. var_0001 .. "，但俺還是挺喜歡他的。你還想打聽其他人的消息嗎？」")
            if ask_yes_no() then
                add_dialogue("「嗯，問 Perrin 那傢伙會比問俺清楚得多， " .. var_0001 .. "。那傢伙懂得可多了。」")
            else
                add_dialogue("「那好吧，很高興能把俺的幾個朋友介紹給你。」")
            end
            remove_answer("偷窺孔")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「日安， " .. var_0001 .. "。祝你旅途愉快。俺會代你向 Malc 問好的。」")
    return
end