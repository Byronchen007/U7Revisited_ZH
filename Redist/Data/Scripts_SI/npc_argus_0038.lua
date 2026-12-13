--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=38, Argus)
function npc_argus_0038(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(38)
        start_conversation()
        add_dialogue("「向你問好，長槍兵同袍！」 「快進來躲躲那奇怪的風暴，休息一下…」 「這裡是睡牛( Sleeping Bull )旅店。」 「而我是旅店老闆，Argus。」")
        add_dialogue("「向你問好，陌生人。」 「快進來躲躲那奇怪的風暴，休息一下…」 「這裡是睡牛( Sleeping Bull )旅店。」 「而我是旅店老闆，Argus。」")
        add_dialogue("「歡迎回來，")
        add_answer({"風暴", "野狼隊長", "父親失蹤", "一位客人", "Wilfred 大人", "口角", "反面教材", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "風暴" then
                add_dialogue("「這可不是普通的風暴…否則我就不配當過野狼隊長( Wolf Captain )了。」 「要我說的話，我在月影城( Moonshade )對面住了這麼多年，這肯定是魔法造成的。我真怕這風暴再不停，我們就要關門大吉了。」")
                remove_answer("風暴")
            elseif answer == "野狼隊長" then
                add_dialogue("「我看你也是野狼指揮部( Wolf Command )的人，不過說實話，我對你沒什麼印象。」 「在六個月前我父親失蹤以前，我還是蒙利多城( Monitor )野狼指揮部的一名隊長。」 「然而，現在我只是個旅店老闆，也就不講究什麼軍階禮儀了。歡迎你來。」")
                add_dialogue("「很抱歉，")
                add_dialogue("。我沒看出你不是本地人。」")
                add_dialogue("「哈！你不過是想找個藉口吹噓你的故事罷了！」 「我還以為你在還是個小伙子時，我就治好你這愛說謊的毛病了…」 「小心點…隊長…我現在要是想，照樣能把你的屁股打開花。」")
                remove_answer("野狼隊長")
            elseif answer == "父親失蹤" then
                add_dialogue("「是啊，Angus 失蹤了…而且不是在那些風暴中。如果是在風暴中失蹤，我們還能理解。」 「還有母親…呃，Devra…她說那天晚上還有一位客人也同時失蹤了。」")
                remove_answer("父親失蹤")
            elseif answer == "一位客人" then
                add_dialogue("「那天晚上的事你得去問母親，我當時不在這兒。」 「等她把我叫回來時，她已經是悲痛欲絕了，這也難怪。」 「她原本希望 Wilfred 大人能照父親的願望回來經營旅店，結果回來的卻是我…」 「老實說，我不記得了她有沒有提過那位客人的名字。」")
                remove_answer("一位客人")
            elseif answer == "Wilfred 大人" then
                add_dialogue("「該死！我竟然那麼叫他？舊習慣真是改不掉…」 「拜託你千萬別在 Devra 面前提這個稱呼，不然她肯定會擰掉我的耳朵。」 「Wilfred 是我的弟弟。就像大多數兄弟一樣，我們也會有些口角。」")
                remove_answer("Wilfred 大人")
            elseif answer == "口角" then
                add_dialogue("「我是在這間旅店長大的，洗鍋子，什麼雜活都做。」 「但我夢想著去看看更大的世界。我年輕時就出去闖蕩了…」 「而我們的父親 Angus，把 Wilfred 當作反面教材來養大。但這不但沒讓 Wilfred 乖乖聽他的話，反而逼得 Wilfred 步了我的後塵，而且還發誓要事事都比我強。」")
                remove_answer("口角")
            elseif answer == "反面教材" then
                add_dialogue("「父親說我太像我的曾祖父 Silverpate 了。他一直覺得我成不了什麼大器，就算我當上了隊長也一樣。」")
                add_dialogue("「當 Wilfred 離家出走跑去蒙利多城( Monitor )時，他簡直心碎了。也就是在那裡，Wilfred 成了『大人』…」")
                add_dialogue("「他現在成天擺出一副貴族的派頭，充滿了自以為是的野心。」")
                remove_answer("反面教材")
            else
                break
            end
        end
        end_conversation()
    end
end
