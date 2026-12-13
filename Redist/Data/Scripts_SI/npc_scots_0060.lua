--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=60, Scots)
function npc_scots_0060(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(60)
        start_conversation()
        add_dialogue("「太好了，是個新面孔！我是地理學家 Scots。或許你願意和我分享其他地方的故事，這樣我就能為我的地圖增添細節。」")
        add_dialogue("「歡迎回來，")
        add_dialogue("！你今天有什麼故事要講給我聽嗎？」")
        add_answer({"哥布林", "長槍兵", "蒙利多", "騎士試煉", "風暴", "Leon", "友誼會", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "哥布林" then
                add_dialogue("「我想，既然夫人允許我們進入城牆內，我們應該就能免受牠們突擊隊的攻擊了。」")
                add_dialogue("「長槍兵( Pikemen )追蹤牠們進入這座城鎮西方，騎士試煉( Knight's Test )周圍的樹林裡。然後牠們似乎就憑空消失了。」")
                add_dialogue("「我們在長槍兵( Pikemen )的幫助下抵擋住了牠們的突擊隊。但現在塔樓被佔領了，我們又不能在城裡尋求庇護，我擔心我們死定了。」")
                add_dialogue("「我們只有在長槍兵( Pikemen )的幫助下才能抵擋牠們的攻擊。當哥布林佔領塔樓時，我們本已放棄希望。但現在塔樓既然回到了蒙利多人( Monitorian )的手中，我們或許還能再撐一陣子。」")
                remove_answer("哥布林")
            elseif answer == "長槍兵" then
                add_dialogue("「你這是在跟我開玩笑吧。從你臉上的印記，很明顯就能看出你是個長槍兵( Pikeman )。當然，蒙利多( Monitor )最勇敢的戰士肯定有比對一個可憐的陸地水手惡作劇更重要的事情要做。」")
                add_dialogue("「他們是來自這座城鎮南方，蒙利多( Monitor )市的戰士。非常勇敢。我通常可以指望從他們那裡聽到很多故事。」")
                remove_answer("長槍兵")
            elseif answer == "蒙利多" then
                add_dialogue("「如果你不記得自己的家鄉了，那你可能是經歷過太多次戰鬥了。」 「從這裡往南走。我敢肯定，你的長槍兵( Pikeman )同志中會有人帶你去蒙利多( Monitor )找治療師的。」")
                add_dialogue("「它位於大陸的最南端。城市的兩側都有山脈。非常易於防守。」 「這座城市由三個長槍兵( Pikemen )部隊——狼、豹和熊——的代表共同管理。每個部隊輪流由他們中的一員來統治這座城市。」")
                remove_answer("蒙利多")
            elseif answer == "騎士試煉" then
                add_dialogue("「好騎士，我所知道的就是所有的蒙利多人( Monitorians )都會去西南方的一個半島進行某種成年禮。這就是我能告訴你的全部。除非你願意進一步啟發我…」")
                add_dialogue("「我交談過的長槍兵( Pikemen )對此都相當守口如瓶。我所能了解到的就是，這是所有蒙利多人( Monitorians )的某種成年禮。」 「它位於這裡西南方的一個半島上。」")
                remove_answer("騎士試煉")
            elseif answer == "風暴" then
                add_dialogue("「我一生走南闖北，從未見過這樣的事。這些風暴毫無預警地出現，並在身後留下混亂。把東西移來移去，改變事物的模樣…這根本不自然。讓我開始覺得 Leon 可能是對的。」")
                remove_answer("風暴")
            elseif answer == "Leon" then
                add_dialogue("「你還沒見過 Leon 嗎？你只要找人多的地方就行了。毫無疑問，你一定能在人群的中心找到他。」 「Leon 是一位非常有魅力的友誼會( Fellowship )追隨者。誠然，他很公平地陳述了他們的信仰。吸引了鎮上許多居民。我敢打賭，這就是那位祭司禁止我們進入城市的原因。」")
                remove_answer("Leon")
            elseif answer == "友誼會" then
                add_dialogue("「我可以告訴你，這與不列顛王所提出的美德有所偏離。但它是有道理的。」 「去跟 Leon 談談。在這個主題上，他比我能言善道得多。」")
                remove_answer("友誼會")
            else
                break
            end
        end
        end_conversation()
    end
end
