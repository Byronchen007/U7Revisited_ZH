--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=63, Caladin)
function npc_caladin_0063(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(63)
        start_conversation()
        add_dialogue("「我以前在蒙利多城沒見過你。你是新來的。歡迎！」")
        add_dialogue("「原來又是你。很高興見到你！我該如何幫助你？」")
        add_answer({"蒙利多頭盔", "Simon", "Pomdirgun", "棕色瓶子", "Marsten", "名字", "冠軍騎士", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "蒙利多頭盔" then
                add_dialogue("「你找回了蒙利多頭盔並證明了自己是我們的冠軍騎士。你是我們之中最優秀的，是我們所有人被衡量的標準。記住，如果你要離開我們的城市，你就帶著我們的榮譽。你的職責不僅是為蒙利多城服務，還要幫助恢復世界的平衡。這就是冠軍騎士的使命。」")
                remove_answer("蒙利多頭盔")
            elseif answer == "Simon" then
                add_dialogue("「所以， Simon 是一個偽裝的哥布林！你能揭開他的秘密，真是相當聰明的推論。」")
                remove_answer("Simon")
            elseif answer == "Pomdirgun" then
                add_dialogue("「這個鎮上沒有人會為那個惡毒的哥布林混蛋哀悼。我只希望我能和你在一起，好親眼看著他結束生命。」")
                remove_answer("Pomdirgun")
            elseif answer == "棕色瓶子" then
                add_dialogue("「你在森林裡找到了證據？好想法！你應該成為巨熊而不是野狼…」")
                add_dialogue("「我對瓶子一無所知，但也許你可以問問酒館的 Lucilla 。或者也許是雜貨商 Krayg 。」")
                add_dialogue("「也許 Luther 是對的！作為雜貨商， Krayg 可以弄到許多種類的瓶子…」")
                remove_answer("棕色瓶子")
            elseif answer == "Marsten" then
                add_dialogue("「多虧了你，惡棍 Marsten 現在正待在我們的監獄裡。」")
                add_dialogue("「他是獵豹指揮部( Leopard Command )的首領，也是我們鎮現任的領主。」")
                remove_answer("Marsten")
            elseif answer == "名字" then
                add_dialogue("「我叫 Caladin ，是以我祖父的名字命名的。他曾是一位冠軍騎士！」")
                add_dialogue("「如果我發現是誰拿了他的骨灰甕，我會扭斷他的脖子！你能想像嗎，竟然有人偷了死者的骨灰？」")
                add_dialogue("「你忘了嗎？哎呀，我是 Caladin 啊！」")
                remove_answer("名字")
            elseif answer == "冠軍騎士" then
                add_dialogue("「蒙利多城的冠軍騎士是贏得佩戴勇氣頭盔權利的人。」")
                add_dialogue("「既然你找回了它，那權利自然就落到了你身上。」")
                add_dialogue("「目前，頭盔在哥布林手中。他們殺了我們上一任冠軍騎士 Astrid 時，奪走了頭盔。必須找回頭盔，並為 Astrid 報仇…！」")
                remove_answer("冠軍騎士")
            else
                break
            end
        end
        end_conversation()
    end
end
