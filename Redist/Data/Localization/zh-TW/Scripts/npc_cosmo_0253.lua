--- Best guess: Manages Cosmo's dialogue, a naive warrior in a dungeon seeking a unicorn to prove his virginity to his betrothed, Ophelia, with companions mocking his quest.
function npc_cosmo_0253(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(253)
        var_0000 = get_lord_or_lady()
        var_0001 = npc_id_in_party(252)
        var_0002 = npc_id_in_party(244)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(715) then
            add_dialogue("這名少年睜得大大的雙眼，似乎正顯露出他的天真單純。")
            set_flag(715, true)
        else
            add_dialogue("「嗨，你好啊， " .. var_0000 .. "，」Cosmo 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Cosmo， " .. var_0000 .. "，Ophelia 的未婚夫。」")
                set_flag(727, true)
                remove_answer("姓名")
                add_answer({"Ophelia", "婚約"})
            elseif answer == "職業" then
                add_dialogue("「我、呃，正在尋找某樣東西， " .. var_0000 .. ".\"")
                add_answer("尋找")
            elseif answer == "婚約" then
                add_dialogue("「沒錯， " .. var_0000 .. "，只要我一回到她絲滑般的懷抱，我們就會成親。」")
                if var_0002 then
                    add_dialogue("*")
                    second_speaker(244, 0, "「噢，拜託！」他翻了個白眼。")
                end
                remove_answer("婚約")
            elseif answer == "尋找" then
                add_dialogue("「這個嘛， " .. var_0000 .. "，這算是個有點私密的問題。」")
                if var_0002 then
                    add_dialogue("*")
                    second_speaker(244, 0, "「他正在尋找的東西啊， " .. var_0000 .. "，就是他的童貞！」")
                    add_dialogue("「那不是真的！」他漲紅了臉。")
                    add_dialogue("「我是在尋找一個方法來『證明』……我的童貞之身！」")
                    add_answer("證明")
                end
                add_answer("私事")
                remove_answer("尋找")
            elseif answer == "私事" then
                add_dialogue("「我……寧願……不談這件事， " .. var_0000 .. "，」他結結巴巴地說。")
                remove_answer("私事")
            elseif answer == "Ophelia" then
                add_dialogue("「她是全不列顛尼亞最美麗的女子。我至今仍難以相信她竟然答應嫁給我這介卑微的戰士。只要能留住她的芳心，就算要我走遍天涯海角，我也在所不惜！」")
                remove_answer("Ophelia")
            elseif answer == "證明" then
                add_dialogue("他低頭看著自己的腳尖。「Ophelia 小姐擔心我可能不夠……純潔。我這輩子一直在等待像她這樣的女子。難道她看不出我一直為婚姻守身如玉嗎？」")
                add_answer({"純潔", "守身如玉"})
                remove_answer("證明")
            elseif answer == "守身如玉" then
                add_dialogue("「你一定明白這其中的價值， " .. var_0000 .. "。如果我沒有克制自己不去做……嗯……你懂的，那就沒有女人會要我了。」")
                remove_answer("守身如玉")
            elseif answer == "純潔" then
                add_dialogue("「我必須向美麗的 Ophelia 證明我仍是處子之身。為此，我得證明獨角獸願意讓我觸摸牠。我和朋友們來這裡就是為了尋找這種生物，因為近來的傳說聲稱這座地牢裡就住著一隻。」")
                set_flag(736, true)
                if get_flag(720) then
                    add_answer("獨角獸拒絕了")
                end
                remove_answer("純潔")
            elseif answer == "獨角獸拒絕了" then
                add_dialogue("「你見過那隻獨角獸了？」他皺眉思索了片刻，但神情很快就舒展開來。")
                add_dialogue("「儘管如此，我還是會設法找到牠的。沒有什麼能阻止我回到摯愛 Ophelia 身邊。」")
                remove_answer("獨角獸拒絕了")
                set_flag(720, false)
            elseif answer == "告辭" then
                add_dialogue("「日安， " .. var_0000 .. "。要是你看到獨角獸，請叫牠等我一下。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_ambient_dialogue_0868()
    end
    return
end