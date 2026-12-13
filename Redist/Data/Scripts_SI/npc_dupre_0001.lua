--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=1, Dupre)
function npc_dupre_0001(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(1)
        start_conversation()
        add_dialogue("「再次見到你真好，")
        add_dialogue("！我知道你很快就會回來，所以我一直在這間店裡等你。」")
        add_dialogue("「我會付的，你別擔心！」")
        add_answer({"好消息", "加入", "離隊", "Shamino 的下落", "Iolo 的下落", "Boydon 的下落", "告辭", "加入隊伍", "離開隊伍", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "好消息" then
                add_dialogue("「但我應該讓 Iolo 來告訴你…」")
                add_dialogue("「法師 Gustacio 同意幫助我們，只要我們願意協助他進行實驗。」")
                add_dialogue("「他跟我打賭說你無法在自由山地牢( Dungeon Freedom )中倖存下來，但我告訴他你比任何地牢都要堅韌！」")
                add_dialogue("「我想你的生還一定會讓他印象深刻…」")
                remove_answer("好消息")
            elseif answer == "加入" then
                add_dialogue("「但是 Shmed 爵士說考驗只能一個人參加，")
                add_dialogue("！我不能跟你一起去。」")
                add_dialogue("「這是我的榮幸！」")
                add_dialogue("「但是你已經有這麼多同伴了，")
                remove_answer("加入")
            elseif answer == "離隊" then
                add_dialogue("「在這種時候離開你？你肯定在開玩笑。前進！」")
                add_dialogue("「我真不想離開你。但既然你堅持…」")
                remove_answer("離隊")
            elseif answer == "Shamino 的下落" then
                add_dialogue("「我有個好消息——僧侶們將健康完好的 Shamino 還給我們了！這事他會親自向你解釋。」")
                add_dialogue("「因為不像我這麼有耐心，")
                add_dialogue("，我們的好朋友 Shamino 已經去樹林裡打獵了。」")
                add_dialogue("「他從這裡往西走，前往魔法森林去了。」")
                remove_answer("Shamino 的下落")
            elseif answer == "Iolo 的下落" then
                add_dialogue("「好詩人對你的突然離去感到非常不安，並不斷地向法師們詢問你的下落。」")
                add_dialogue("「他贏得了魔法師 Gustacio 的友誼，並開始協助這位尊者進行研究。我們可以在那裡找到他。」")
                remove_answer("Iolo 的下落")
            elseif answer == "Boydon 的下落" then
                add_dialogue("「你絕對不會相信！Boydon 和 Canton 區年輕的 Bucia 變得非常要好，花了很多時間跟她在一起。」")
                add_dialogue("「如果我們能找到她，我們就能找到他！」")
                remove_answer("Boydon 的下落")
            elseif answer == "告辭" then
                add_dialogue("「在我們繼續前進之前，聖者，我想我們應該盤點一下我們的物資。」")
                add_dialogue("「那場該死的風暴把我所有的裝備都換成了無用的垃圾！就連我附魔的盾牌也沒了！」")
                add_dialogue("「如果沒有合適的裝備，我們是不可能撐太久的。也許如果我們能找到這些垃圾從哪來，我們就能找到我們精良的裝備了。」")
                add_dialogue("「我會列一張清單。」")
                remove_answer("告辭")
            elseif answer == "加入隊伍" then
                add_to_party(1)
                add_dialogue("「沒問題，我們並肩作戰！」")
            elseif answer == "離開隊伍" then
                remove_from_party(1)
                add_dialogue("「好，我在附近等你隨時叫我。」")
            else
                break
            end
        end
        end_conversation()
    end
end
