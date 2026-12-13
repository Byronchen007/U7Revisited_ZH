--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=180, Clone_Dupre)
function npc_clone_dupre_0180(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(180)
        start_conversation()
        add_dialogue("「沒時間說話了，聖者。還有很多地方要探索呢！」")
        add_dialogue("「聖者！你必須來看看我發現了什麼！快來…Zhelkas 可能不會給你時間看這個。你要來看看嗎？你可以等回來再解決最後一隻蠕蟲。」")
        add_dialogue("「就在這裡面…」")
        add_answer({"主持人", "規則", "蠕蟲", "解決", "槌子", "大家都知道", "幫助", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "主持人" then
                add_dialogue("「身為主持人，我的職責是確保你了解規則。告知你之後，我就不能幫助你了…以任何方式都不行。」")
                remove_answer("主持人")
            elseif answer == "規則" then
                add_dialogue("「規則沒幾條…」 「你將面對十隻蠕蟲( Worms )。在解決掉最後一隻之前，你無法離開。」")
                remove_answer("規則")
            elseif answer == "蠕蟲" then
                add_dialogue("「你必須一隻接一隻單獨面對每隻蠕蟲。每隻蠕蟲都會要你的命，聖者。所以做好準備吧。」")
                remove_answer("蠕蟲")
            elseif answer == "解決" then
                add_dialogue("「蠕蟲只能用槌子殺死。每隻蠕蟲都只能被槌擊消滅。」")
                remove_answer("解決")
            elseif answer == "槌子" then
                add_dialogue("「它們是蠕蟲啊，聖者！大家都知道，如果你用劍對付蠕蟲，每次攻擊後你將面對雙倍數量的敵人。」 「你附近的地板上有一把小槌子…」")
                remove_answer("槌子")
            elseif answer == "大家都知道" then
                add_dialogue("「這是常識，聖者！我對你感到驚訝…別再問這些問題，把注意力放在遊戲上吧！」")
                remove_answer("大家都知道")
            elseif answer == "幫助" then
                add_dialogue("「我不能直接或間接地協助你對抗蠕蟲。」")
                remove_answer("幫助")
            else
                break
            end
        end
        end_conversation()
    end
end
