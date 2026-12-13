--- Best guess: Manages Sullivan's dialogue in Buccaneer's Den, a jailed Fellowship member who impersonated the Avatar, revealing insights about the organization.
function npc_sullivan_0220(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid == 1 then
        switch_talk_to(220)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = npc_id_in_party(240)
        var_0003 = npc_id_in_party(154)
        var_0004 = false
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if get_flag(738) then
            add_dialogue("「承蒙你好心將我從牢房釋放。我這就回去過我從前的日子啦。祝你順心！」")
            return
        end
        var_0005 = get_npc_name(220)
        set_schedule_type(220, 15)
        if not get_flag(706) then
            add_dialogue("牢房裡的男子掛著燦爛無比的笑容向你致意。")
            set_flag(706, true)
        else
            add_dialogue("「哎呀，你好啊， " .. var_0000 .. "。在這美好的一天，我有何能為你效勞之處？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「在下 Sullivan， " .. var_0000 .. "，」他和悅地說道。「請問閣下是？」")
                var_0006 = "聖者"
                var_0007 = utility_select_option_string_1035({var_0000, var_0006, var_0001})
                if var_0007 == var_0001 then
                    add_dialogue("「幸會幸會， " .. var_0001 .. "。」他伸手想與你握手，卻被鐵欄杆擋了下來。")
                    add_dialogue("「啊，真抱歉， " .. var_0000 .. "。就當我們已經握過手了吧。」")
                elseif var_0007 == var_0000 then
                    add_dialogue("「當然， " .. var_0000 .. "。我明白了。」他微笑道。")
                elseif var_0007 == var_0006 then
                    add_dialogue("「哦，原來如此。哎呀……」他聳了聳肩。")
                    add_answer("哎呀")
                end
            elseif answer == "職業" then
                add_dialogue("「嗯，老實說， " .. var_0000 .. "，我目前沒有差事。不過有段時間，我倒是個行竊的無賴。」")
                add_answer("無賴")
            elseif answer == "友誼會" then
                add_dialogue("「那真是群了不起的人物， " .. var_0000 .. "。我們將指引與繁榮散播給居住在這片美麗國度的人民。當然，眼下我的同袍們對我有點……不太高興。」")
                if var_0002 then
                    add_dialogue("*")
                    second_speaker(240, 0, "「這話未免太輕描淡寫了吧！」")
                end
                remove_answer("友誼會")
                add_answer({"不太高興", "繁榮", "指引"})
            elseif answer == "指引" then
                add_dialogue("「友誼會教導人們像綿羊一樣順從他們的領袖。你還能想到比這更好的指引嗎？」")
                remove_answer("指引")
            elseif answer == "繁榮" then
                add_dialogue("「當會員舉止合宜、遵循指示云云，他——或她——就能聽見教人如何在博戲中贏錢的『內在之聲』。這正是我入會的理由！」他咧嘴大笑。")
                add_dialogue("「只不過，我至今還沒聽見過那個聲音。」")
                remove_answer("繁榮")
            elseif answer == "不太高興" then
                add_dialogue("「嗯，看來我還不夠努力，配不上我從樓上錢箱裡……『借』來的那筆款項。」")
                remove_answer("不太高興")
                add_answer({"借款", "配得上"})
            elseif answer == "配得上" then
                add_dialogue("他盡力朝你傾身靠近。或許是他這輩子頭一遭，神情變得嚴肅起來。「其實，配不配得上是個相對的說法。我終於領悟到——白天在刑架上待好幾個鐘頭，確實讓人有不少時間可以好好思考——友誼會的真面目。Batlin、Abraham 還有 Danag，他們全都大錯特錯。」")
                add_dialogue("等守護者親臨不列顛尼亞之時，我毫不懷疑他會把所有人都一併除掉，包括友誼會的領袖們。」他又露出了笑容。")
                add_dialogue("「正因如此，我才決定趁著大夥兒都還沒喪命前，趕緊從友誼會和不列顛尼亞撈盡好處。」")
                remove_answer("配得上")
                if not var_0004 then
                    add_answer("刑架")
                end
            elseif answer == "借款" then
                add_dialogue("「這個嘛……我終究是打算還錢的。我只是需要本錢去博戲裡贏更多錢罷了。」")
                remove_answer("借款")
            elseif answer == "哎呀" then
                if var_0002 then
                    second_speaker(240, 0, "「這蠢貨的意思是，他以前常穿上戲服假冒你的身分，企圖從店家那裡騙取貨物。」")
                    add_dialogue("「千真萬確，聖者。這招實在太管用了。老實講，真是不像話。我本不該得逞的，事實上，我現在也正為此受到應有的懲戒。」")
                else
                    add_dialogue("「哦，沒什麼，就是我前陣子一直在假冒你的身分，去向店主拿東西不付錢。嗯，其實是『曾經』這麼幹過。現在我正為此受到應有的懲戒。」")
                end
                if var_0003 then
                    add_dialogue("*")
                    second_speaker(154, 0, "「多謝你了。」")
                    add_dialogue("「別客氣。」他點了點頭。")
                end
                remove_answer("哎呀")
            elseif answer == "無賴" then
                add_dialogue("「嗯，在被抓到之前，我走遍不列顛尼亞的大街小巷，挨家挨戶地假扮成『聖者』。店主們個個都樂意至極地奉上各式各樣的贈禮。你的日子過得可真舒坦呀， " .. var_0000 .. ".\"")
                if var_0002 then
                    add_dialogue("*")
                    second_speaker(240, 0, "「問問他關於稅金的事， " .. var_0000 .. ".\"")
                    add_answer("稅金")
                end
                add_answer("贈禮")
                remove_answer("無賴")
            elseif answer == "贈禮" then
                add_dialogue("「哦，只要我開口要的都有——武器、護甲、糧食、法術捲軸。當然，那些法術對我來說沒什麼實際用處，但不管怎樣，能免費弄到手總歸是件美事。」")
                remove_answer("贈禮")
            elseif answer == "稅金" then
                add_dialogue("他微笑起來。")
                add_dialogue("「不列顛尼亞稅務委員會為了替政府籌措財源而立了一項稅捐。我不想繳錢，」他聳聳肩，「所以就沒繳。然後理所當然地，」他露齒一笑，「現在他們就三不五時把我架上那張做工精良的刑架囉。」")
                add_dialogue("他伸長脖子，端詳著那塊木板。")
                add_dialogue("「工藝非常精湛。」他點頭讚嘆。「的確，這絕對是我這輩子見過最棒的刑架！」")
                remove_answer("稅金")
                if not var_0004 then
                    add_answer("刑架")
                end
            elseif answer == "刑架" then
                add_dialogue("「那難道不是你見過最頂尖的刑架嗎？手藝鬼斧神工，細節美不勝收啊。」")
                var_0004 = true
                remove_answer("刑架")
            elseif answer == "告辭" then
                add_dialogue("「祝你日日順心， " .. var_0000 .. "。很快就會在地面上再見的！」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(220)
    end
    return
end