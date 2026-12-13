--- Best guess: Manages Eldroth's dialogue in Vesper, a provisioner and counselor offering quirky advice and insights on town residents.
function npc_eldroth_0206(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(206)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_type(get_npc_name(206))
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(651) then
            add_dialogue("一位衣著整潔、儀表堂堂且和藹可親的男子站在你面前。")
            set_flag(651, true)
        else
            add_dialogue("「你好，\" .. var_0000 .. \"。請問有什麼能為你效勞的嗎？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("他對你微笑。「啊，太好了。你不怕發問。記住，這世上沒有愚蠢的問題，只有笨問題。我叫 Eldroth，\" .. var_0000 .. \"。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我的朋友，我是一名補給商。若容我自誇幾句，我同時也是 Vesper 的顧問。也許有朝一日我能給你一些忠告，\" .. var_0000 .. \"。因為記住，那些沒殺死我們的，會讓我們受傷。」")
                add_answer({"買賣", "Vesper"})
            elseif answer == "買賣" then
                remove_answer("買賣")
                if var_0001 == 7 then
                    add_dialogue("「你想買東西。好極了。但記住，省下一枚金幣，就是少花一枚金幣。」")
                    utility_merchant_transaction_0890()
                else
                    add_dialogue("「也許你可以等到我的店開門再來，\" .. var_0000 .. \"。」")
                end
            elseif answer == "Vesper" then
                add_dialogue("「沒錯，\" .. var_0000 .. \"，這座城鎮裡滿是美好的人們，我曾給過他們許多忠告。」")
                add_answer({"忠告", "鎮民"})
                remove_answer("Vesper")
            elseif answer == "忠告" then
                add_dialogue("「早睡早起，會讓 Jack 變成一個蠢小子。」")
                remove_answer("忠告")
            elseif answer == "鎮民" then
                add_dialogue("「你想打聽誰的事？Auston？那些石像鬼？Liana？Cador？還是 Yongi？」")
                save_answers()
                add_answer({"沒有人", "Cador", "Yongi", "Liana", "石像鬼", "Auston"})
                remove_answer("鎮民")
            elseif answer == "Liana" then
                add_dialogue("「Liana 是個非常優秀的年輕女子，在鎮公所擔任書記。」")
                remove_answer("Liana")
            elseif answer == "Yongi" then
                add_dialogue("「他是『滑翔砂囊』的酒保。」他停頓了一下，搖搖頭，接著更正自己。「我的意思是『琳德蜥蜴』，」他皺起眉頭。「不，是『鍍金蜥蜴』酒館。對，就是那間！」")
                remove_answer("Yongi")
            elseif answer == "Cador" then
                add_dialogue("「Cador 負責管理礦坑。他和妻子 Yvella 有個可愛的女兒，名叫 Catherine。」")
                remove_answer("Cador")
            elseif answer == "Auston" then
                add_dialogue("「鎮長嗎？我還以為你現在已經見過他了，\" .. var_0000 .. \"。他的政績非常出色。你可能不知道，」他臉紅了起來，「其實是我建議他出來競選這個職位的。」")
                remove_answer("Auston")
            elseif answer == "石像鬼" then
                add_dialogue("「我擔心他們會發動叛亂。我知道 Auston 也有同樣的顧慮，因為就在不久前他曾來找我，請教我該如何為這種突發事件做準備。我要像警告他一樣警告你。永遠記住，\" .. var_0000 .. \"，最好的防禦就是良好的防禦！」")
                remove_answer("石像鬼")
            elseif answer == "沒有人" then
                restore_answers()
                remove_answer("鎮民")
            elseif answer == "告辭" then
                add_dialogue("「珍重再見，\" .. var_0000 .. \"。永遠別忘了，下雨的時候草總是比較綠。」")
                break
            end
        end
    elseif eventid == 0 then
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(206))
        var_0003 = random(4, 1)
        if var_0002 >= 2 and var_0002 <= 6 and (var_0001 == 7 or var_0001 == 5) then
            if var_0003 == 1 then
                var_0004 = "「及時縫一針，只會多費一條線。」"
            elseif var_0003 == 2 then
                var_0004 = "「打不著人的時候，千萬別動手。」"
            elseif var_0003 == 3 then
                var_0004 = "「早起的鳥兒最先醒來。」"
            elseif var_0004 == 4 then
                var_0004 = "「抓在手裡的鳥會拼命扭動。」"
            end
            bark(206, var_0004)
        end
    end
    return
end