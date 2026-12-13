--- Best guess: Handles dialogue with Greg, the Provisioner's Shop owner, discussing his shop's history, lucky provisions, and a story about Gorn, with suspicions about a fake Avatar.
function npc_greg_0038(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(38)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(38) --- Guess: Gets object state
        var_0003 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(167) then
            add_dialogue("你看見一位神采飛揚的商人，無論嗓音還是舉止都充滿了熱情。")
            set_flag(167, true)
        else
            add_dialogue("「哎呀，我能為你效什麼勞呢， " .. var_0000 .. "？」Greg 問道。")
        end
        while true do
            coroutine.yield()
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「哎呀，我叫 Greg。很高興見到你。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「哎呀，我在 Britain 經營這家補給品店。這裡可說是無畏冒險者們的第二個家呢。」")
                add_answer({"買賣", "Britain", "補給品店"})
            elseif var_0004 == "補給品店" then
                add_dialogue("「哎呀，你看起來就是位對冒險毫不陌生的人。無論你是要攀登高山、揚帆遠航、橫越沙漠、探索地城還是露宿星空之下，我這兒都有你可能需要的一切裝備。」")
                remove_answer("補給品店")
                add_answer("需要")
            elseif var_0004 == "Britain" then
                add_dialogue("「我之所以把店搬到這裡，是為了替不列顛王服務——他所有的遠征探險隊，裝備全都是由我獨家採辦的！這是千真萬確的事！」")
                remove_answer("Britain")
                add_answer({"不列顛王", "搬遷"})
            elseif var_0004 == "搬遷" then
                add_dialogue("「我以前把店開在 Paws。但 Paws 那裡的人根本沒錢買什麼東西。」")
                remove_answer("搬遷")
            elseif var_0004 == "需要" then
                add_dialogue("「每位冒險者最需要的就是好運氣！我這家店、這裡賣的東西，甚至連我自己和整間鋪子，不知怎麼的就是特別能帶來好運。我可以舉個例子讓你明白我的意思。」")
                remove_answer("需要")
                add_answer({"例子", "好運"})
            elseif var_0004 == "例子" then
                add_dialogue("「有個名叫 Gorn 的戰士曾經跟我買了一把鏟子，後來他告訴我，那把鏟子救了他一命。」")
                add_answer({"救命經過", "Gorn"})
                remove_answer("例子")
            elseif var_0004 == "Gorn" then
                add_dialogue("「也許你聽過 Gorn。他說話帶著一口非常奇特的口音！」")
                remove_answer("Gorn")
            elseif var_0004 == "救命經過" then
                add_dialogue("「有一次 Gorn 想在某處挖掘埋藏的寶藏，突然聽到身後傳來聲響。他轉身一看，驚恐地發現一群不死骷髏正朝他猛撲過來！由於他急著挖寶，早把腰帶解下、連劍也放在一旁。當時他手裡拿著的就只有那把鏟子。他二話不說揮起鏟子猛砸，結果竟然把所有骷髏都敲得粉碎！他現在都把那當成自己的『幸運鏟子』呢！」")
                remove_answer("救命經過")
            elseif var_0004 == "不列顛王" then
                add_dialogue("「這裡可是不列顛王最喜歡的補給品店，他親口告訴我的。各式各樣的知名冒險者都曾跨過這道門檻。哎呀，就在上週，聖者本人還光臨過我這間小店呢！」")
                var_0004 = utility_party_has_items_1073(359, 359, 838, 1, 356) --- Guess: Verifies Avatar identity
                if var_0004 then
                    add_dialogue("「哎呀，說起來，他當時的打扮跟你現在簡直一模一樣。沒錯，就是這樣。」")
                    add_answer("打扮得像聖者")
                end
                if var_0003 then
                    add_dialogue("「哎呀，我好像記得那位聖者身上也戴著一枚友誼會徽章，跟你現在擁有的這枚一樣。唔……而且他當時差點把我這裡洗劫一空。看來我得好好盯緊你才行，我真的得盯緊了。」")
                    add_answer("洗劫一空")
                end
                add_answer("另一個聖者")
                remove_answer("不列顛王")
            elseif var_0004 == "另一個聖者" then
                add_dialogue("「嗯，他自稱就是聖者。不過話說回來，遇到哪個瘋子或傻瓜自稱是聖者，倒也不是什麼稀奇事！」他看了你一眼，一瞬間顯得有些尷尬。")
                remove_answer("另一個聖者")
            elseif var_0004 == "打扮得像聖者" then
                add_dialogue("「他穿著跟聖者一樣的服裝，就跟你此刻的打扮差不多。起初我還以為他是 Jesse，就是那位在某個導演的戲劇裡飾演聖者的演員……那位導演叫什麼名字來著？」")
                add_dialogue("「啊，算了。反正那個人並不是他。」")
                remove_answer("打扮得像聖者")
            elseif var_0004 == "洗劫一空" then
                add_dialogue("「你原以為長得像聖者一樣的人應該值得信賴才對。但事實並非如此。在這個世道下，真是什麼事都說不準啊！」")
                remove_answer("洗劫一空")
            elseif var_0004 == "好運" then
                add_dialogue("「我的顧客全都是些出外行俠仗義、從事各種危險冒險的勇者。但他們大多數人都會一再回來採買更多補給品。想想我的顧客們做的那些危險勾當，我居然沒把老主顧全賠光而倒閉，簡直是個奇蹟！」")
                remove_answer("好運")
            elseif var_0004 == "買賣" then
                if var_0002 ~= 7 then
                    add_dialogue("「真是萬分抱歉，但補給品店現在已經打烊了。請在正午過後再來吧，那時我們就會重新開門營業。」")
                else
                    add_dialogue("「正如我所說，我們應有盡有，能讓你展開一場精彩絕倫的大冒險！」")
                    utility_tools_purchase_0921() --- Guess: Processes provision purchase
                end
                remove_answer("買賣")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你日安， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(38) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0005 = random(1, 4)
            if var_0005 == 1 then
                var_0006 = "「這兒有上等補給品！」"
            elseif var_0005 == 2 then
                var_0006 = "「快請進來看看！」"
            elseif var_0005 == 3 then
                var_0006 = "「歡迎光臨！」"
            elseif var_0005 == 4 then
                var_0006 = "「上好貨物都在這兒！」"
            end
            bark(38, var_0006)
        else
            utility_npc_random_bark_1070(38) --- Guess: Triggers a game event
        end
    end
end