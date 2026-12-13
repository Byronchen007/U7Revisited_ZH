--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=18, Filbercio)
function npc_filbercio_0018(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(18)
        start_conversation()
        add_dialogue("「又是你。你有什麼好消息嗎？」")
        add_answer({"改變話題", "職責", "法術", "負擔", "宮殿", "生活", "政治", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "改變話題" then
                add_dialogue("「但我們才剛開始啊！好吧，如果你堅持的話…」")
                remove_answer("改變話題")
            elseif answer == "職責" then
                add_dialogue("「你肯定已經注意到，身為領主法師的重擔深深壓在我的身上。我所有的時間都花在宮殿裡。我沒有自己的生活。我甚至很少研究新的法術。」")
                remove_answer("職責")
            elseif answer == "法術" then
                add_dialogue("「哼…」")
                add_dialogue("「教導你或任何其他人我獨有的驚人知識，有失我的身分。如果你想學習奧秘技藝，去煩 Melino 或 Columna 吧。」")
                remove_answer("法術")
            elseif answer == "負擔" then
                add_dialogue("「的確。有時我覺得我的臣民不懂得感激我。他們給了我財富和權力，但我卻給了他們我的人生！這算是一場公平的交易嗎？」")
                add_dialogue("「也許我應該去海岸邊的小屋生活。那樣壓力會小一點…」")
                remove_answer("負擔")
            elseif answer == "宮殿" then
                add_dialogue("「這不是一棟宏偉的古老建築嗎？大部分的底層房間都用來處理宮廷事務，而剩下的房間則是我的。」")
                add_dialogue("「別理會那些關於這裡有隱藏寶藏室的傳說。如果這裡有金子，我早就拿到了！」")
                remove_answer("宮殿")
            elseif answer == "生活" then
                add_dialogue("「當領主法師是很孤獨的。我有正常男人的需求，但我卻被市民的要求給淹沒了…」")
                add_dialogue("「我很感激妳的同情，女士。我也被妳吸引了。啊哈，妳以為我沒注意到妳的眼神嗎！」")
                add_dialogue("「但可惜，我已經名花有主了！女巫 Frigidazzi 是我現在的愛人，她不允許我有任何越軌行為。」")
                add_dialogue("「而且我也很嫉妒她的情感。我發現女人出了名的善變…」")
                remove_answer("生活")
            elseif answer == "政治" then
                add_dialogue("「法師之間的爭吵永無止境嗎？我們這裡有三個派系，每個派系都選出自己最喜歡的人進入月影城( Moonshade )評議會。」")
                add_dialogue("「作為妥協和經驗的代表，我總是被高階法師們選為領主法師。」")
                add_dialogue("「我的同僚領主是 Gustacio 和 Mortegro 。」")
                add_dialogue("「我的同僚領主是 Rotoluncia 和 Gustacio 。」")
                remove_answer("政治")
            else
                break
            end
        end
        end_conversation()
    end
end
