--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=52, Jendon)
function npc_jendon_0052(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(52)
        start_conversation()
        add_dialogue("「我早該知道你是個麻煩！問了那麼多問題…」")
        add_dialogue("「在神諭( Oracle )做出裁決之前，我不會和你說話的！」")
        add_dialogue("「我是 Jendon，")
        add_answer({"買賣", "老闆", "風暴", "房間", "情報", "人", "鎮民", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "買賣" then
                add_dialogue("「你想要來杯烈酒、熱騰騰的飯菜，還是想找個可以休息的房間？」")
                remove_answer("買賣")
            elseif answer == "老闆" then
                add_dialogue("「我以前都是招待那些白天喝海水、晚上喝麥酒的水手們。雖然不是群好看的人，但他們花的錢足以讓我維持生計。」")
                add_dialogue("「但自從那些該死的風暴摧毀了艦隊之後，生意就少得可憐了。」")
                add_dialogue("「以前有個小夥子幫我端酒。他媽媽負責煮飯和洗碗。但 Danysia 生病死了——治療師束手無策——年輕的 Rindor 出海了…再也沒有回來。」")
                remove_answer("老闆")
            elseif answer == "風暴" then
                add_dialogue("「我告訴你，這是邪惡的產物！我們是靠海吃飯的人。但這些風暴似乎不喜歡水面上的任何東西！」")
                add_dialogue("「所有的漁船不是被摧毀，就是被變成了根本不該碰到水的東西。Rindor 就遇到了這種事——他的船突然變成了一輛穀物車。車可浮不起來…」")
                remove_answer("風暴")
            elseif answer == "房間" then
                add_dialogue("「我以前經常把睡房租給路過的陌生人。但自從風暴開始後，我們就沒幾個客人了。」")
                add_dialogue("「房間的費用是每人 12 filari。你想要一間嗎？」")
                add_dialogue("「這是你的鑰匙。」")
                add_dialogue("「你的房間在樓上。」")
                remove_answer("房間")
            elseif answer == "情報" then
                add_dialogue("「你對什麼感興趣？」")
                add_dialogue("「晚點再來吧，")
                add_dialogue("。現在不是個好時機。」")
                remove_answer("情報")
            elseif answer == "人" then
                add_dialogue("「你想知道誰——鎮民還是陌生人？」")
                remove_answer("人")
            elseif answer == "鎮民" then
                add_dialogue("「你想了解誰？」")
                remove_answer("鎮民")
            else
                break
            end
        end
        end_conversation()
    end
end
