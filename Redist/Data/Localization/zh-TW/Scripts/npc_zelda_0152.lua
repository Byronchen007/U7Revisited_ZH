--- Best guess: Handles dialogue with Zelda, the Lycaeum advisor in Moonglow, discussing her role, the library, and her feelings for Brion and Nelson, including a romance quest.
function npc_zelda_0152(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(152)
        var_0000 = get_player_name() --- Guess: Gets player info
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = is_player_female()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(506) then
            add_dialogue("你看到一名女子正以冰冷的目光迎上你的視線。")
            set_flag(506, true)
        else
            add_dialogue("「你現在又有什麼事？」")
            if get_flag(475) then
                add_answer("Brion 的心意")
            end
            if get_flag(476) then
                add_answer("Nelson 的心意")
            end
        end
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我叫 Zelda。」")
                remove_answer("姓名")
                if get_flag(475) then
                    add_answer("Brion 的心意")
                end
                if get_flag(476) then
                    add_answer("Nelson 的心意")
                end
            elseif var_0004 == "職業" then
                add_dialogue("「我是 Lycaeum 的顧問。」")
                add_answer({"顧問", "Lycaeum"})
                if get_flag(502) then
                    add_answer("東北海域")
                end
            elseif var_0004 == "Lycaeum" then
                add_dialogue("她翻了個白眼。「Lycaeum 就是你現在所站立的這座建築。它是一座旨在收藏豐富知識的偉大圖書館。雖然這座建築的外觀在過去兩百年間有所改變，但求學問道的本質始終未變。」")
                remove_answer("Lycaeum")
            elseif var_0004 == "顧問" then
                add_dialogue("「是的，」她說道。「我的工作是管理與規範 Lycaeum 內的各項活動。而且，」她補充道，「在 Moonglow 的居民需要時，為他們提供協助！」")
                remove_answer("顧問")
                add_answer({"鎮民", "活動"})
            elseif var_0004 == "活動" then
                add_dialogue("「我負責維護閱覽區以及引進新書。此外，我也協助安排 Jillian 授課時的特別小組課程，並籌劃寓教於樂的活動項目。」")
                remove_answer("活動")
                if not var_0002 then
                    add_answer("Jillian")
                end
            elseif var_0004 == "東北海域" then
                add_dialogue("「我可沒時間應付這些瑣碎的地理問題。自己去查地圖集！」")
                remove_answer("東北海域")
            elseif var_0004 == "鎮民" then
                add_dialogue("「我實在沒什麼時間談這個，」她嘆了口氣。「稱得上熟識的，我只認識 Lycaeum 的館長和他的雙胞胎兄弟 Brion。那位訓練師也在 Lycaeum 這裡研讀。」她抬頭望向天花板，彷彿正在念著頭頂上一份看不見的名單。")
                add_dialogue("「關於 Penumbra 的事你已經知道了。Mariah 也在這裡。如果你想知道友誼會成員的消息，就去問那裡的書記吧。不然的話，」她冷冷地看著你，「請讓我回去履行我的職責。」接著她彷彿突然想到似地補充道：「還有，說話小聲點。大家正在讀書呢。」")
                add_answer({"Penumbra", "Brion", "Lycaeum 館長", "Mariah"})
                if not var_0002 then
                    add_answer("訓練師")
                end
                remove_answer("鎮民")
            elseif var_0004 == "Mariah" then
                add_dialogue("「嗯，聽說她過去曾是位造詣高深的法師，但在我看來，她不過是個整天四處遊蕩、逢家具就誇讚的女人罷了。你要是想跟她說話自便，但我很懷疑你能不能聽懂她的話。還有，找她的時候別把書架弄亂了！」")
                remove_answer("Mariah")
            elseif var_0004 == {"訓練師", "Jillian"} then
                add_dialogue("「Jillian？她非常循規蹈矩，既安靜又整潔。我相信她是位優秀的學者。如果你要去找她，小心別碰倒了書架。剛到了一批新書，我還沒全部上架完呢。」")
                remove_answer({"訓練師", "Jillian"})
                var_0002 = true
                add_answer("新書")
            elseif var_0004 == "新書" then
                add_dialogue("「是的，不久前剛到貨，其中包括最近重新被發掘出來的 DeMaria 與 Spector 的著作抄本——《聖者歷險記》。只要你別製造太多騷動，我倒是推薦你去看看。」")
                remove_answer("新書")
                add_answer("聖者歷險記")
            elseif var_0004 == "聖者歷險記" then
                add_dialogue("「如果我告訴你這最後一件事，你就會離開並讓我回去工作了嗎？」")
                if var_0003 then
                    var_0005 = "她"
                else
                    var_0005 = "他"
                end
                var_0006 = select_option()
                if var_0006 then
                    add_dialogue("「我們是在地下室最深處發現這本典籍的。我們無法驗證其內容的準確性，但我們注意到書中的許多事件，與不列顛尼亞近年來的歷史頗有吻合之處。」")
                    add_dialogue("「這本書是聖者日記的抄本，寫於約兩百年前 " .. var_0005 .. " 最近一次造訪不列顛尼亞之時。當然，」她冷笑著說，「書中還有其他人加上的註解。」")
                    add_dialogue("「它最近才出版問世，好讓普羅大眾獲得更多的勇氣與信心。」")
                    add_dialogue("「那麼，告辭了。」")
                    abort()
                else
                    add_dialogue("「好吧。」")
                    abort()
                end
            elseif var_0004 == "Penumbra" then
                if var_0003 then
                    var_0007 = "她"
                else
                    var_0007 = "他"
                end
                add_dialogue("她搖了搖頭，低聲嘟囔著：「為何 " .. var_0007 .. " 要這樣浪費我的時間？」她抬起頭看著你，說道：「Penumbra 是兩百年前讓自己陷入沉睡的賢者。傳言只有聖者才能喚醒她。」")
                remove_answer("Penumbra")
            elseif var_0004 == "Lycaeum 館長" then
                add_dialogue("「Nelson 非常稱職，雖然性格有些古怪。我真希望他能克制一下，別再向每個進來的人炫耀他那堆小玩意兒的收藏了。每次都弄得一陣雞飛狗跳。」")
                remove_answer("Lycaeum 館長")
            elseif var_0004 == "Brion" then
                add_dialogue("她冰冷的神情融化開來。「Brion，」她微笑著說，「思想非常開明，又充滿理想主義。他對星象天體瞭若指掌。」她抬頭望向天空，刻意強調了『天體』二字。「我覺得他非常迷人。可是，我不知道該如何向他表達我的心意。」她害羞地轉過頭去。")
                add_dialogue("「除非，或許 " .. var_0001 .. " 願意幫我這個忙？」她滿懷希望地問道。「你願意替我去轉告他嗎， " .. var_0001 .. "?\"")
                var_0008 = select_option()
                if var_0008 then
                    add_dialogue("「謝謝你， " .. var_0001 .. "。謝謝你。」她臉紅了。")
                    var_0009 = add_party_items(0, 6, 359, 340, 1) --- Guess: Deducts item and checks inventory
                    if var_0009 then
                        add_dialogue("「為了答謝你的好意，我要把這瓶白色藥水送給你，這是我以前整理地下室時找到的。」")
                    end
                    set_flag(474, true)
                    remove_answer("Brion")
                else
                    add_dialogue("她冰冷的目光再次回到臉上。「隨便你。」")
                    abort()
                end
            elseif var_0004 == "Brion 的心意" then
                add_dialogue("她低頭沉默了片刻。「我就知道會這樣。」當她再次抬起頭時，眼眶裡泛著淚光。「還是謝謝你替我試過了。」")
                abort()
            elseif var_0004 == "Nelson 的心意" then
                add_dialogue("「Nelson？我從來沒認真想過他。」她聳了聳肩。「嗯，我想退而求其次倒也算不上太壞的選擇。我會試試看的。」她微笑著說。")
                set_flag(483, true)
                utility_set_party_quest_prop8_1041(20) --- Guess: Triggers quest event
                remove_answer("Nelson 的心意")
                if not get_flag(474) then
                    add_answer("退而求其次")
                end
            elseif var_0004 == "退而求其次" then
                add_dialogue("「嗯，我覺得他的兄弟 Brion 確實很有魅力嘛。」")
                remove_answer("退而求其次")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心。」")
    elseif eventid == 0 then
        abort()
    end
end