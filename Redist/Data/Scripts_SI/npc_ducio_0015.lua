--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=15, Ducio)
function npc_ducio_0015(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(15)
        start_conversation()
        add_dialogue("「我是工匠大師 Ducio 。」")
        add_dialogue("「你還活著！你在那場大災難中活下來了！好多人都死了…」")
        add_dialogue("「歡迎回來…」")
        add_answer({"綁架", "大災難", "工匠大師", "魔導人偶", "Torrissio", "魔法", "古老", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「陌生人，別把我捲進這種事裡！你看不出來我是個凡夫俗子嗎？」")
                add_dialogue("「這件事有魔法的氣味，我一點都不想沾上邊！」")
                remove_answer("綁架")
            elseif answer == "大災難" then
                add_dialogue("「你的同伴 Shamino 回到了這裡，他陷入了殺戮的狂怒。儘管所有人試圖阻止他，他還是謀殺了我們鎮上的每個人，只剩下 Torrissio 、 Andrio 和我。」")
                remove_answer("大災難")
            elseif answer == "工匠大師" then
                add_dialogue("「我有一雙巧手，來自於我們工匠世家的傳承。但我現在住在一個除了死人之外，沒人需要我的創作的世界！這真是個好笑的笑話，不是嗎？！」")
                add_dialogue("「我有一個學徒。我有魔導人偶幫忙推進工作。這讓我成為大師。」")
                add_dialogue("「我能製造或修理任何東西。我製作法師需要的物品。這讓我成為工匠。」")
                add_dialogue("「如果你需要大師，就來找我。如果不需要，去找 Topo 。」")
                remove_answer("工匠大師")
            elseif answer == "魔導人偶" then
                add_dialogue("「一個會烘焙。一個會縫紉。一個會打鐵。全都是從 Torrissio 那裡來的。他們工作很勤奮…不會像 Topo 那樣頂嘴。」")
                remove_answer("魔導人偶")
            elseif answer == "Torrissio" then
                add_dialogue("「Torrissio 是個內行。他製造魔導人偶衛兵和僕人。他的手藝不錯…幾乎像個工匠大師了。但他需要魔法才能讓所有東西運轉。」")
                add_dialogue("「我用很划算的價格賣給他需要的金屬。現在我得到了三個金屬做的勤勞工人。這交易挺不錯的。」")
                remove_answer("Torrissio")
            elseif answer == "魔法" then
                add_dialogue("「Torrissio 不過問我的工作。我也不過問他的。」")
                add_dialogue("「我只知道他的法術很古老。不是這些法師創造的任何東西。」")
                add_dialogue("「你想問更多，去問 Torrissio …如果他願意跟你說話的話。」")
                remove_answer("魔法")
            elseif answer == "古老" then
                add_dialogue("「非常古老。或許跟巨蛇遺跡一樣古老，也或許不是。我不是法師。」")
                remove_answer("古老")
            else
                break
            end
        end
        end_conversation()
    end
end
