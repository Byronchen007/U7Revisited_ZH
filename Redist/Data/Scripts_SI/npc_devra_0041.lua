--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=41, Devra)
function npc_devra_0041(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(41)
        start_conversation()
        add_dialogue("「歡迎來到睡牛客棧( Sleeping Bull )，")
        add_dialogue("！趕快進來，免得又碰上風暴。」 「我是 Devra…我兒子 Argus 和我在 Angus 失蹤後，一起經營這間旅店。」")
        add_dialogue("「歡迎回來，")
        add_answer({"風暴", "法師引發", "月影城", "Theron", "Argus", "Wilfred", "失蹤", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "風暴" then
                add_dialogue("「我在這裡住了一輩子，結婚以前也是，卻從未見過這種法師引發的風暴。有一次把老頭 Jothum 困在他的田裡，當著他的面，把他的耕馬變成了一隻山羊。」 「但 Jothum 算是幸運的，只是馬受了難。我們始終沒查出 Theron 的下落。」")
                remove_answer("風暴")
            elseif answer == "法師引發" then
                add_dialogue("「如果你被普通的閃電擊中，就是一死，毫無懸念。第二天他們就把你那燒焦的屍體給埋了。」 「但這些會讓東西變形、消失，或把這個換成那個的風暴，在我看來分明就是魔法搞的鬼。我不必住在月影城( Moonshade )，也能想出這個答案！」")
                remove_answer("法師引發")
            elseif answer == "月影城" then
                add_dialogue("「好地方，雖然那裡盡是巫師和法師。整座城瀰漫著魔法的氣息。」 「你有沒有聽說過究竟是什麼在引發這些風暴？我不知道有沒有人在設法阻止它們。」")
                add_dialogue("「這真的是魔法的力量嗎？他們知道是誰幹的嗎？」")
                add_dialogue("「太好了！希望這意味著風暴很快就會結束…」")
                add_dialogue("「我一直希望風暴能早點結束，否則我們都要關門大吉了…」")
                remove_answer("月影城")
            elseif answer == "Theron" then
                add_dialogue("「Theron 是個普通人，頭腦不太靈光，你懂我的意思。他幫 Angus 和我砍柴已有將近三年…直到那場風暴來了。」")
                add_dialogue("「風暴來臨時 Angus 把 Theron 拉進屋內，但 Theron 又跑了出去，想把他最愛的斧頭帶進來…接著出現了一道耀眼的閃光，Theron 就這樣消失了！」")
                remove_answer("Theron")
            elseif answer == "Argus" then
                add_dialogue("「Argus 是我的長子。他曾是長槍兵的隊長…直到他回家接管他父親的位子。」 「我丈夫一直以為 Wilfred，我們最小的孩子，會是接管旅店的那個。但他現在傲氣沖天，哪肯做個老實本分的旅店老闆！」")
                remove_answer("Argus")
            elseif answer == "Wilfred" then
                add_dialogue("「Wilfred 是蒙利多城( Monitor )的騎士，")
                add_dialogue("。他向來意志堅定…我想是他父親對他管得太嚴了。」 「他離家出走，想要效仿他的哥哥…還說要青出於藍。」")
                remove_answer("Wilfred")
            elseif answer == "失蹤" then
                add_dialogue("「你看起來是個誠實、勤懇的人。也許你能幫我查清楚 Angus 究竟發生了什麼事。」 「這真是個謎。他先失蹤了，然後我的拖鞋也不見了…」")
                add_dialogue("「現在我既沒有丈夫，也沒有那雙舊臭靴子。」")
                add_dialogue("「現在我雖然沒有丈夫，但至少拖鞋找回來了…」")
                remove_answer("失蹤")
            else
                break
            end
        end
        end_conversation()
    end
end
