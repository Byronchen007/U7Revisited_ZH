--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=14, Columna)
function npc_columna_0014(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(14)
        start_conversation()
        add_dialogue("「抱歉，閣下怕是認錯人了。你絕不可能是在與我說話…因我乃是法師，而你，不過是個凡夫俗子。」")
        add_dialogue("「我想…我們之前應該沒見過，很高興能認識一位年輕的新法師。」")
        add_dialogue("「我是 Columna ， 一名『綠女巫』。」")
        add_answer({"綠女巫", "女巫", "儀器", "傳送風暴", "陌生旅人", "Gwenno", "巴特林", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綠女巫" then
                add_dialogue("「我叫 Columna 。是一名女巫，Melino 的妻子，我也是月影城裡最令人渴望的絕世美女。」")
                add_dialogue("「這難道不是個可笑的笑話嗎？！我，一個衰老的醜婆娘？！月影城裡最令人渴望的絕世美女？！曾經，在我的時代…在我的時代…」")
                remove_answer("綠女巫")
            elseif answer == "女巫" then
                add_dialogue("「也許你會對法術感興趣。來自巨蛇之島各地的陌生旅人，來到這裡向我學習法術。但這當然是在傳送風暴發生之前的事了。」")
                remove_answer("女巫")
            elseif answer == "儀器" then
                add_dialogue("「這個實驗室儀器肯定是屬於『瘋狂法師』Erstam 的！它帶有他其中一個實驗那種絕對錯不了的惡臭。」")
                add_dialogue("「如果不能實際看到你提到的物品，我什麼也無法告訴你。」")
                remove_answer("儀器")
            elseif answer == "傳送風暴" then
                add_dialogue("「自從這些邪惡的傳送風暴開始以來，所有的海上旅行幾乎都停止了。甚至長途的陸路旅行也被認為是極度危險的！」")
                remove_answer("傳送風暴")
            elseif answer == "陌生旅人" then
                add_dialogue("「幾週前，一位名叫 Gwenno 的女士經過了月影城，而最近則是一位名叫『巴特林』的智者。」")
                remove_answer("陌生旅人")
            elseif answer == "Gwenno" then
                add_dialogue("「我唯一一次見到她時，她正在唱一首關於她丈夫 Iolo 的情歌。但她在那裡時給一些人留下了深刻的印象。如果你想了解更多關於她的事，就去四處問問吧。」")
                remove_answer("Gwenno")
            elseif answer == "巴特林" then
                add_dialogue("「他穿過城鎮時，帶著一個奇怪的惡魔作為他的同伴和僕人，而且他身上似乎帶著某種神器。」")
                remove_answer("巴特林")
            else
                break
            end
        end
        end_conversation()
    end
end
