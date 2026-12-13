--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=28, Petra)
function npc_petra_0028(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(28)
        start_conversation()
        add_dialogue("「這裡是藍野豬旅館(Blue Boar Inn)，我是這裡的女侍。我的名字是 Petra 。」")
        add_dialogue("「我的存在現在已經毫無意義了，")
        add_dialogue("。 Rocco ——我的愛人——已經死了，藍野豬旅館(Blue Boar)也被摧毀了。」")
        add_answer({"食物", "飲料", "綁架", "離隊", "物品", "藍野豬旅館", "Rocco", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "食物" then
                add_dialogue("「我們有很好的餐點供你選擇。你餓了嗎，")
                add_dialogue("「如果你改變主意，就叫我，")
                remove_answer("食物")
            elseif answer == "飲料" then
                add_dialogue("「我想你會喜歡我們精選的飲料，")
                add_dialogue("。你想喝點什麼嗎？」")
                add_dialogue("「那麼，也許稍後再說，")
                remove_answer("飲料")
            elseif answer == "綁架" then
                add_dialogue("「噢，這太可怕了！雖然我只是個金屬女人，但我的心也為你感到痛苦。」")
                add_dialogue("「你應該趕快去 Julia 那裡——遊俠(Rangers)能解決這樣的罪行！」")
                remove_answer("綁架")
            elseif answer == "離隊" then
                add_dialogue("「我會盡快去。我還有職責需要處理。」")
                add_dialogue("「如你所願，")
                add_dialogue("…如果你還需要我，只要開口就行了。」")
                add_dialogue("「你希望歸還你的物品嗎？」")
                remove_answer("離隊")
            elseif answer == "物品" then
                add_dialogue("「你回來拿你的物品了。你現在就要嗎？」")
                add_dialogue("「都在這裡。」")
                add_dialogue("「你的同伴帶著你的一些物品。」")
                add_dialogue("「我也得把")
                remove_answer("物品")
            elseif answer == "藍野豬旅館" then
                add_dialogue("「全月影城最好的餐飲場所！由全月影城最好的人經營…」")
                add_dialogue("「你在說什麼瘋話， Petra ？」")
                add_dialogue("「這不是瘋話， Rocco 。我為你感到驕傲…」")
                add_dialogue("「Rocco ，旅館老闆。你再也找不到比他更好的人了。」")
                remove_answer("藍野豬旅館")
            elseif answer == "Rocco" then
                add_dialogue("「你可能覺得 Rocco 有點粗魯，但他心地善良。畢竟，只有他挺身而出保護我免受 Torrissio 的傷害…我必須說，這讓他冒了極大的危險。」")
                remove_answer("Rocco")
            else
                break
            end
        end
        end_conversation()
    end
end
