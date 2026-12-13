--- Best guess: Manages Wench's dialogue in Buccaneer's Den, a worker at The Baths offering various services and revealing secrets about the area.
function npc_wench_0221(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid == 0 then
        return
    end
    switch_talk_to(221)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(221))
    var_0002 = get_player_name()
    var_0003 = "聖者"
    var_0004 = is_player_female()
    -- 671 = gave real name (668 is Martine's Community Room flag — do not reuse).
    if not get_flag(671) then
        var_0005 = var_0002
    elseif not get_flag(672) then
        var_0005 = var_0003
    end
    if var_0001 ~= 7 then
        add_dialogue("這名女子驚訝地抬起頭說道：「我現在不是上班時間，請你尊重我的隱私。如果你想找我聊聊，請在深夜時分到大浴場來。」")
        return
    end
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    var_0006 = get_timer(2)
    var_0007 = get_timer(3)
    var_0008 = get_timer(4)
    if get_flag(668) and var_0006 <= 2 and get_flag(670) and var_0007 <= 2 and get_flag(669) and var_0008 <= 2 then
        add_dialogue("這名迷人的女子驚訝地看著你說道：「等等！你剛才不是才享受過嗎？請等休息夠了再來吧。」")
        return
    end
    if not get_flag(682) then
        add_dialogue("你看見一名容貌豔麗的年輕女子，雙眸流露出誘人的神采。")
        if not var_0004 then
            add_dialogue("「你好啊，帥哥！")
        else
            add_dialogue("「你好。你確定自己不是比較想找 Roberto 聊聊嗎？」")
            if not ask_yes_no() then
                add_dialogue("「好吧，親愛的。只要能讓你熱血沸騰，什麼都行……")
            else
                add_dialogue("「那你最好還是去找 Roberto 吧！他應該比較合你的胃口。」")
                return
            end
        end
        add_dialogue("你是誰？")
        var_0009 = utility_select_option_string_1035({var_0003, var_0002})
        if var_0009 == var_0002 then
            if not var_0004 then
                add_dialogue("「嗯，非常高興認識你， " .. var_0002 .. ".\"")
            else
                add_dialogue("「你好， " .. var_0002 .. ".\"")
            end
            var_0005 = var_0002
            set_flag(671, true)
        elseif var_0009 == var_0003 then
            add_dialogue("「哦呵！竟然是貨真價實的聖者？」")
            if not var_0004 then
                add_dialogue("「我說，我們真該好好加深彼此的認識！」")
            else
                add_dialogue("「而且還是位女性！我還以為自己什麼世面都見過了呢……」")
            end
            var_0005 = var_0003
            set_flag(672, true)
        end
        set_flag(682, true)
    else
        add_dialogue("「又見面了， " .. var_0005 .. "，」Wench 說道。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「你可以直接叫我……Wench。」")
            if not var_0004 then
                add_dialogue("她朝你送出一個飛吻。")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("她放聲大笑。「你一定是在開玩笑吧！」她隨即收斂神情說道：「我的職責就是確保你在大浴場裡過得舒舒服服。」")
            add_answer({"舒適", "大浴場"})
        elseif answer == "大浴場" then
            add_dialogue("「這裡一開業我就在這兒工作了。我很喜歡這裡，絲毫沒有受到壓榨。我賺進大把大把的金幣，過著極為優渥的生活。」")
            if not var_0004 then
                add_dialogue("她朝你眨了眨眼。「而且還能遇見好多好男人呢！」")
            end
            remove_answer("大浴場")
        elseif answer == "舒適" then
            add_dialogue("「嗯，我們可以去溫泉池裡游個泳，或者你可以享受一下按摩，也可以單純聊聊天。」")
            add_dialogue("「或者……你可以跟我去交誼廳，讓我親自『展示』一下我的『工作』！」")
            remove_answer("舒適")
            add_answer({"交誼廳", "聊天", "按摩", "游泳"})
        elseif answer == "交誼廳" then
            add_dialogue("「你想和我一起去交誼廳嗎？」")
            if ask_yes_no() then
                add_dialogue("Wench 領著你走進一間私密包廂。")
                add_dialogue("「這兒其實根本不是什麼交誼廳，這裡只有我們兩個人。」她咯咯笑著。")
                add_dialogue("「順帶一提，你選擇我真是太明智了。Roberto 和 Martine 總愛偷客人的金幣。我的道德操守或許有些爭議，但我可不是小偷！好了，我們這就進入正題吧，好嗎？」")
                add_dialogue("過了一會兒，在這名女子向你施展了比台上法師還要高超的種種絕活後，你心滿意足地走出了交誼廳，成了個更快樂的聖者。")
                set_flag(669, true)
                set_timer(4)
            else
                add_dialogue("「沒問題， " .. var_0005 .. ".\"")
            end
            remove_answer("交誼廳")
        elseif answer == "游泳" then
            add_dialogue("Wench 幫你寬衣，領著你走進溫暖的泉水中。那感覺真是棒極了，你真想就這樣睡去，但你知道自己還有任務在身。過了一會兒，Wench 扶你起身離開泉水，你重新穿好衣物。")
            remove_answer("游泳")
        elseif answer == "按摩" then
            add_dialogue("Wench 幫你寬衣，領著你躺上一張舒適的按摩床。你俯臥著，她熟練地揉捏按摩著你痠痛的肌肉，讓你逐漸進入徹底放鬆的狀態。過了一會兒，Wench 扶你起身，你重新穿好衣物。")
            remove_answer("按摩")
        elseif answer == "聊天" then
            add_dialogue("Wench 聳了聳肩。「我無所謂啊！我們聊些什麼好呢？有了！想聽一個秘密嗎？」")
            if ask_yes_no() then
                add_dialogue("「你知道山腹裡有秘道相連著 Buccaneer's Den 上的各棟建築嗎？這是真的！我很確定入口就在賭坊裡，而且我知道從秘道有一條路可以直接通往大浴場！」")
            else
                add_dialogue("Wench 噘起嘴。「那就算了嘛！」")
            end
            add_dialogue("你和 Wench 又聊了許多其他話題，隨即意識到自己在這座水療浴場耗了太多時間。你還有任務要去完成呢！")
            remove_answer("聊天")
        elseif answer == "告辭" then
            add_dialogue("「噢，請早點再來找我， " .. var_0005 .. "!\"")
            if not var_0004 then
                add_dialogue("Wench 朝你送出一個飛吻。")
            else
                add_dialogue("Wench 揮手道別。")
            end
            break
        end
    end
    return
end