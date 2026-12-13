--- Best guess: Handles dialogue with Sasha, a young gypsy in Minoc grieving his murdered parents, Frederico and Tania, discussing his Fellowship membership, gypsy heritage, and family (Margareta and Jergi).
function npc_sasha_0084(eventid, objectref)
    local var_0000

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(84)
    var_0000 = get_lord_or_lady()
    if not get_flag(271) then
        add_dialogue("你看見一名年輕的吉普賽少年。他佩帶著一枚友誼會徽章。他低垂著眼眸，神情極為哀傷。")
        set_flag(271, true)
    else
        add_dialogue("Sasha 抬起頭來。「日安， " .. var_0000 .. ".\"")
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        var_0001 = get_answer()
        if var_0001 == "姓名" then
            add_dialogue("「我叫 Sasha。」")
            remove_answer("姓名")
        elseif var_0001 == "職業" then
            add_dialogue("「我年紀還小，沒有工作。我是吉普賽人，就像我父母一樣。我也是友誼會的會員。」")
            add_answer({"友誼會", "吉普賽人", "父母"})
        elseif var_0001 == "父母" then
            add_dialogue("「我的父母——Frederico 和 Tania——被謀殺了。我不明白為什麼有人會想加害他們。」少年哽咽地說出這些話。突然間，他被悲痛淹沒，再也說不出半個字。")
            remove_answer("父母")
            add_answer("謀殺案")
        elseif var_0001 == "謀殺案" then
            add_dialogue("「這件事發生在 Minoc 的鋸木廠。」")
            remove_answer("謀殺案")
        elseif var_0001 == "友誼會" then
            utility_ship_1049() --- Guess: Explains Fellowship philosophy
            add_dialogue("「過去這一個星期，我離家去為友誼會辦事了。」")
            remove_answer("友誼會")
        elseif var_0001 == "理念" then
            utility_ship_1050() --- Guess: Explains Fellowship tenets
            remove_answer("理念")
        elseif var_0001 == "吉普賽人" then
            add_dialogue("「我回來與 Margareta 和 Jergi 一起哀悼我的父母。他們並不贊成我加入友誼會，但我知道他們是出於對我的愛才如此擔心，正如我深愛著他們一樣。」")
            remove_answer("吉普賽人")
            add_answer({"Jergi", "Margareta"})
        elseif var_0001 == "Margareta" then
            add_dialogue("「她非常有智慧，懂得許多事情，但當我問她該回友誼會還是留下陪他們時，她沒有回答我。」")
            remove_answer("Margareta")
        elseif var_0001 == "Jergi" then
            add_dialogue("「他是我父親的兄弟。他是個善良又睿智的人。現在他是我們族人的領袖，他會為我們做出正確的決定。」")
            if not get_flag(283) then
                add_dialogue("「也許你該去和他談談。」")
            end
            remove_answer("Jergi")
        elseif var_0001 == "告辭" then
            break
        end
    end
    add_dialogue("少年強忍悲痛點了點頭，隨即轉過身去。")
end