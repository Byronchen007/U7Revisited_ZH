--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=66, G_Simon)
function npc_g_simon_0066(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(66)
        start_conversation()
        add_dialogue("「你殺了我！我的血正在流失…這都是因為 Pomdirgun ，那個叛徒！」")
        add_dialogue("「靠近點，好讓我在死前誇耀一下我的事蹟。」")
        add_answer({"事蹟", "軍事機密", "Pomdirgun", "忠誠的歲月", "許多年前", "掩護", "復仇", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "事蹟" then
                add_dialogue("「我是一個哥布林！這些年來我一直生活在那些愚蠢的騎士中間，沒有任何人懷疑！！是的！我向我的哥布林同胞提供了蒙利多城的所有軍事機密！」")
                remove_answer("事蹟")
            elseif answer == "軍事機密" then
                add_dialogue("「沒錯！我向 Pomdirgun 國王轉達了巡邏計畫和其他軍事資訊。對幼鹿塔( Fawn Tower )的襲擊能成功全靠我！蒙利多城的冠軍騎士( Knight Champion )會被伏擊也是因為我的聰明才智！」")
                remove_answer("軍事機密")
            elseif answer == "Pomdirgun" then
                add_dialogue("「他是我們的領袖！但他出賣了我！這就是為什麼我要告訴你這些！他答應把蒙利多頭盔( Helm of Monitor )給我，但那個貪婪的混蛋卻把它留給了自己！在我為哥布林效忠了這麼多年之後，我理應得到它！哼，我必須復仇！」")
                remove_answer("Pomdirgun")
            elseif answer == "忠誠的歲月" then
                add_dialogue("「沒錯！我在蒙利多城待的時間比這裡的任何人都長！我是許多、許多年前來到這個城鎮的！」")
                remove_answer("忠誠的歲月")
            elseif answer == "許多年前" then
                add_dialogue("「是 Pomdirgun 的父親弄到了魔法藥水，讓我改變了外貌。但現在…我厭倦了做一個人類！我想再當一次哥布林！我已經浪費了我的一生！我想死…」")
                remove_answer("許多年前")
            elseif answer == "掩護" then
                add_dialogue("「一位月影城的法師製造了一種藥水，讓我們能擁有類似人類的外表。但這會上癮！我不能沒有它…」")
                remove_answer("掩護")
            elseif answer == "復仇" then
                add_dialogue("「嗯…也許你想知道 Pomdirgun 營地的秘密地點？如果你答應殺死 Pomdirgun 國王，我就告訴你！」")
                add_dialogue("「在騎士森林( Knights' Forest )裡，騎士考驗的北方，有一棵巨大的枯樹( Great Dead Tree )。你會認出它的，因為它被岩石包圍著。附近隱藏著一條通往地底深處的古老樓梯。」")
                add_dialogue("「這會通向一條通道，帶你前往隱藏在一個秘密山谷裡的首領村莊。從來沒有人類踏足過那裡…」")
                add_dialogue("「但是要小心！粗心大意的人將面臨許多挑戰，而你必須活下來，把 Pomdirgun 的頭劈成兩半！」")
                remove_answer("復仇")
            else
                break
            end
        end
        end_conversation()
    end
end
