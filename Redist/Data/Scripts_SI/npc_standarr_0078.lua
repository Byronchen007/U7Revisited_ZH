--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=78, Standarr)
function npc_standarr_0078(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(78)
        start_conversation()
        add_dialogue("「你找我有什麼事，")
        add_dialogue("「我是盔甲匠 Standarr 。你找我有什麼事？」")
        add_answer({"Pomdirgun", "蒙利多頭盔", "Simon", "Marsten", "勇氣任務", "Brunt", "買", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Pomdirgun" then
                add_dialogue("「我嫉妒你有機會殺死 Pomdirgun 。我希望你讓他受盡了折磨！」")
                remove_answer("Pomdirgun")
            elseif answer == "蒙利多頭盔" then
                add_dialogue("「感謝你從哥布林手中解放了蒙利多頭盔。你確實贏得了冠軍騎士的頭銜。」")
                remove_answer("蒙利多頭盔")
            elseif answer == "Simon" then
                add_dialogue("「 Simon 是個哥布林間諜！我怎麼也想不到…」")
                remove_answer("Simon")
            elseif answer == "Marsten" then
                add_dialogue("「在他被捕之前，我為 Marsten 工作。畢竟，他是蒙利多城的代理領主。我為他創造了一種新型武器。一種與火接觸就會爆炸的高燃性粉末。你應該留意它。如果它落入哥布林手中，那將是一場災難。」")
                remove_answer("Marsten")
            elseif answer == "勇氣任務" then
                add_dialogue("「我們騎士有時會執行我們所謂的勇氣任務。很多時候，這些任務涉及進入森林突襲哥布林。其他時候，它們涉及進入一個名為大熔爐( Furnace )的地下城深處。那個地方充滿了令人枯萎的高溫，還有許多怪物住在那裡。最近，我們的一位騎士好朋友 Pendar 去大熔爐尋找他聽說過傳聞的寶藏。他一直沒有回來，我們很擔心他，想知道我們是否還會再見到他。也許，他正在花他的財寶！哈！」")
                remove_answer("勇氣任務")
            elseif answer == "Brunt" then
                add_dialogue("「我告訴你，從事鐵匠這個行業，人的肌肉會變得發達。我可以向你保證，我不是個弱者。但是，這個陪著智者巴特林穿過城鎮的傢伙 Brunt ，可能可以用他較弱的那隻手臂把我舉起來。他不是最聰明的傢伙，請注意。但壯得像頭牛！他在錦標賽中擊敗了我，不是靠技巧。而是靠純粹的肌肉。」")
                remove_answer("Brunt")
            elseif answer == "買" then
                add_dialogue("「你有興趣買還是賣？」")
                add_dialogue("「你想買武器還是盔甲？」")
                add_dialogue("「我只買盔甲，朋友，而且我不討價還價。」")
                add_dialogue("「也許改天吧。」")
                remove_answer("買")
            else
                break
            end
        end
        end_conversation()
    end
end
