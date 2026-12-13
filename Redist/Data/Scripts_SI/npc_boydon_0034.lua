--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=34, Boydon)
function npc_boydon_0034(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(34)
        start_conversation()
        add_dialogue("「主人，我很感激你還活著！我已經對你產生了感情，就像兒子看待父母一樣…」")
        add_dialogue("「你可能會很高興知道有好消息！」")
        add_dialogue("「我有一個身體！我有一個身體！」")
        add_answer({"好消息", "名字", "職責", "Erstam", "實驗", "傳送", "創造生命", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "好消息" then
                add_dialogue("「主人，我花了一些時間與這裡的法師交談。我相信那個被稱為 Gustacio 的人有心要幫助你。」")
                add_dialogue("「他說任何能從自由山地牢活下來的人，都值得他花時間！」")
                remove_answer("好消息")
            elseif answer == "名字" then
                add_dialogue("「我的名字是 Boydon 。」")
                remove_answer("名字")
            elseif answer == "職責" then
                add_dialogue("「很抱歉，我現在幾乎無法履行我的職責。我曾經是 Erstam 的助手，他們稱他為瘋狂法師(Mad Mage)——你認識他嗎？他是個很棒的傢伙。好吧，有一天晚上他叫醒我，要我幫忙他進行一個實驗。」")
                add_dialogue("「看來我除了作為你冒險的觀察者之外，已經無法履行任何職責了。但感謝老天， Erstam 選擇我作為他實驗的對象！這個人現在已經救了我的命兩次了！然而，作為他曾經的助手，我可以向你保證，我的身體已經被破壞到無法修復的地步，而我的頭顱將會排斥任何可能連接上的新身體。喔，好吧！我很抱歉不能對你有進一步的用處。如果我把臉縮起來，我相當肯定我幾乎不會佔用你背包裡的任何空間。」")
                add_dialogue("「實際上，我相信我現在的工作是由一雙謹慎的眼睛來觀察，以判斷 Erstam 實驗的成功與否。儘管我現在絕對有能力勝任許多工作。」")
                add_dialogue("「我真希望在你的冒險旅途中能為你提供一些幫助！事實上，我玩得很開心。」")
                remove_answer("職責")
            elseif answer == "Erstam" then
                add_dialogue("「我發現為 Erstam 工作非常有趣且極具教育意義。例如，我的解剖學知識進步了非常多。大師他並不是一個友善的人，但絕對不會有沉悶的時刻。」")
                remove_answer("Erstam")
            elseif answer == "實驗" then
                add_dialogue("「當然， Erstam 在掌握了傳送藝術之後，將目光轉向了創造生命。在我記憶中的那個特別的夜晚，我們去了他的實驗室。他拉動了大量的控制桿和一些東西…在那之後我的記憶開始有點模糊了。我記得的下一件事就是在這種狀態下醒來。」")
                remove_answer("實驗")
            elseif answer == "傳送" then
                add_dialogue("「喔，恐怕關於這點我什麼都不能告訴你。畢竟，我只是瘋狂法師的助手。」")
                remove_answer("傳送")
            elseif answer == "創造生命" then
                add_dialogue("「這不令人驚訝嗎？這遠遠超出了我對生與死的理解。大腦對其可能帶來的後果感到難以置信。」")
                remove_answer("創造生命")
            else
                break
            end
        end
        end_conversation()
    end
end
