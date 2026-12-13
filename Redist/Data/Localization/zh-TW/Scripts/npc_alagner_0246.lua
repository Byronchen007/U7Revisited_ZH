--- Best guess: Manages Alagner's dialogue in New Magincia, a sage investigating The Fellowship's corruption, requiring proof of knowledge to lend his notebook.
function npc_alagner_0246(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(246)
        var_0000 = get_player_name()
        var_0001 = is_player_wearing_fellowship_medallion()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(307) and not get_flag(406) then
            add_answer({"筆記本", "幽光"})
        end
        if get_flag(406) then
            add_answer("答案")
        end
        if not get_flag(393) then
            add_dialogue("你看見一位身材魁梧的男子，周身散發著近乎狡黠卻又博學多聞的氣息。")
            set_flag(393, true)
        else
            add_dialogue("「又見面了，」Alagner 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("這位賢者微笑著點了點頭。「吾名 Alagner。請問閣下尊姓大名？」")
                save_answers()
                var_0002 = utility_select_option_string_1035({"聖者", var_0000})
                if var_0002 == var_0000 then
                    add_dialogue("「原來如此。幸會。請回吧，我很忙。」")
                    return
                elseif var_0002 == "聖者" then
                    add_dialogue("Alagner 雙眼圓睜。")
                    add_dialogue("「老天在上！我認得你！這真是莫大的榮幸！不知有何能為你效勞之處？」")
                    restore_answers()
                    remove_answer("姓名")
                end
            elseif answer == "職業" then
                add_dialogue("「我的志業——或者該說，我的宿命——便是學習並通曉世間萬物。我來到 New Magincia 建立自己的工坊，正是為了實現此志。」")
                add_answer({"工坊", "New Magincia"})
            elseif answer == "New Magincia" then
                add_dialogue("賢者嘆了口氣。「我離開不列顛尼亞本土，來到這片相對寧靜祥和的 New Magincia。我在這兒很滿足，因為這裡與世隔絕，遠離了……眼下正在不列顛尼亞蔓延的污穢與腐敗。沒多少人看清了這一點。」")
                remove_answer("New Magincia")
                add_answer("腐敗")
            elseif answer == "工坊" then
                add_dialogue("「這兒便是我的工坊。我在這研讀書籍與文獻，偶爾也會發明些小玩意，譬如這顆水晶球。」")
                remove_answer("工坊")
                add_answer("水晶球")
            elseif answer == "水晶球" then
                add_dialogue("「這是一件用來記錄影像的器具。若我忘了某項實驗的步驟或流程，只要凝視這顆水晶球，便能重現昨日發生之事。請隨意使用吧，你會看到我昨天都在做些什麼。」")
                remove_answer("水晶球")
            elseif answer == "幽光" then
                add_dialogue("「牠們是來自異次元的生物，性情格外超然冷漠。你或許以為牠們是你的朋友，但牠們很可能會替別人暗中監視著你！牠們對善惡毫無忠誠可言——牠們只在乎獲取資訊——至於獲取的手段，有時光明正大，有時則未必。」")
                remove_answer("幽光")
            elseif answer == "腐敗" then
                add_dialogue("「不列顛尼亞的人民正變得敷衍怠惰。他們不再追求真知，不再敬重這片土地，也不再尊重彼此。大地的資源遭到肆意揮霍，礦工們甚至拿危險的藥材做實驗。這片大地上籠罩著一股邪惡，而我並不確定這股邪惡是否源自人民本身。」")
                remove_answer("腐敗")
                add_answer({"邪惡", "真知"})
            elseif answer == "真知" then
                add_dialogue("「唯有無上真知，方能通往真正的圓滿。」")
                remove_answer("真知")
            elseif answer == "邪惡" then
                if var_0001 then
                    add_dialogue("「我看得出你是友誼會的成員。你必定還不了解他們的底細，否則你絕不會加入他們！」")
                    add_answer("臥底")
                else
                    add_dialogue("「想必你如今也聽說過友誼會了吧。」")
                    add_answer("懷疑")
                end
                add_dialogue("「他們狡猾且表裡不一。我正設法搜集證據來揭穿這一點。」")
                remove_answer("邪惡")
                add_answer("證據")
            elseif answer == "證據" then
                add_dialogue("「我正將這些情報記錄在我的筆記本裡。」")
                remove_answer("證據")
                add_answer({"筆記本", "情報"})
            elseif answer == "情報" then
                add_dialogue("「這一切全都記載在那本筆記本中。」")
                remove_answer("情報")
            elseif answer == "臥底" then
                add_dialogue("「你加入友誼會是為了探究他們的底細？你也對他們心存懷疑嗎？或許你的深思遠慮遠超我所想。看來我們正朝著同一個目標前進。」")
                remove_answer("臥底")
            elseif answer == "懷疑" then
                add_dialogue("「你懷疑友誼會暗藏不軌？太好了！你果然敏銳過人！或許我們正朝著同一個目標前進！」")
                remove_answer("懷疑")
            elseif answer == "筆記本" then
                add_dialogue("「它與我其他珍貴的知識典藏一同藏在安全之處。」")
                if get_flag(307) and not get_flag(406) then
                    add_dialogue("你向 Alagner 表示希望能借閱那本筆記本，他靜靜聽著。")
                    add_dialogue("「既然你身負崇高的使命，只要你立誓定會歸還，並證明你確實渴求學習這世間的真知，我倒是可以破例借你一閱。」")
                    add_answer("學習")
                end
                remove_answer("筆記本")
            elseif answer == "學習" then
                add_dialogue("「很好。那麼你可知曉關於『生與死』之問的答案？」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    if get_flag(406) then
                        npc_sage_notebook_key_0832()
                    else
                        add_dialogue("「我並不認為你知曉。」")
                    end
                else
                    add_dialogue("「不，你當然不知道。」")
                end
                if not get_flag(380) then
                    add_dialogue("「唯有已逝離此世的亡魂方能洞悉此事。去尋訪『受折磨者』的幽魂，向他請教生與死之問的答案。待你帶著正確的答案歸來，我便相信你是真心求道之人。唯有如此，我才允許你借走筆記本。」")
                    add_answer("受折磨者")
                    set_flag(380, true)
                end
                remove_answer("學習")
            elseif answer == "受折磨者" then
                add_dialogue("「唉，他是個可憐的亡魂，注定世世代代在自己的居所中徘徊。」")
                remove_answer("受折磨者")
                add_answer("居所")
            elseif answer == "居所" then
                add_dialogue("「去 Skara Brae 找他吧。但務必小心，那裡凶險萬分。我還得提醒你，必須施展通靈法術才能與島上的任何對象交談。他們全都是不死亡靈。」")
                remove_answer("居所")
            elseif answer == "答案" then
                add_dialogue("「你已經與受折磨者交談過，並得知生與死之問的答案了嗎？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("「那麼，答案究竟是什麼？」")
                    npc_sage_notebook_key_0832()
                else
                    add_dialogue("「在完成此事之前，別來找我。」")
                end
                remove_answer("答案")
            elseif answer == "告辭" then
                add_dialogue("「珍重再見，願你的旅途收穫豐碩。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(246)
    end
    return
end