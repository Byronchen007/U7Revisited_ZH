--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=211, Thoxa)
function npc_thoxa_0211(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(211)
        start_conversation()
        add_dialogue("「書上寫道『來自異世界之英雄( Hero from Another World )將把終結當作開始來面對』！你是帶著你的三位夥伴進入我們這片土地的，他們必須在最後一刻在場，才能阻止災難的發生！」")
        add_dialogue("「你絕對不能在沒有你三位忠實夥伴的情況下進入這扇門，來自異世界之英雄( Hero from Another World )！」")
        add_dialogue("「有沒有其他人與你一同冒險並不重要，但你們四人必須通過這扇傳送門( portal )！」")
        add_answer({"歸來", "時光之沙", "毀滅", "鐘聲", "小教堂", "田地", "花園和果園", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "歸來" then
                add_dialogue("「Xenka 在幾個世紀前就失蹤了。沒有人知道她去了哪裡。」")
                add_dialogue("「然而，在她的著作中，Xenka 承諾會在末日臨近時回到我們身邊。到時她將會再次引導我們。」")
                remove_answer("歸來")
            elseif answer == "時光之沙" then
                add_dialogue("「在命運沙漏( Hourglass of Fate )中流動的是時光之沙( Sands of Time )。隨著每一粒沙的落下，就意味著我們又向毀滅邁進了一步。」")
                remove_answer("時光之沙")
            elseif answer == "毀滅" then
                add_dialogue("「如果你在任務中失敗，我們的世界將會終結…被現在正肆虐的風暴和地震撕裂。」")
                add_dialogue("「如果你在任務中失敗，我們的世界將會終結…被即將肆虐的地震撕裂。」")
                remove_answer("毀滅")
            elseif answer == "鐘聲" then
                add_dialogue("「鐘會響，但沒有人去敲它們。據說當所有的鐘都敲響時，就標誌著 Xenka 的歸來( return )。在此之前，它們標誌著我們日常生活的秩序。從小教堂( Chapel )到田地( field )，從田地到圖書館( library )，依此類推。」")
                remove_answer("鐘聲")
            elseif answer == "小教堂" then
                add_dialogue("「小教堂( Chapel )是我們冥想的地方。它也是所有僧侶聚集起來進行復活( resurrections )儀式的地方。Xenka 的預言之書就放在祭壇上，供所有人觀看。」")
                remove_answer("小教堂")
            elseif answer == "田地" then
                add_dialogue("「由於我們與這片土地的其他地方如此隔絕，我們種植自己的食物。而且既然食物關係到我們所有人，我們就共同分擔照料花園和果園( garden and orchard )的任務。」")
                remove_answer("田地")
            elseif answer == "花園和果園" then
                add_dialogue("「歡迎你從我們的田地裡拿取你所需要的東西。我們很樂意與你分享這片你正努力拯救的土地的恩賜。」")
                remove_answer("花園和果園")
            else
                break
            end
        end
        end_conversation()
    end
end
