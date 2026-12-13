--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=58, Olon)
function npc_olon_0058(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(58)
        start_conversation()
        add_dialogue("「喂，拿著魯特琴的傢伙！你是個吟遊詩人嗎？」")
        add_dialogue("「是的，我是，不過最近我感覺不到心中的音樂。」")
        add_dialogue("「我求求你，能為我彈一首曲子嗎？那險惡的雷聲一直在我耳邊縈繞。」")
        add_answer({"刺青", "傳說", "我不記得了。", "貓之島", "黛爾菲妮亞", "另一則故事", "我被騙了。", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "刺青" then
                add_dialogue("「現在別告訴我你是個長槍兵( Pikeman )，就像塔樓裡那些醜陋的傢伙一樣。」")
                add_dialogue("「好吧，也許他們提高了標準。你確實很養眼。那邊的 Jendon 人是還不錯，但不是你會想跟他共度時光的人…如果你懂我的意思的話。」")
                add_dialogue("「我就知道不是！你看起來賞心悅目多了。在這裡很少能找到有勇氣面對刺青針的女人。」")
                add_dialogue("「過來跟我一起喝瓶幼鹿城( Fawn )最好的麥酒，我們可以交換傳說。我很想知道像妳這樣的美人是怎麼會去刺青的。」")
                remove_answer("刺青")
            elseif answer == "傳說" then
                add_dialogue("「別急！我們有的是時間。妳還沒告訴我，像妳這樣標緻的美人怎麼會有刺青呢。」")
                remove_answer("傳說")
            elseif answer == "我不記得了。" then
                add_dialogue("「啊！我非常能理解，真的。我自己也曾斷片過一兩天。回想起來，我就是這樣得到我第一個刺青的…那是在那次航行中，我們發現了那座奇特的貓之島。」")
                remove_answer("我不記得了。")
            elseif answer == "貓之島" then
                add_dialogue("「有這麼一座島…完全不記得它在哪裡了。不過那裡沒有人住。是個荒蕪、不討喜的地方…」")
                add_dialogue("「哦，別再講那個酒後胡話了，Olon！如果你把剩下的客人都趕走了，你就去別的地方喝吧。」")
                add_dialogue("「別抱怨了，Jendon。我是現在還有人會進來的唯一原因，你心知肚明！他們是來聽我說故事的…」")
                add_dialogue("「隨你怎麼說，Olon。現在跟你說話的可不是什麼酒吧女侍。你有些故事可不適合水手以外的耳朵。」")
                remove_answer("貓之島")
            elseif answer == "黛爾菲妮亞" then
                add_dialogue("「黛爾菲妮亞是一位草藥學家。」")
                add_dialogue("「她是園藝家，Olon。你應該只說事實…」")
                add_dialogue("「你要我在一位女士面前說這些？當初不是你叫我要注意禮貌的嗎？」")
                add_dialogue("「你要我這樣談論一位女士？當初不是你叫我要注意禮貌的嗎？」")
                remove_answer("黛爾菲妮亞")
            elseif answer == "另一則故事" then
                add_dialogue("「啊，我知道剛好有一個適合妳這樣大膽丫頭的故事！肯定能讓人熱血沸騰…白龍王( King of the White Dragon )！」")
                add_dialogue("「啊，我知道剛好有一個適合你這樣勇敢戰士的故事！肯定能讓人熱血沸騰…白龍王( King of the White Dragon )！」")
                remove_answer("另一則故事")
            elseif answer == "我被騙了。" then
                add_dialogue("「是啊，有些人就是會做這種事。有時候還是你最信任的人。就像那位老白龍王( King of the White Dragon )一樣…」")
                add_dialogue("「Olon，就連我都不想聽那個故事…再也不想了！」")
                add_dialogue("「你一直都很沒骨氣，Jendon！去神殿( Temple )聽神諭( Oracle )空洞的話語來撫慰你的神經吧！」")
                add_dialogue("「現在是褻瀆神明了，是嗎，Olon？我真猜不到你居然會被那群傻瓜給騙了。」")
                remove_answer("我被騙了。")
            else
                break
            end
        end
        end_conversation()
    end
end
