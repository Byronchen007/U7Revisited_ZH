--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=2, Shamino)
function npc_shamino_0002(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(2)
        start_conversation()
        add_dialogue("「別死，我親愛的國王…」")
        add_dialogue("「Beatrix ，是妳嗎？」")
        add_dialogue("「我原諒你拋棄了我們，Shamino 國王。為了證明我對你的愛勝過永恆，我將治癒你的傷口。」")
        add_answer({"你是怎麼來的？", "死亡", "消息", "口信", "禮物", "加入", "離隊", "加入隊伍", "離開隊伍", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "你是怎麼來的？" then
                add_dialogue("「僧侶們來了並把我帶到這裡，說我在這裡是非常重要的事。」")
                add_dialogue("「那個叫 Karnax 的人說我必須完成我的使命，否則世界本身將處於危險之中…」")
                remove_answer("你是怎麼來的？")
            elseif answer == "死亡" then
                add_dialogue("「沒錯，我們上次見面時我已經死了。然而，善良的僧侶們找到了我的屍體，並讓我重獲生命。」")
                remove_answer("死亡")
            elseif answer == "消息" then
                add_dialogue("「老實說，這不是我的消息——這是我們的好朋友，吟遊詩人的。你應該去問 Iolo 。」")
                add_dialogue("「快點，我們去找 Iolo 。他能告訴你關於那個發現的一切！」")
                add_dialogue("「這裡的法師對外地人不友善，但你能活下來肯定會讓他們印象深刻。」")
                add_dialogue("「特別是，我相信那個叫 Gustacio 的人現在會傾向於幫助我們。我們去找他吧。」")
                remove_answer("消息")
            elseif answer == "口信" then
                add_dialogue("「我有機會與法師 Frigidazzi 共度了幾個小時，你就是因為她才被囚禁的。」")
                add_dialogue("「她請我向你表達她的歉意，並送你三件禮物。」")
                add_dialogue("「女巫 Frigidazzi 秘密與我會面，並對你的遭遇表達了她的悲傷。」")
                add_dialogue("「我想她喜歡你，")
                remove_answer("口信")
            elseif answer == "禮物" then
                add_dialogue("「這些耳環是古代設計的，我被告知它們會非常適合妳。」")
                add_dialogue("「請注意它們上面刻有巨蛇盧恩符文，女士。」")
                add_dialogue("「還有一張魔法卷軸，上面寫著防禦高溫的咒語。在我們冒險進入地下通道之前，會需要這個的。」")
                add_dialogue("「我帶來了三件來自你愛慕者的禮物——一張魔法卷軸、一對耳環，還有一張便條紙。」")
                remove_answer("禮物")
            elseif answer == "加入" then
                add_dialogue("「無視騎士試煉的規則？")
                add_dialogue("，我真震驚。」")
                add_dialogue("「非常感激！」")
                add_dialogue("「我很想加入你，老朋友，但我看得出來你已經有了一支龐大的隊伍。」")
                remove_answer("加入")
            elseif answer == "離隊" then
                add_dialogue("「可是我們才剛開始啊，聖者！冒險還在等著我們，我怎麼能閒站在這裡？」")
                add_dialogue("「如果你是這麼希望的話…」")
                remove_answer("離隊")
            elseif answer == "加入隊伍" then
                add_to_party(2)
                add_dialogue("「沒問題，我們並肩作戰！」")
            elseif answer == "離開隊伍" then
                remove_from_party(2)
                add_dialogue("「好，我在附近等你隨時叫我。」")
            else
                break
            end
        end
        end_conversation()
    end
end
