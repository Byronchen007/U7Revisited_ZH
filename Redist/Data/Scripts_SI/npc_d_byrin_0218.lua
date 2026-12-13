--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=218, D_Byrin)
function npc_d_byrin_0218(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(218)
        start_conversation()
        add_dialogue("「你瘋了嗎？為什麼要攻擊我？這是我的夢境！」 「如果我有一把雙手劍，我就把你切成肉醬！」 「我必須醒來…」")
        add_dialogue("「我一直想著何時會在這裡遇到你，聖者。」 「我料想你一定想要一些答案，毫無疑問。」 「或者，我也許可以為你唱首歌，讓你輕鬆上路。」")
        add_dialogue("「歡迎你，夢境同伴！」 「我是 Byrin ，職業是吟遊詩人。」 「你看起來很困惑。我敢保證你一定想要一些答案。」 「或者，我也許可以為為你唱首歌，讓你輕鬆上路。」")
        add_answer({"答案", "兩種方法", "果雷沼澤", "Rabindrinath", "不悅", "Siranush", "離開", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "答案" then
                add_dialogue("「你可能會發現答案只會引發更多的問題。」 「但我會盡力幫助你。」 「首先你應該知道，你正走在夢境者的土地上。」 「進入或離開這裡只有兩種方法。」")
                remove_answer("答案")
            elseif answer == "兩種方法" then
                add_dialogue("「進入這個領域的第一種方法是在安全的床上…」 「在每晚的睡眠中。」 「進入這裡的第二種方法要危險得多…」 「那就是落入果雷沼澤( Gorlab Swamp )的魔法之中。」")
                remove_answer("兩種方法")
            elseif answer == "果雷沼澤" then
                add_dialogue("「很久以前——甚至在蛇神教徒( Serpent people )以這片土地為家之前——一個名叫 Rabindrinath 的巫師發誓要摧毀和平的果雷鎮。但在小鎮的治療師 Siranush 反對他之後，邪惡的法術出錯了。」 「鎮上的居民沒有被消滅，而是被困在夢境的領域中…」 「連同那個瘋狂的巫師一起…」 「還有任何敢於進入果雷( Gorlab )周圍地區的人。」")
                remove_answer("果雷沼澤")
            elseif answer == "Rabindrinath" then
                add_dialogue("「在漫長的時間跨度裡， Rabindrinath 與 Siranush 進行了激烈的鬥爭。」 「他的每一次攻擊都被擊退了…」 「這讓他非常不悅。」")
                remove_answer("Rabindrinath")
            elseif answer == "不悅" then
                add_dialogue("「 Rabindrinath 藉由擾亂那些在夢中冒險來到這裡的人的思想來釋放他的憤怒。」")
                remove_answer("不悅")
            elseif answer == "Siranush" then
                add_dialogue("「 Siranush 是一個意志堅強的女人，她擊退了 Rabindrinath 對她子民的所有攻擊。」 「她不是巫師，我擔心她的力量總有一天會耗盡。」 「如果 Siranush 被擊敗，我確信 Rabindrinath 會把他的邪惡意圖轉向那些流浪的做夢者。」 「沒有 Siranush 的指引，進入這裡的人可能永遠都離不開了。」")
                remove_answer("Siranush")
            elseif answer == "離開" then
                add_dialogue("「正如我之前所說，進入做夢者的土地有兩種方式。」 「如果你是從舒適的床上來到這裡，你只需醒來即可返回清醒人類的土地。」 「但是，如果你是透過沼澤中的魔法來到這裡的，你必須在這裡死亡才能回到你的身體。」")
                remove_answer("離開")
            else
                break
            end
        end
        end_conversation()
    end
end
