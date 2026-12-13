--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=47, Delin)
function npc_delin_0047(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(47)
        start_conversation()
        add_dialogue("「除非你帶來了我兒子的消息，否則我不想理你！回去告訴 Fedabiblio，我對法師的事務沒有興趣！」")
        add_dialogue("「我無法理解為什麼蒙利多城( Monitor )的人會喜歡他們的女人的臉上有疤痕。」")
        add_dialogue("「原諒我…我忘了我自己。我是…啊…」")
        add_answer({"毛皮帽", "拖鞋", "補給品", "風暴", "改變話題", "女兒", "Alyssand", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "毛皮帽" then
                add_dialogue("「這是一頂很棒的毛皮帽，")
                add_dialogue("。如果你想要更多，恐怕你得自己去蒙利多城( Monitor )一趟。雖然我現在忘記了製造者的名字…」")
                add_dialogue("「我已經有二十多天沒有補給車運送武器或毛皮來了。都是因為這些風暴！」")
                add_dialogue("「恐怕我沒有毛皮帽的庫存了，")
                remove_answer("毛皮帽")
            elseif answer == "拖鞋" then
                add_dialogue("「很精緻的拖鞋，雖然穿得很舊了。這不是你能在這裡找到的東西，")
                add_dialogue("「這種脆弱的東西在幼鹿城( Fawn )的寒冷潮濕中很快就會毀掉…就像我可憐的 Elissia 一樣…」")
                add_dialogue("「我從來沒有賣過拖鞋，")
                add_dialogue("，雖然我可憐的 Elissia 非常渴望有一雙。」")
                remove_answer("拖鞋")
            elseif answer == "補給品" then
                add_dialogue("「我為幼鹿城( Fawn )提供冒險補給品…雖然我很遺憾目前的庫存不多。這些風暴讓來自其他城市的補給車變得非常罕見。」 「你想要買什麼？」")
                remove_answer("補給品")
            elseif answer == "風暴" then
                add_dialogue("「風暴…哦，是的。觀看它們非常有趣。雖然我女兒不允許我去外面，那裡視野更好。」 「那麼多漂亮的顏色，以及如此不尋常的結果…」")
                add_dialogue("「父親，當這些風暴穿過城鎮時，你必須待在室內！」")
                add_dialogue("「啊…既然妳這麼說，我想我必須這麼做，親愛的。」")
                remove_answer("風暴")
            elseif answer == "改變話題" then
                add_dialogue("「當然。嗯，我們剛才在討論什麼…？」")
                remove_answer("改變話題")
            elseif answer == "女兒" then
                add_dialogue("「你見過我女兒了？我忘了，很抱歉。Alyssand 很漂亮，但她太擔心我了。」 「她不相信沒有她我也會沒事。」")
                add_dialogue("「你需要我，父親。你的生意太複雜了，你一個人經營不來！」")
                add_dialogue("「啊，呃…沒有妳我也能做得很好，親愛的。」")
                add_dialogue("「嗯…我們剛才在討論什麼，")
                remove_answer("女兒")
            elseif answer == "Alyssand" then
                add_dialogue("「Alyssand 就在附近…或者至少她剛才在。她從來不會讓我一個人待太久。」 「自從 Keth 失蹤後，她就一直在這附近徘徊…Alyssand 是我女兒。你知道嗎？」")
                add_dialogue("「父親，那是我的私事！」")
                add_dialogue("「呃…我很抱歉，女兒。」")
                remove_answer("Alyssand")
            else
                break
            end
        end
        end_conversation()
    end
end
