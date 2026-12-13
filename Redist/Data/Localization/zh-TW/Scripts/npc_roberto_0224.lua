--- Best guess: Manages Roberto's dialogue in Buccaneer's Den, a worker at The Baths offering services and revealing secret passages, with gender-specific interactions.
function npc_roberto_0224(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    if eventid == 0 then
        return
    end
    switch_talk_to(224)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(224))
    var_0002 = get_player_name()
    var_0003 = "聖者"
    var_0004 = is_player_female()
    if not get_flag(673) then
        var_0005 = var_0002
    elseif not get_flag(674) then
        var_0005 = var_0003
    end
    if var_0001 ~= 7 then
        add_dialogue("這名男子驚訝地抬起頭說道：「我現在不在工作時間，請尊重我的隱私。如果你真想找我聊聊，請在深夜時分到浴場來。」")
        return
    end
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    var_0006 = get_timer(4)
    var_0007 = get_timer(2)
    var_0008 = get_timer(3)
    if get_flag(668) and var_0007 <= 2 and get_flag(669) and var_0006 <= 2 and get_flag(670) and var_0008 <= 2 then
        add_dialogue("這名男子驚訝地看著你說道：「慢著， " .. get_lord_or_lady() .. "！你才剛盡興過不是嗎？請等休息夠了再來吧！」")
        return
    end
    if not get_flag(685) then
        add_dialogue("你看到一位極其英俊的男子，他那雙深邃的眼眸彷彿能直透你的靈魂。")
        if var_0004 then
            add_dialogue("「你好呀，美人！」")
        else
            add_dialogue("「你好。呃，你確定你不是真的想找 Wench 或 Martine 聊聊嗎？」")
            if not ask_yes_no() then
                add_dialogue("「好吧，水手，隨你高興，只要能讓你熱血沸騰就行……」")
            else
                add_dialogue("「那你最好去找她們其中一位談談。她們大概更合你的胃口！」")
                return
            end
        end
        add_dialogue("「請問你叫什麼名字？」")
        var_0009 = utility_select_option_string_1035({var_0003, var_0002})
        if var_0009 == var_0002 then
            if var_0004 then
                add_dialogue("「嗯，很高興見到你， " .. var_0002 .. ".\"")
            else
                add_dialogue("「你好， " .. var_0002 .. ".\"")
            end
            var_0005 = var_0002
            set_flag(673, true)
        elseif var_0009 == var_0003 then
            add_dialogue("Roberto 愣了一下，又定睛看了一眼。「聖者，是吧？我還以為自己什麼大人物都見識過了……」")
            var_0005 = var_0003
            set_flag(674, true)
        end
        set_flag(685, true)
    else
        add_dialogue("「又見面了， " .. var_0005 .. "，」Roberto 說道。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「這帶的人都叫我 Roberto。」")
            if var_0004 then
                add_dialogue("Roberto 執起你的手說道：「而你是我這輩子見過最美麗的女子！」")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("Roberto 燦爛地笑了起來。「你並不是真的想知道吧，對不對？」他搖了搖頭，強忍著笑意。「好吧——我的職責就是確保你在浴場時感到真正的舒適愜意。」")
            add_answer({"舒適", "浴場"})
        elseif answer == "浴場" then
            if var_0004 then
                var_000A = "美麗女子"
            else
                var_000A = "英俊男子"
            end
            add_dialogue("「這地方不錯吧？我在這裡工作真是樂在其中！這不僅為我帶來豐厚財富，還有許多機會結識像你這樣的 " .. var_000A .. " 呢！」")
            remove_answer("浴場")
        elseif answer == "舒適" then
            add_dialogue("「什麼樣的服務合你心意呢？我們可以在溫泉池裡游泳，或者我也能替你按摩。如果你比較想聊聊天，我們就單純談天說地。又或者你願意的話，我們可以溜進交誼廳……好好『交流』一下！」")
            remove_answer("舒適")
            add_answer({"交誼廳", "聊天", "按摩", "游泳"})
        elseif answer == "交誼廳" then
            add_dialogue("「你想和我一起去交誼廳嗎？」")
            if ask_yes_no() then
                add_dialogue("Roberto 領著你走進一間私人包廂。")
                add_dialogue("「其實這裡根本不是什麼交誼廳。只有我們兩個人獨處而已！」")
                add_dialogue("過了一會兒，在享受過這名男子無微不至的殷勤款待之後，你神清氣爽地走出交誼廳，成了一個快活許多的聖者。")
                set_flag(670, true)
                set_timer(3)
                var_000B = remove_party_items(true, 359, 359, 644, 50)
            else
                add_dialogue("「別放在心上， " .. var_0005 .. "。我們可以做點別的事。」")
            end
            remove_answer("交誼廳")
        elseif answer == "游泳" then
            add_dialogue("Roberto 幫你寬衣解帶，領著你步入溫暖的泉水之中。泡起來舒服極了，你甚至想就此睡去，但你知道自己還有任務要完成。過了一會兒，Roberto 扶你起身出水，你也穿好了衣服。")
            remove_answer("游泳")
        elseif answer == "按摩" then
            add_dialogue("Roberto 幫你寬衣，領著你來到一張舒適的按摩床前。你趴臥在床上，這名男子熟練地揉捏按壓著你痠痛的肌肉，讓你漸漸徹底放鬆、忘卻一切。過了一會兒，Roberto 扶你起身，你也穿好了衣服。")
            remove_answer("按摩")
        elseif answer == "聊天" then
            add_dialogue("Roberto 微笑起來。「沒關係。那我們聊些什麼好呢？冒險故事？還是秘密通道和地城？」")
            add_dialogue("Roberto 靠過來壓低聲音說道：「你知道 Buccaneer's Den 上的建築之間有秘密通道相連嗎？千真萬確！我相當肯定入口就在賭場裡，而且我敢確定有路能直接通進浴場。」")
            add_dialogue("你和 Roberto 又聊了許多其他話題，直到你意識到自己在這座溫泉館耗費了過多時間。還有任務等著去完成呢！")
            remove_answer("聊天")
        elseif answer == "告辭" then
            add_dialogue("「希望很快能再見到你， " .. var_0005 .. ".\"")
            break
        end
    end
    return
end