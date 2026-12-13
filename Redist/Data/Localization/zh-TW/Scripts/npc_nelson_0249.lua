--- Best guess: Manages Nelson's dialogue in Moonglow's Lycaeum, discussing his assistant Zelda's feelings, the North East sea, and showing off scholarly items.
function npc_nelson_0249(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013

    if eventid == 1 then
        switch_talk_to(249)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(505) then
            add_dialogue("你看見一位學者模樣、神情友善的男子。")
            set_flag(505, true)
            set_flag(503, true)
        else
            add_dialogue("「向你致敬， " .. var_0000 .. ".\"")
            if get_flag(502) then
                add_answer("東北海域")
            end
            if get_flag(483) then
                add_answer("Zelda 的答覆")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「你可以稱呼我為 Nelson。」")
                remove_answer("姓名")
                if get_flag(502) then
                    add_answer("東北海域")
                end
            elseif answer == "職業" then
                add_dialogue("「我是這座 Moonglow 學園的院長，不過，」他湊近你身旁壓低聲音，「大部分的事務其實都是我的助手 Zelda 在打理的。」")
                add_answer({"Zelda", "Moonglow"})
            elseif answer == "Zelda" then
                add_dialogue("「她是位極為出色的助手。學園從未像現在這般井井有條。不過，我總覺得她有些過於嚴厲了，而且，」他又湊近了些，「我覺得她真是美若天仙。」")
                add_answer({"美麗", "嚴厲"})
                remove_answer("Zelda")
            elseif answer == "東北海域" then
                add_dialogue("「我曾聽聞過關於一座島嶼的傳言，但恐怕對此一無所知。你不妨去問問 Jillian——她對那一帶應該略有所聞。」")
                remove_answer("東北海域")
            elseif answer == "嚴厲" then
                add_dialogue("「為了確保這座學府內的各項事務順利運作，她投入了極大的心血與時間。而且，」他補充道，「一旦事情出差錯，她都會非常往心裡去！」")
                remove_answer("嚴厲")
            elseif answer == "美麗" then
                add_dialogue("「你不覺得嗎？每當她動人的身影從旁經過，我總是臉紅心跳。但是！」他豎起食指，「我擔心她對我並無同樣的情意。況且她實在太過嚴肅，讓我根本不敢貿然向她表白。」")
                set_flag(476, true)
                if get_flag(474) then
                    add_answer("Zelda 的心意")
                end
                remove_answer("美麗")
            elseif answer == "Moonglow" then
                add_dialogue("「我熱愛這座島嶼和這裡的人們。尤其是這裡的人們。」")
                add_answer("居民")
                remove_answer("Moonglow")
            elseif answer == "居民" then
                add_dialogue("「你見過我的雙胞胎兄弟了嗎？他是這裡天文台的負責人。另外，你在學園的某處還能找到 Mariah。只可惜，她這裡不太靈光。」他輕觸了一下自己的腦袋。")
                add_dialogue("「賢者 Jillian 也在這座學園裡研習。若想打聽 Moonglow 其他居民的消息，去找友善無賴酒館的酒保準沒錯。島上的居民，Phearcy 幾乎無人不曉。」")
                add_dialogue("「喔，還有，你可別忘了 Penumbra 的傳說。兩百年前，她施法讓自己陷入了沉睡之中。現在想想， " .. var_0000 .. "，你正是她預言中會喚醒她的人。」")
                add_dialogue("「還是快些動身吧， " .. var_0001 .. "，」他輕聲笑道。")
                remove_answer("居民")
                add_answer({"Penumbra", "Phearcy", "Jillian", "Mariah", "雙胞胎兄弟"})
            elseif answer == "雙胞胎兄弟" then
                add_dialogue("「他名叫 Brion。人們常常把我們倆認錯，但我覺得我們一點也不像——俊俏的長相『和』聰明的腦袋全讓他一個人占去了！」")
                remove_answer("雙胞胎兄弟")
            elseif answer == "Mariah" then
                add_dialogue("「她曾是位造詣深厚的法師，但自從施法者們紛紛開始喪失……呃……心智以來，她也步上了後塵。」")
                remove_answer("Mariah")
            elseif answer == "Jillian" then
                add_dialogue("「她鮮少有時間接待訪客，但我知道她偶爾還是會收學生的。」")
                remove_answer("Jillian")
            elseif answer == "Phearcy" then
                add_dialogue("「那傢伙總是緊盯著政壇風向——或者該說，街坊八卦，」他咧嘴笑道。「你若想打聽 Moonglow 某位居民的底細，找他準沒錯。」")
                remove_answer("Phearcy")
            elseif answer == "Penumbra" then
                add_dialogue("「說來奇特，從來沒有人找出過進入她屋子的方法。我想門上那些神祕的銘文，需要將特定的物品擺放在牌匾旁才能開啟。」")
                remove_answer("Penumbra")
            elseif answer == "Zelda 的答覆" then
                add_dialogue("他露出燦爛的笑容。「這真是她的答覆嗎？我真是高興得無以復加！謝謝你， " .. var_0000 .. "，感謝你帶來這般令人欣喜的消息。」")
                remove_answer("Zelda 的答覆")
            elseif answer == "Zelda 的心意" then
                add_dialogue("「喔……那好吧，」他故作灑脫地聳了聳肩。「反正她本來也沒那麼重要。」")
                remove_answer("Zelda 的心意")
            elseif answer == "告辭" then
                if not get_flag(484) and not get_flag(485) and not get_flag(486) and not get_flag(487) then
                    add_dialogue("「日安， " .. var_0001 .. "。這座學園的各處你當然都可以自由出入。」")
                    return
                else
                    add_dialogue("「你當然可以自由參觀這棟建築。但在此之前，」他笑著說，「讓我先向你展示我的……」")
                    save_answers()
                    add_answer({"再看看", "書籍", "羽毛筆座", "書籤", "閱書架"})
                end
            elseif answer == "閱書架" then
                var_0002 = find_nearest(1, 697, 356)
                if var_0002 then
                    add_dialogue("「這座實心黃銅閱書架附有成套的懸垂式燭台，專供深夜研讀典籍之用。這可是我親自發明的呢。」")
                else
                    add_dialogue("「剛才明明還在這兒的……」他抓了抓下巴。「算了，沒事。」")
                end
                remove_answer("閱書架")
                set_flag(484, true)
            elseif answer == "書籤" then
                var_0003 = false
                for i = 1, 5 do
                    var_0004 = find_nearby(0, 20, 675, objectref)
                    var_0007 = get_object_frame(var_0004)
                    if var_0007 == 4 then
                        var_0003 = true
                        break
                    end
                end
                if var_0003 then
                    add_dialogue("「這件寶貝，」他拿起一片楓葉造型的純金書籤說道，「是我當年在一場拍賣會上只花了半價就買下來的。」")
                else
                    add_dialogue("他看起來十分惱火。「我就知道總有一天會被人偷走，」他氣憤地說道。")
                    add_dialogue("「我真不該逢人就拿出來炫耀的。」")
                end
                remove_answer("書籤")
                set_flag(485, true)
            elseif answer == "羽毛筆座" then
                var_0008 = false
                var_000C = false
                for i = 1, 5 do
                    var_0009 = find_nearby(0, 20, 675, objectref)
                    var_0007 = get_object_frame(var_0009)
                    if var_0007 == 3 then
                        var_0008 = true
                        break
                    end
                end
                for i = 1, 5 do
                    var_000D = find_nearby(0, 20, 675, objectref)
                    var_0007 = get_object_frame(var_000D)
                    if var_0007 == 5 then
                        var_000C = true
                        break
                    end
                end
                if var_0008 then
                    if var_000C then
                        add_dialogue("他向你展示一個蛇形的橡木羽毛筆座，以及與之成對的卷軸拆封刀。「這是我途經——你肯定猜得到——Serpent's Hold 時收購的。」")
                    else
                        add_dialogue("他向你展示一個蛇形的橡木羽毛筆座。「這是我途經——你肯定猜得到——Serpent's Hold 時收購的。可是，」他顯得有些困惑，「我敢發誓原本配對的拆信刀也放在這裡才對。真奇怪。」")
                    end
                else
                    add_dialogue("「羽毛筆座不見了？」他驚呼道。「那那個……又去哪了……」他似乎正在四處翻找著什麼。")
                    add_dialogue("「連配對的卷軸拆封刀也一起失蹤了！」")
                end
                remove_answer("羽毛筆座")
                set_flag(486, true)
            elseif answer == "書籍" then
                var_0010 = false
                for i = 1, 5 do
                    var_0011 = find_nearby(0, 20, 675, objectref)
                    var_0010 = get_object_quality(var_0011)
                    if var_0010 == 4 then
                        var_0010 = true
                        break
                    end
                end
                if var_0010 then
                    add_dialogue("他小心翼翼地拿出一本皮面精裝的厚重典籍，從長袍裡掏出手帕，一絲不苟地拭去上頭的灰塵。")
                    add_dialogue("「這可是不列顛王陛下親自贈予我的。瞧，這還是初版呢。」")
                    add_dialogue("他小心放在你掌心中的書本極為古老，書名上的金箔燙字幾乎已磨損殆盡。你將書本轉正，勉強能辨認出書名：「異鄉異客。」")
                else
                    add_dialogue("「不在這兒……算了，一定是 Zelda 把它放回書架上了。」他嘆了口氣。")
                end
                remove_answer("書籍")
                set_flag(487, true)
            elseif answer == "再看看" then
                restore_answers()
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(249)
    end
    return
end