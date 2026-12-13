--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=19, Freli)
function npc_freli_0019(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(19)
        start_conversation()
        add_dialogue("「見到你真高興，")
        add_dialogue("！最近這裡發生了好多麻煩事…」")
        add_dialogue("「我需要你的幫忙！我需要你的幫忙！我有大麻煩了…」")
        add_answer({"綁架", "英雄", "沉悶", "月影城", "瘋狂法師", "Filbercio", "愛人", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「你應該問問 Andrio ——我肯定他能幫你！他很聰明。」")
                remove_answer("綁架")
            elseif answer == "英雄" then
                add_dialogue("「我知道你參與了許多大膽的冒險。我好想聽聽這一切！這裡的生活太沉悶了。除了研究魔法，我沒有其他感興趣的事。」")
                remove_answer("英雄")
            elseif answer == "沉悶" then
                add_dialogue("「因為在月影城( Moonshade )什麼事都沒發生過。至少，沒有像你那樣迷人的事。我敢打賭就連 Filbercio 也不曾見過像你這麼多事。」")
                remove_answer("沉悶")
            elseif answer == "月影城" then
                add_dialogue("「它是在幾個世紀前建立的，")
                add_dialogue("。傳說瘋狂法師本人從遙遠的地方旅行到這裡，並宣稱這片土地是他的。」")
                remove_answer("月影城")
            elseif answer == "瘋狂法師" then
                add_dialogue("「他的真名是 Erstam 。他被稱為瘋狂法師，是因為他多年前逃離城市，把我們的文明拋在腦後。沒有人真正知道他為什麼離開，但當時在場的一些人說他提到了鎮民『無謂的爭吵』。」")
                remove_answer("瘋狂法師")
            elseif answer == "Filbercio" then
                add_dialogue("「領主法師？他是所有法師中最偉大的一位，至少我是這麼聽說的。他以仁慈而嚴厲的手段統治著我們。當然，如果我被人看到和他的愛人在一起，我就不敢指望能成為他的朋友了。」")
                remove_answer("Filbercio")
            elseif answer == "愛人" then
                add_dialogue("「這只是傳聞，")
                add_dialogue("。不過，據說有人深夜看到他和冰霜女巫 Frigidazzi 在一起。」")
                remove_answer("愛人")
            else
                break
            end
        end
        end_conversation()
    end
end
