--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=65, Cellia)
function npc_cellia_0065(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(65)
        start_conversation()
        add_dialogue("「我是毛皮商 Cellia 。我能為你做什麼，")
        add_dialogue("「當你成為一名騎士後，我才能為你服務。在那之前，請便吧。」")
        add_dialogue("「很高興再次見到你，")
        add_answer({"死狼", "斗篷", "毛皮商", "Gwani 毛皮", "捕獸人", "Luther", "購買", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "死狼" then
                add_dialogue("「既然你已經完成了考驗，我必須用你殺死的動物的皮為你做一件斗篷。」")
                add_dialogue("「當我在店裡時，把你在騎士考驗( Knight's Test )中獲得的屍體帶給我。」")
                add_dialogue("「把屍體給我。」")
                add_dialogue("「哦，這是一隻好大的。」")
                remove_answer("死狼")
            elseif answer == "斗篷" then
                add_dialogue("「時間還沒到！我必須有整整24小時！」")
                add_dialogue("「而且我完全知道要在哪裡以及如何使用它…」")
                add_dialogue("「準備好了。」")
                add_dialogue("「你期望什麼？」")
                remove_answer("斗篷")
            elseif answer == "毛皮商" then
                add_dialogue("「我是蒙利多城( Monitor )的毛皮商、製革匠和裁縫。我的職責是用我們勇敢的騎士殺死的動物製作斗篷。如果有人要到遙遠的北方去，這正是他應該穿的東西。」")
                add_dialogue("「我自己剝下這些動物的皮。」")
                add_dialogue("「其他的毛皮我則是從北方的捕獸人那裡獲得。他們供應在蒙利多城很罕見的奇特毛皮——尤其是 Gwani 毛皮！」")
                add_dialogue("「既然你已經完成了騎士考驗( Test of Knighthood )，你必須把殺死的動物屍體帶給我。」")
                remove_answer("毛皮商")
            elseif answer == "Gwani 毛皮" then
                add_dialogue("「你沒聽過這些生物的故事嗎？牠們是可怕、兇猛、野蠻的生物！」")
                add_dialogue("「牠們住在遙遠北方的雪地裡，哥布林有時會去那裡對牠們開戰。」")
                add_dialogue("「哥布林很少能殺死 Gwani ，但當他們成功時，他們的首領會立刻宣稱擁有該屍體。」")
                add_dialogue("「只有最強悍的哥布林首領才會穿著 Gwani 斗篷。而且只有最強悍的騎士才能殺死如此可怕的哥布林！」")
                remove_answer("Gwani 毛皮")
            elseif answer == "捕獸人" then
                add_dialogue("「Luther 偶爾會帶豹皮給我，但我主要還是依賴捕獸人帶來奇特的毛皮。」")
                add_dialogue("「捕獸人住在北方大森林( Great Northern Forest )，在無法通行山脈( Impassable Mountains )的山腳下。」")
                add_dialogue("「一位名叫 Hazard 的捕獸人賣給我雪豹皮。不幸的是，他的人每年只到南方的蒙利多城幾次。」")
                add_dialogue("「有時他甚至會送來 Gwani 毛皮！他喜歡狩獵 Gwani ，因為那極具挑戰性。」")
                remove_answer("捕獸人")
            elseif answer == "Luther" then
                add_dialogue("「實際上，當 Luther 去打獵時，他很少能抓到任何東西！」")
                add_dialogue("「就像其他巨熊( Bears )一樣，我想他更喜歡狩獵其他戰士！他總是欺負進城的陌生人。」")
                add_dialogue("「他就是個惡霸，應該有人給他個教訓！我注意到 Luther 在發脾氣時會完全放鬆警戒。而且沒有什麼比被嘲諷更讓他生氣了。這個情報隨你怎麼用。我就是喜歡挑撥離間。」")
                remove_answer("Luther")
            elseif answer == "購買" then
                add_dialogue("「你想買我的一件毛皮或斗篷嗎？」")
                add_dialogue("「也許改天吧。」")
                add_dialogue("「如果你在白天來我的店裡，我可以賣你一些東西…」")
                remove_answer("購買")
            else
                break
            end
        end
        end_conversation()
    end
end
