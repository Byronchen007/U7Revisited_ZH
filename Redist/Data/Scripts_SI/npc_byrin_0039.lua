--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=39, Byrin)
function npc_byrin_0039(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(39)
        start_conversation()
        add_dialogue("「我想知道我什麼時候會在這裡遇見你，聖者。毫無疑問，你會想要一些解答。或者也許我可以為你唱首歌，以舒緩你的旅程。」")
        add_dialogue("「歡迎，夢境中的同伴！我是 Byrin ，職業是流浪藝人。你看起來很困惑。我敢保證你會想要一些解答。或者也許我可以為你唱首歌，以舒緩你的旅程。」")
        add_dialogue("「啊，歡迎來到沉睡公牛( Sleeping Bull )，高貴的女士！我是 Byrin ，一個流浪藝人…或者你也可以叫我吟遊詩人。我知道幾個能打動你勇敢之心的故事或曲子。」")
        add_answer({"解答", "兩種方法", "Gorlab 沼澤", "Rabindrinath", "不滿", "Siranush", "離開", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "解答" then
                add_dialogue("「你可能會發現，解答只會引出更多問題。但我會盡力幫助你。首先你必須知道，你現在正走在夢境的國度裡。進入或離開這裡只有兩種方法。」")
                remove_answer("解答")
            elseif answer == "兩種方法" then
                add_dialogue("「進入這個領域的第一種方法，是在你安全舒適的床上…在你的夜間睡眠中。第二種進入這裡的方法要危險得多…那便是成為 Gorlab 沼澤( Gorlab Swamp )中那些魔法的獵物。」")
                remove_answer("兩種方法")
            elseif answer == "Gorlab 沼澤" then
                add_dialogue("「很久以前——甚至在蛇神教徒將這片土地作為家園之前——一位名叫 Rabindrinath 的巫師發誓要摧毀和平的 Gorlab 鎮。但鎮上的治療師 Siranush 反對他，於是那邪惡的法術出現了偏差。鎮上的居民並沒有被摧毀，而是被困在夢境的領域中…還有那個瘋狂的巫師…以及任何敢於踏入 Gorlab 範圍的人。」")
                remove_answer("Gorlab 沼澤")
            elseif answer == "Rabindrinath" then
                add_dialogue("「隨著時間的推移， Rabindrinath 與 Siranush 展開了激烈的鬥爭。他的每一次攻擊都被擊退了…這讓他非常不滿。」")
                remove_answer("Rabindrinath")
            elseif answer == "不滿" then
                add_dialogue("「 Rabindrinath 透過擾亂那些來到這裡冒險的人的夢境，來發洩他的憤怒。」")
                remove_answer("不滿")
            elseif answer == "Siranush" then
                add_dialogue("「 Siranush 是個意志堅強的女人，她擊退了 Rabindrinath 對她的人民發起的所有攻擊。她不是巫師，我擔心她的力量總有一天會衰退。如果 Siranush 被擊敗，我確信 Rabindrinath 將會把他的邪惡意圖轉向那些徘徊的夢想家。如果沒有 Siranush 的指引，進入這裡的人可能永遠也無法離開。」")
                remove_answer("Siranush")
            elseif answer == "離開" then
                add_dialogue("「正如我之前所說，有兩種方法可以進入夢想家的國度。如果你是從舒適的床上來到這裡的，你只需醒來，就會回到清醒的世界。但是，如果你是透過沼澤中的魔法來到這裡的，你必須死在這裡才能回到你的身體。」")
                remove_answer("離開")
            else
                break
            end
        end
        end_conversation()
    end
end
