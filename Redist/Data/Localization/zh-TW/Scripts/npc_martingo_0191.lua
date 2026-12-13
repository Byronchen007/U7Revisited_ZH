--- Best guess: Manages Martingo's dialogue in Spektran, a delusional sultan obsessed with his imaginary harem and secure vault containing the Ethereal Ring.
function npc_martingo_0191(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid == 1 then
        switch_talk_to(191)
        var_0000 = is_player_female()
        var_0001 = get_player_name()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(571) then
            add_answer("乙太之戒")
        end
        if not get_flag(598) then
            add_dialogue("你看見一名獨自一人的貴族，眼中閃爍著瘋狂的光芒。")
            add_dialogue("「你究竟是何方神聖？」那名男子問道。他的神情就像是個正在處理極為重要之事卻被打斷的人。")
            var_0002 = utility_select_option_string_1035({"我是聖者", var_0001})
            if var_0002 == var_0001 then
                add_dialogue("Martingo 與你握手，卻表現得毫無興趣。「真是令我欣喜若狂啊。」")
                add_dialogue("他轉向右側，對著空無一人的地方說道。")
                add_dialogue("「什麼？哦，真的嗎！我不覺得 \" .. var_0001 .. \" 看起來有多蠢笨。我們且走著瞧，不是嗎？」")
                add_dialogue("他轉回頭望向你，露齒而笑。")
            else
                add_dialogue("「你當然是了！而我還是 Mondain 的邪靈呢，特地回來禍亂整個不列顛尼亞。真好笑，你看起來一點也不像聖者——你看起來倒像個傻瓜。」")
                if var_0000 then
                    add_dialogue("「有什麼能為妳效勞的嗎，傻瓜小姐？」")
                else
                    add_dialogue("「有什麼能為你效勞的嗎，傻瓜先生？」")
                end
                add_dialogue("他轉向右側，對著空無一人的地方說道。")
                add_dialogue("「什麼？哦，真的嗎！妳覺得這個聖者看起來像是貨真價實的嗎？我對此表示懷疑，Lucinda。我非常懷疑。」")
                add_dialogue("他轉回頭望向你，露齒而笑。")
            end
            set_flag(598, true)
        else
            add_dialogue("「你想幹嘛？」Martingo 語氣挑釁地問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("那名貴族不耐煩地看著你。「我是 Martingo，Spektran 的蘇丹。這下你滿意了吧？」他翻了翻白眼，又轉向右側對著一名幻想中的人物低語：「我看我們遇上了一個無知之徒。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我就是 Spektran 的蘇丹！怎麼，你的腦袋只有豌豆那麼大嗎？不用回答，這只是個反問。」")
                if var_0000 then
                    add_dialogue("他轉向左側，對著空氣低語：「妳不覺得她的腦袋只有豌豆那麼大嗎？我就這麼覺得！」他與那位看不見的朋友一起狡黠地竊笑起來。")
                else
                    add_dialogue("他轉向左側，再次對著一名幻想中的人物低語：「妳不覺得他的腦袋只有豌豆那麼大嗎？我就這麼覺得！」他與那位看不見的朋友一起狡黠地竊笑起來。")
                end
                add_dialogue("接著，Martingo 拿出一根香蕉並開始剝皮。")
                add_answer({"香蕉", "Spektran", "蘇丹"})
            elseif answer == "蘇丹" then
                add_dialogue("「得了吧，別侮辱我的智慧。你肯定知道什麼是蘇丹！難道你看不見我的後宮佳麗嗎？」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    add_dialogue("「美極了，不是嗎？」")
                else
                    add_dialogue("Martingo 顯得一臉錯愕。「那你可得去檢查一下眼睛了！我身邊可是圍繞著十位……」他迅速環顧四周。「不，是——十一位——絕世美人！」")
                end
                add_dialogue("「我每天都會寵幸不同的一位。你無法想像當蘇丹究竟有多快活！」他傾身過去，親吻了一下看不見的臉頰。「今天，我正在寵幸 Lucinda。」他咧嘴大笑。")
                add_answer("Lucinda")
                if var_0000 then
                    add_dialogue("Martingo 色瞇瞇地上下打量著你。「唔……你有興趣加入我的後宮嗎？」")
                    var_0004 = ask_yes_no()
                    if var_0004 then
                        add_dialogue("你的回答讓 Martingo 大吃一驚。「你願意？」他緊張地四處張望。「哦，嗯，這件事我最好先去請教一下我的占星師。我晚點再給你答覆，好嗎？」")
                    else
                        add_dialogue("「真遺憾。」")
                    end
                end
                remove_answer("蘇丹")
            elseif answer == "Spektran" then
                add_dialogue("「就是你現在腳下踩著的這座島嶼！」他轉向左邊看不見的人低語道：「妳說得沒錯——這傢伙還真是個蠢蛋！」")
                add_dialogue("Martingo 轉回頭看向你。「正如我所說，我是這裡的蘇丹。這些子民全都是由我主宰。」他朝房間四周比劃了一下。")
                var_0005 = npc_id_in_party(1)
                if var_0005 then
                    second_speaker(1, 0, "Iolo 低聲對你說道：「這傢伙瘋得不輕。小心為上。」")
                end
                remove_answer("Spektran")
            elseif answer == "Lucinda" then
                add_dialogue("「她真美，不是嗎？」Martingo 傾身向前，把舌頭伸進一隻並不存在的耳朵裡。")
                remove_answer("Lucinda")
            elseif answer == "香蕉" then
                if not get_flag(600) then
                    add_dialogue("「哦，原諒我的失禮！你想吃根香蕉嗎？」")
                    var_0006 = ask_yes_no()
                    if var_0006 then
                        add_dialogue("「嗯，這得花你 3 枚金幣。還想要嗎？」")
                        var_0007 = ask_yes_no()
                        if var_0007 then
                            var_0008 = get_party_gold()
                            if var_0008 >= 3 then
                                var_0009 = add_party_items(true, 17, 359, 377, 1)
                                if var_0009 then
                                    add_dialogue("「拿去吧。」Martingo 遞給你一根香蕉並收下你的金幣。他轉向「Lucinda」低語道：「那個混蛋拿走了我最後一根香蕉！」")
                                    set_flag(600, true)
                                else
                                    add_dialogue("「你的腦袋裡裝的都是麥麩嗎！你連一根香蕉都裝不下了！」")
                                end
                            else
                                add_dialogue("「身無分文了是嗎？真可惜。」Martingo 嗤之以鼻。「哎呀，我得說，我可是富得流油呢。」")
                            end
                        else
                            add_dialogue("「那真是太好了，我只剩下最後一根了。」")
                        end
                    else
                        add_dialogue("「那真是太好了，我只剩下最後一根了。」")
                    end
                else
                    add_dialogue("「我早就把我最後一根香蕉賣給你了！」")
                end
                remove_answer("香蕉")
            elseif answer == "乙太之戒" then
                add_dialogue("Martingo 露出懷疑的神色。「你該不會是想偷走我的乙太之戒吧？」他轉向幻想中的朋友低語：「妳說得沒錯。我們的客人看起來就像是小偷。」他轉回頭對你微笑。「沒錯，我確實有一枚乙太之戒。那是我從石像鬼之王那裡買來的。他叫什麼名字來著？」他傾向右側那位看不見的同伴。「什麼？哦，對，Draxinusom。我一直都記得。」他轉回頭對你說：「它就鎖在我的金庫裡。」")
                remove_answer("乙太之戒")
                add_answer("金庫")
            elseif answer == "金庫" then
                add_dialogue("Martingo 雙眼發亮。「我的金庫是全不列顛尼亞防護最嚴密的金庫。沒有人，我再重申一次，——沒有任何人——能從我的金庫裡偷走任何東西。我在裡面收藏了許多珍貴的寶物。」他轉向「Lucinda」，輕咬著一個根本不存在的耳垂。")
                remove_answer("金庫")
                add_answer({"防護", "寶物"})
            elseif answer == "寶物" then
                add_dialogue("「我專門收集魔法物品。金庫裡塞滿了這類寶貝，也包括你剛才提到的那枚戒指。」")
                remove_answer("寶物")
            elseif answer == "防護" then
                add_dialogue("「金庫的保全機關可是我的秘密。你大可以試著進去看看。事實上，我還真敢跟你賭一把！只要你能成功潛入裡面，裡頭的東西隨便你拿！」Martingo 大笑道。「你只需要那把鑰匙就行了！」他與他幻想中的後宮佳麗一同大笑，彷彿她們全都在陪著他笑一般。「我相信你一定找得到的！」他笑得前俯後仰，甚至笑出了眼淚，順著臉頰滑落。")
                remove_answer("防護")
            elseif answer == "告辭" then
                add_dialogue("「好啊。走吧。這對你有好處！」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(191)
    end
    return
end