--- Best guess: Handles dialogue with Sir Jeff, the High Court official at Yew's Abbey prison, discussing his judicial role, the prisoners (a pirate and a troll), and his distrust of the jailer Goth.
function npc_sir_jeff_0105(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(105)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(323) then
            add_dialogue("這名男子用嚴厲且充滿猜疑的眼神看著你。")
            set_flag(323, true)
        else
            add_dialogue("「你有何貴幹， " .. var_0000 .. "?\"")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是 Jeff 爵士， " .. var_0000 .. ".\"")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「我是這裡修道院監獄的高等法院官員。」")
                add_answer({"修道院", "官員"})
            elseif var_0001 == "官員" then
                add_dialogue("「我是不列顛尼亞政府的司法代表。確保罪犯受到應有的制裁是我的職責。」")
                add_answer("罪犯")
                remove_answer("官員")
            elseif var_0001 == "罪犯" then
                add_dialogue("「我們已經關押了兩名囚犯，但仍有許多惡徒逍遙法外。」")
                add_answer({"惡徒", "囚犯"})
                remove_answer("罪犯")
            elseif var_0001 == "囚犯" then
                add_dialogue("「當然，你肯定沒見過他們，」他皺起眉頭說，「不過我們這裡關了一個海盜，還有，」他頓了頓，「一隻巨魔。如果你想見他們，去跟獄卒 Goth 說吧。」")
                add_answer("Goth")
                remove_answer("囚犯")
            elseif var_0001 == "惡徒" then
                add_dialogue("「你自己去看吧，已知惡徒的通緝公告都貼在法庭的紀錄簿裡。」")
                remove_answer("惡徒")
            elseif var_0001 == "Goth" then
                add_dialogue("「他才在這裡工作了幾個星期，但我早就看出他並不可靠。他身上有種明顯不擇手段的氣息。他應該不是你的朋友吧？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("「我早就猜到了。」他轉過身不理你。")
                    abort()
                else
                    add_dialogue("「不，」他緊盯著你說道，「他當然不是。」")
                end
                remove_answer("Goth")
            elseif var_0001 == "修道院" then
                add_dialogue("「修士們在那裡生活與研習，但他們做的事情也就只是釀酒罷了。嗯，我知道其中一位會照料花園。」")
                remove_answer("修道院")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「讓你的身心保持在正途之上， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        abort()
    end
end