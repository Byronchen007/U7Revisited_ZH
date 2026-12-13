--- Best guess: Manages Martine's dialogue in Buccaneer's Den, a worker at The Baths offering various services and revealing secret passages.
function npc_martine_0223(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    if eventid == 0 then
        return
    end
    switch_talk_to(223)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(223))
    var_0002 = get_player_name()
    var_0003 = "聖者"
    var_0004 = is_player_female()
    if not get_flag(666) then
        var_0005 = var_0002
    elseif not get_flag(667) then
        var_0005 = var_0003
    end
    if var_0001 ~= 7 then
        add_dialogue("這名女子驚訝地抬起頭說道：「我現在不在工作時間，請尊重我的隱私。如果你真想找我聊聊，請在深夜時分到浴場來。」")
        return
    end
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    var_0006 = get_timer(4)
    var_0007 = get_timer(3)
    var_0008 = get_timer(2)
    if get_flag(669) and var_0006 <= 2 and get_flag(670) and var_0007 <= 2 and get_flag(668) and var_0008 <= 2 then
        add_dialogue("這位迷人的女子驚訝地看著你說道：「親愛的，你才剛盡興過不是嗎？請等休息夠了再來吧。」")
        return
    end
    if not get_flag(684) then
        add_dialogue("你看到一位散發著熱帶風情的美麗年輕女子。")
        if not var_0004 then
            add_dialogue("「你好呀，帥哥！」")
        else
            add_dialogue("「你好，親愛的。你確定你不是想找 Roberto 談談嗎？」")
            if not ask_yes_no() then
                add_dialogue("「好吧，甜心。只要能讓你熱血沸騰就行……」")
            else
                add_dialogue("「那你最好去找他談談！他大概更合你的胃口。」")
                return
            end
        end
        add_dialogue("「你叫什麼名字？」")
        var_0009 = utility_select_option_string_1035({var_0003, var_0002})
        if var_0009 == var_0002 then
            if not var_0004 then
                add_dialogue("「你好嗎， " .. var_0002 .. "？能見到你我真是太開心了！」")
            else
                add_dialogue("「你好， " .. var_0002 .. ".\"")
            end
            var_0005 = var_0002
            set_flag(666, true)
        elseif var_0009 == var_0003 then
            add_dialogue("「喔拜託！別又來一個聖者了！」")
            if not var_0004 then
                add_dialogue("Martine 深吸一口氣，隨即露出了微笑。")
                add_dialogue("「好吧，親愛的，不管你是誰都無所謂。總之我們會度過一段美好時光的。」")
            end
            var_0005 = var_0003
            set_flag(667, true)
        end
        set_flag(684, true)
    else
        add_dialogue("「又見面了， " .. var_0005 .. "，」Martine 說道。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我在這裡用的名字是 Martine。你懂的……」她向你眨了眨眼。")
            remove_answer("姓名")
        elseif answer == "職業" then
            if not var_0004 then
                add_dialogue("「親愛的，我的工作就是讓你開心。」")
            else
                add_dialogue("「親愛的，我的工作就是服侍你。」")
            end
            add_dialogue("「在浴場作客期間，讓你感到舒適自在可是非常重要的。」")
            add_answer({"舒適", "浴場"})
        elseif answer == "浴場" then
            add_dialogue("「這真是個絕佳的工作場所。我愛死這裡了。其他地方我哪兒都不想去。我賺到的金幣多到根本花不完。」")
            if not var_0004 then
                add_dialogue("Martine 朝你送出一個飛吻。「而且我還會遇到形形色色有趣的人呢！」")
            end
            remove_answer("浴場")
        elseif answer == "舒適" then
            add_dialogue("「你有很多選擇。我們可以在溫泉池裡游泳，或者我也可以為你按摩，又或者我們就只是單純聊聊天。」")
            add_dialogue("「但如果你真的想更深入地認識我，我們就該去『交誼廳』……」")
            remove_answer("舒適")
            add_answer({"交誼廳", "聊天", "按摩", "游泳"})
        elseif answer == "交誼廳" then
            add_dialogue("「你想和我一起去交誼廳嗎？」")
            if ask_yes_no() then
                add_dialogue("Martine 領著你走進一間私人包廂。")
                add_dialogue("「其實這裡根本不是什麼交誼廳。只有我們兩個人獨處而已！」")
                add_dialogue("過了一會兒，在這名女子向你展現了比街頭詐欺法師還要多的把戲之後，你神清氣爽地走出交誼廳，成了一個快活許多的聖者。")
                set_flag(668, true)
                set_timer(2)
                var_000A = remove_party_items(true, 359, 359, 644, 50)
            else
                add_dialogue("「沒關係的，親愛的。」")
            end
            remove_answer("交誼廳")
        elseif answer == "游泳" then
            add_dialogue("Martine 幫你寬衣解帶，領著你步入溫暖的泉水之中。泡起來舒服極了，你真想就此睡去；但你知道自己還有任務要完成。過了一會兒，Martine 扶你起身出水，你也穿好了衣服。")
            remove_answer("游泳")
        elseif answer == "按摩" then
            add_dialogue("Martine 幫你寬衣，領著你來到一張舒適的按摩床前。你趴臥在床上，這名女子熟練地揉捏按壓著你痠痛的肌肉，讓你漸漸忘卻一切煩憂。過了一會兒，Martine 扶你起身，你也穿好了衣服。")
            remove_answer("按摩")
        elseif answer == "聊天" then
            add_dialogue("Martine 微笑起來。「我完全不介意呀，親愛的。我敢打賭你一定有許多冒險故事可以分享，對吧？對了！你去過山裡的秘密通道嗎？你知道那些通道全都相通嗎？我知道有一扇暗門就直通這棟建築的後方呢！」她壓低聲音說：「我想入口就在賭場裡面。」")
            add_dialogue("你和 Martine 又聊了許多其他話題，直到你意識到自己在這座溫泉館耗費了太多時間。還有任務等著去完成呢！")
            remove_answer("聊天")
        elseif answer == "告辭" then
            add_dialogue("「希望很快能再見到你，親愛的！」")
            if not var_0004 then
                add_dialogue("Martine 朝你送出一個飛吻。")
            else
                add_dialogue("Martine 揮手道別。")
            end
            break
        end
    end
    return
end