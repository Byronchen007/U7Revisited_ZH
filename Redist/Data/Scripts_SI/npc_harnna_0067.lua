--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=67, Harnna)
function npc_harnna_0067(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(67)
        start_conversation()
        add_dialogue("「哦，我打從心底感謝你的仁慈與勇敢！」")
        add_dialogue("「這就是 Cantra 每天使用的那把練習劍。」")
        add_dialogue("「你必須找到水晶球並凝視它。去我家吧。它在那裡，在桌子上。」")
        add_answer({"Marsten", "Cantra", "治療", "瓦羅葉", "痘瘡", "食物", "預言", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Marsten" then
                add_dialogue("「我很高興那個可悲的叛徒不再是蒙利多城領主了！」")
                add_dialogue("「他是這座城鎮的領主。如果你還沒找過他，你應該去跟他談談。」")
                remove_answer("Marsten")
            elseif answer == "Cantra" then
                add_dialogue("「知道我女兒在僧侶們那裡讓我感到欣慰。但我有一種不祥的預感…」")
                add_dialogue("「有什麼東西出現在我的腦海裡…一個想法…一個預感…」")
                add_dialogue("「去吧！僧侶們需要你。我女兒需要你！」")
                add_dialogue("「我感謝你！也許現在我女兒有希望回到我身邊了。」")
                remove_answer("Cantra")
            elseif answer == "治療" then
                add_dialogue("「我可以暫時恢復你的身體，但你正在遭受一種不容易治癒的折磨。」")
                add_dialogue("「啊，你已經和黛爾菲妮亞( Delphynia )談過了！你有瓦羅葉嗎？」")
                add_dialogue("「你趕快去幼鹿城( Fawn )，看看她是否還有更多的葉子！」")
                add_dialogue("「既然我有了合適的材料，治癒你就是件簡單的事了。」")
                remove_answer("治療")
            elseif answer == "瓦羅葉" then
                add_dialogue("「去幼鹿城找園藝家黛爾菲妮亞吧。也許她會有一些葉子的存貨。」")
                remove_answer("瓦羅葉")
            elseif answer == "痘瘡" then
                add_dialogue("「你跟 Lydia 談過了嗎？」")
                add_dialogue("「的確，那個女人已經承認了她的罪行！」")
                add_dialogue("「而且，她已經為她的背叛付出了血的代價。她被殺了。」")
                add_dialogue("「我明白了。看來你在我的土地上有許多敵人，")
                remove_answer("痘瘡")
            elseif answer == "食物" then
                add_dialogue("「我種蔬菜來餵養這個城鎮的人，有時也用來交易。你想買些什麼？」")
                remove_answer("食物")
            elseif answer == "預言" then
                add_dialogue("「我感覺到你已經完成了尋找三件神器的任務。」")
                add_dialogue("「你在旅途中仍會需要那件神器。」")
                add_dialogue("「我感覺現在是去北方的時候了。一切都為你的成功準備好了。」")
                add_dialogue("「我看不到了。」")
                remove_answer("預言")
            else
                break
            end
        end
        end_conversation()
    end
end
