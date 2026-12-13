--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=202, Metal_man)
function npc_metal_man_0202(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(202)
        start_conversation()
        add_dialogue("「站住！只有真正的秩序追隨者( follower of Order )才能通過這道傳送門。你是這樣的信徒嗎？」")
        add_dialogue("「很高興再次見到你，秩序的學者。」")
        add_dialogue("「我猜你是跟其他人一起過來的。」")
        add_answer({"我追隨秩序", "測驗", "問題", "給我測驗", "大聖殿", "冒名頂替者", "其他人", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "我追隨秩序" then
                add_dialogue("「也許吧，但在我允許你進入大聖殿之前，我必須測試你的知識。」")
                remove_answer("我追隨秩序")
            elseif answer == "測驗" then
                add_dialogue("「雖然我懷疑像你這樣的人會試圖欺騙我，但最近許多『追隨者』似乎並不是真正致力於秩序。」")
                add_dialogue("「事實上，我相信他們是冒名頂替者( impostors )，雖然他們確實回答了我提出的問題。」")
                remove_answer("測驗")
            elseif answer == "問題" then
                add_dialogue("「為了確保你是真正的秩序學生，我會要求你完成我們一本偉大著作中的句子，而且你必須說出書名。」")
                add_dialogue("「只有虔誠的秩序學生才會知道答案。」")
                remove_answer("問題")
            elseif answer == "給我測驗" then
                add_dialogue("「哪本書告訴我們，『在所有交易中保持真誠與公平，將為你提供比以往更多的力量。』」")
                add_dialogue("「『你過去很堅強，你將變得更堅強。你的力量將在真理中得到昇華。』」")
                add_dialogue("「一本好書，一本能引導秩序門徒達到新意識的書。我建議你讀讀看。那時你就會意識到你給的答案是錯的。」")
                add_dialogue("「Shushuro 確實是個偉人。要是我這空洞的腦袋也能如此開明就好了。但至少我明白我引用的話並不是出自那本書。或許你應該回到城市，進一步研讀你的書本。」")
                remove_answer("給我測驗")
            elseif answer == "大聖殿" then
                add_dialogue("「在這條走廊的盡頭就是秩序的大聖殿( grand shrine of Order )。那是大祭司舉行儀式開啟光之牆( Wall of Lights )的地方。」")
                remove_answer("大聖殿")
            elseif answer == "冒名頂替者" then
                add_dialogue("「雖然我不該這麼說，但他們似乎，我們這樣說吧，不太聰明。他們似乎很難回答我最簡單的問題。」")
                add_dialogue("「他們其中一人甚至威脅說，如果我打不開這道傳送門，就要把我大卸八塊。但只有那個大個子正確地回答了所有問題。只有他不是個傻瓜。」")
                remove_answer("冒名頂替者")
            elseif answer == "其他人" then
                add_dialogue("「我之前提到的其他人。或者我有提過他們嗎？我想我有提到最近的『信徒』似乎並不真正虔誠。」")
                add_dialogue("「事實上，我相信他們是冒牌貨，雖然他們通過了我對他們的測試。」")
                remove_answer("其他人")
            else
                break
            end
        end
        end_conversation()
    end
end
