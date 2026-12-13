--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=130, Guard12)
function npc_guard12_0130(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(130)
        start_conversation()
        add_dialogue("「站住！盤問你是我們的職責。你侍奉秩序( Order )還是侍奉混沌( Chaos )？」")
        add_answer({"我侍奉秩序", "出口", "通道", "我侍奉混沌", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "我侍奉秩序" then
                add_dialogue("「很好。我們被留在這裡監視任何可能從這些通道深處出現的混沌( Chaos )倖存者。除了這些門之外，這個地方沒有其他出口，而且依然沒有人能通過它們。」")
                remove_answer("我侍奉秩序")
            elseif answer == "出口" then
                add_dialogue("「如你所見，或你肯定會看到的，這不是一個能維持生命的地方。這裡沒有安全的出路。」")
                remove_answer("出口")
            elseif answer == "通道" then
                add_dialogue("「沒有合適的鑰匙，這些門是不會打開的。連我們也沒有鑰匙。這不是一個出口。」")
                remove_answer("通道")
            elseif answer == "我侍奉混沌" then
                add_dialogue("「感謝你表明身分。」")
                remove_answer("我侍奉混沌")
            else
                break
            end
        end
        end_conversation()
    end
end
