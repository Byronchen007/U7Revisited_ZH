--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=3, Iolo)
function npc_iolo_0003(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(3)
        start_conversation()
        add_dialogue("「真是一段可怕的航程，")
        add_dialogue("。在我們航行經過巨蛇之柱後，我發誓我們一定是在飛…」")
        add_dialogue("「然而我們現在卻在船上。不知道我有沒有弄丟什麼…」")
        add_answer({"物品", "加入", "離隊", "Gwenno", "一首歌", "Shamino 的下落", "Dupre 的下落", "加入隊伍", "離開隊伍", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "物品" then
                add_dialogue("「我帶著很多物品，有些對你可能有用。你想要這些嗎？」")
                add_dialogue("「這些給你。」")
                add_dialogue("「你的朋友們必須幫忙拿這些東西。」")
                add_dialogue("「因為你拿不下剩下的")
                remove_answer("物品")
            elseif answer == "加入" then
                add_dialogue("「但是，")
                add_dialogue("，試煉守護者就站在這裡。如果你想作弊，至少也該偷偷地做…」")
                add_dialogue("「不准作弊，陌生人！」")
                add_dialogue("「我不能加入你，朋友。即使你想在試煉中作弊，我也不能幫你。我是你真正的朋友。」")
                remove_answer("加入")
            elseif answer == "離隊" then
                add_dialogue("「我很感激你對一個老人的關心，老朋友。然而，我們才剛開始這場冒險，我還夠敏捷，能跟上你的腳步！」")
                add_dialogue("「悉聽尊便，聖者。」")
                add_dialogue("「我帶著許多物品，其中有些對你可能有用。在我離開之前，你想要這些東西嗎？」")
                add_dialogue("「這些給你。」")
                remove_answer("離隊")
            elseif answer == "Gwenno" then
                add_dialogue("「我一生中從未有過比妳更真誠的朋友，")
                add_dialogue("。隨著我摯愛的 Gwenno 回到我身邊，她該在的地方，我的生命再次完整了。」")
                add_dialogue("「我好想念 Gwenno ，聖者。我希望我們能快點找到她，讓我能再次擁她入懷。」")
                add_dialogue("「我的心碎了！沒有我摯愛的女士，我的生命就毫無意義！哦，")
                remove_answer("Gwenno")
            elseif answer == "一首歌" then
                add_dialogue("「你想讓我重唱一首你已經聽過的歌嗎？還是想聽首新歌？」")
                add_dialogue("「我很抱歉…你已經聽過我所有的歌了。」")
                add_dialogue("「我現在想不出要唱什麼，")
                add_dialogue("。或許你晚點再問我…」")
                remove_answer("一首歌")
            elseif answer == "Shamino 的下落" then
                add_dialogue("「你無疑已經聽說了這個消息？ Shamino 又活過來了！僧侶們把他帶到了我們這裡。」")
                add_dialogue("「我想你離開對他的打擊比他願意表現出來的還要大。或者是他們告訴了他什麼…」")
                add_dialogue("「我想你突然離開對他的打擊比他願意表現出來的還要大。」")
                add_dialogue("「他往西進入了樹林，想要獨處。」")
                remove_answer("Shamino 的下落")
            elseif answer == "Dupre 的下落" then
                add_dialogue("「當然是在最近的酒館裡！」")
                remove_answer("Dupre 的下落")
            elseif answer == "加入隊伍" then
                add_to_party(3)
                add_dialogue("「沒問題，我們並肩作戰！」")
            elseif answer == "離開隊伍" then
                remove_from_party(3)
                add_dialogue("「好，我在附近等你隨時叫我。」")
            else
                break
            end
        end
        end_conversation()
    end
end
