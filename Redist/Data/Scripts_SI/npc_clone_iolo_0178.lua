--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=178, Clone_Iolo)
function npc_clone_iolo_0178(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(178)
        start_conversation()
        add_dialogue("「感謝上蒼我找到你了！你消失了…」")
        add_dialogue("「當守護者出現時，我們擔心你被抓走了。你必須快點，我找到一個讓你回家的方法了！」")
        add_answer({"消失", "不是對手", "滑動門", "鼓聲", "守護者", "無可避免", "自我毀滅", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "消失" then
                add_dialogue("「前一刻你還站在石柱之間…下一刻，你就不見了！」 「Zhelkas 那個惡魔笑著說這片土地終於擺脫你了。Dupre 試圖殺死他，但他不是那石像鬼力量的對手。然後守護者就來了…」")
                remove_answer("消失")
            elseif answer == "不是對手" then
                add_dialogue("「Dupre 奮勇戰鬥，聖者。但 Zhelkas 把他扔到一邊，跑進了洞穴。」 「就在鼓聲響起前，我聽到其中一扇滑動門打開了。」")
                remove_answer("不是對手")
            elseif answer == "滑動門" then
                add_dialogue("「吊橋，聖者！那是唯一擋在我們和巨魔之間的東西！Zhelkas 一定是把它們放下來了…」 「我們必須逃跑，趁現在還有時間！」")
                remove_answer("滑動門")
            elseif answer == "鼓聲" then
                add_dialogue("「Zhelkas 說鼓聲是巨魔正在移動的信號。」 「我們必須逃走，聖者，鼓聲越來越大了！」")
                add_dialogue("「你願意和你老朋友 Iolo 一起逃走嗎？」")
                add_dialogue("「當你聽到守護者說了些什麼，你就會重新考慮的…」")
                add_dialogue("「Zhelkas 說沒有你這片土地會更好。守護者說毀滅已無可避免。既然我們都會死，為何還要留下？」")
                remove_answer("鼓聲")
            elseif answer == "守護者" then
                add_dialogue("「在你消失後，守護者對我們說話了。」")
                add_dialogue("「守護者說他已經對巨蛇之島上的遊戲感到厭倦。現在毀滅已無可避免了…」")
                add_dialogue("「守護者說要告訴你，他要更換場地了…」")
                remove_answer("守護者")
            elseif answer == "無可避免" then
                add_dialogue("「守護者說現在平衡再也無法恢復了。他說這片土地很快就會自我毀滅…我們也會一起陪葬。」")
                remove_answer("無可避免")
            elseif answer == "自我毀滅" then
                add_dialogue("「失去了平衡，地震和風暴將會持續，直到連一塊完整的岩石都不剩。很快大海就會吞噬這片土地剩下的一切。」")
                add_dialogue("「你在這裡無能為力了，聖者！如果我們留下，將會被粉碎並拖入海浪之下！」")
                remove_answer("自我毀滅")
            else
                break
            end
        end
        end_conversation()
    end
end
