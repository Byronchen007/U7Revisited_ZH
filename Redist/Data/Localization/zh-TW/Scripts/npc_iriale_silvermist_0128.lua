--- Best guess: Handles dialogue with Iriale Silvermist, a guard at the Meditation Retreat, enforcing the rule against entering a restricted cave, threatening combat, and reacting to mentions of Gorn.
function npc_iriale_silvermist_0128(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(128)
    var_0000 = get_player_name()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(699) then
        add_answer("Gorn")
    end
    if not get_flag(716) then
        add_dialogue("你看到一名身穿戰士裝備、氣宇不凡的女子。她正眼神兇狠地盯著你。")
        add_dialogue("「站住！」")
        set_flag(716, true)
    else
        add_dialogue("「你想幹嘛？」Iriale 厲聲質問道。")
    end
    while true do
        var_0001 = get_answer()
        if var_0001 == "姓名" then
            add_dialogue("「我名為 Iriale Silvermist。你是何人？」")
            var_0002 = ask_answer({"聖者", var_0000})
            if var_0002 == var_0000 then
                add_dialogue("「我不認識你！」")
            elseif var_0002 == "聖者" then
                add_dialogue("「我可不喜歡開玩笑。」")
            end
            remove_answer("姓名")
        elseif var_0001 == "職業" then
            add_dialogue("Iriale 露出了狡詐的笑容。")
            add_dialogue("「我的職責就是攔阻外人進入。你違背了冥想靜修院的規定，Ian 會非常不高興的。你最好現在就離開。」")
            add_answer({"冥想靜修院", "規定"})
        elseif var_0001 == "規定" then
            add_dialogue("「你心裡有數。靜修院的學員不得踏入這座洞穴。」")
            remove_answer("規定")
            var_0002 = npc_id_in_party(1) --- Guess: Checks player status
            if var_0002 then
                second_speaker(1, 0, "「來吧， " .. var_0000 .. "，我們還是走吧。我看這女子不是在開玩笑的。」")
            end
        elseif var_0001 == "Gorn" then
            add_dialogue("「那是之前來過這兒的那個臭烘烘野蠻人的名字嗎？如果你在『出去的路上』看到他，轉告他要是敢再靠近我一步，我就砍下他的腦袋！」")
            remove_answer("Gorn")
        elseif var_0001 == "冥想靜修院" then
            add_dialogue("「沒錯，我為冥想靜修院效力。」")
            add_dialogue("「而且我只為『他』效力。『他』不希望你出現在這裡。我只給你一次轉身離開的機會。」")
            add_dialogue("「你到底走不走？」")
            if select_option() then
                add_dialogue("「照做，我便饒你一命！」她緊盯著你轉身離去。")
                set_schedule_type(128, 7) --- Guess: Sets object behavior
                abort()
            else
                add_dialogue("她見你神情堅毅、下定決心，便點了點頭。「那就受死吧，愚蠢的傢伙！」")
                set_schedule_type(128, 0) --- Guess: Sets object behavior
                abort()
            end
        elseif var_0001 == "告辭" then
            break
        end
    end
    add_dialogue("「滾開！」")
    set_schedule_type(128, 7) --- Guess: Sets object behavior
end