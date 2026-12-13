--- Best guess: Manages Trent's dialogue in Skara Brae, progressing the Soul Cage quest, handling Rowena's return, iron bar delivery, and cage completion, with topic selection.
function npc_trent_dialogue_1007()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    var_0000 = find_nearest(747, -142)
    var_0001 = get_lord_or_lady()
    if not get_flag(449) then
        if get_flag(424) then
            if var_0000 then
                add_dialogue("那個高大的幽靈繼續忙碌著，但這回他一邊敲打著牢籠的鐵條，一邊吹起優美而哀傷的口哨。")
            else
                add_dialogue("「咦，牢籠跑到哪裡去了？我敢肯定剛才還在這裡的。在找到牢籠之前，我沒辦法繼續進行下去！」")
                return
            end
        else
            add_dialogue("Trent 在他被燒毀的店鋪殘骸旁來回踱步。當他看見你回來時，立刻衝上前來，急切地尋找他的愛妻 Rowena。")
            var_0002 = get_party_list2()
            if get_npc_name(-144) and table.contains(var_0002, get_npc_name(-144)) then
                add_dialogue("這對命運多舛的戀人衝向彼此，在幽魂的擁抱中緊緊相依。一時間，你幾乎分不清哪一個靈體是誰。你隱約看見 Trent 重新將戒指戴回 Rowena 的手指上。~~隨後，兩人緩緩轉過身來面對著你。「你為我們付出太多了，但願你在幫助我們的同時，也能對你自己的使命有所助益。」Trent 向你鞠躬致意，接著轉頭凝望著他美麗的妻子。")
                remove_from_party(144)
                set_schedule_type(144, 15)
                set_flag(422, true)
                return
            else
                add_dialogue("「有什麼我能幫你的嗎， " .. var_0001 .. "？是不是有什麼事我忘記了？」他困惑地看著你。")
            end
        end
    end
    add_answer({"告辭", "接下來呢"})
    if not get_flag(449) then
        add_answer({"解救", "靈魂之籠"})
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)
        if lower == "靈魂之籠" then
            add_dialogue("「這是一個特製的牢籠，依照人形打造而成。Mordra 女士說，只要將它放進靈魂之井中，就能困住巫妖 Horance。」他的聲音聽起來比先前柔和許多。")
            remove_answer("靈魂之籠")
        elseif lower == "解救" then
            add_dialogue("「是的，你會幫我解救她的，對吧？」他的語氣又恢復了幾分銳利。")
            var_0003 = ask_yes_no()
            if var_0003 then
                add_dialogue("他緊握鐵鎚柄的手放鬆了下來，並感激地微笑著。~~「你無法想像這對我有多重要。謝謝你。」")
            else
                add_dialogue("他緊握鐵鎚柄的手用力收緊。「你最好趕快出發！要是你敢怠慢，我就當你改變心意了！」")
                return
            end
            remove_answer("解救")
        elseif lower == "接下來呢" then
            var_0004 = utility_party_has_items_1073(359, 359, 264, 1, 357)
            if get_flag(424) then
                add_dialogue("「那還用說，我懇求你幫我把親愛的 Rowena 帶回我身邊，」他哀求道。")
            elseif not var_0004 then
                add_dialogue("「我需要一根鐵條來完成這個牢籠。鎮上的墓園裡可以找到好幾根。」")
                remove_answer("接下來呢")
            else
                add_dialogue("「啊，我正需要你帶著的那根鐵條。」他伸出手，從你手中接過鐵條。")
                var_0005 = remove_party_items(false, 359, 359, 264, 1)
                add_dialogue("「有了這個，我很快就能完工。我在處理牢籠的時候，你就在這兒等著吧。」")
                add_dialogue("「把這牢籠拿去找 Mordra 女士，她會告訴你更多關於它的事情與用法。」")
                set_flag(463, true)
                item_hourglass_quest_0279(1, objectref)
                return
            end
        elseif lower == "犧牲" then
            add_dialogue("「在與我的愛人重逢之前，這件事我想都沒辦法去想。」在這點上，他的態度顯得十分堅決。")
            remove_answer("犧牲")
        elseif lower == "告辭" then
            add_dialogue("「拜託，快一點。我的愛人每多忍受 Horance 噁心的存在一秒，都像是一把刀刺在我的心頭。」他開始在店裡踱起步來。")
            return
        end
    end
    return
end