--- Best guess: Manages Aurvidlem's dialogue in Vesper, a gargoyle provisioner critical of Ansikart's leadership and concerned about Wis-Sur's change.
function npc_aurvidlem_0219(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(219)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(664) then
            add_dialogue("站在你面前的石像鬼臉上掛著一副陰沉的表情。")
            set_flag(664, true)
        else
            add_dialogue("「向你致意，人類。」Aurvidlem 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Aurvidlem。認出你是聖者。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「為 Vesper 的其他族人供應物資。」")
                add_answer({"Vesper", "其他族人", "購買物資"})
            elseif answer == "Vesper" then
                add_dialogue("「是一座充滿偏見與仇恨的城鎮。知道人類正等著我們挑起暴力衝突。」")
                add_dialogue("「認為人類自作自受，」他聳聳肩，「但希望我的同胞們能展現出更多的克制。」")
                remove_answer("Vesper")
            elseif answer == "購買物資" then
                var_0000 = get_schedule_type(get_npc_name(219))
                if var_0000 ~= 7 then
                    add_dialogue("「此時不營業。明天再來購買物資。」")
                else
                    var_0001 = get_party_gold()
                    utility_shop_0844()
                    var_0002 = get_party_gold()
                    if var_0001 - var_0002 > 29 then
                        set_flag(639, true)
                    end
                end
                remove_answer("購買物資")
            elseif answer == "其他族人" then
                if get_flag(639) then
                    add_dialogue("「鎮上只住著少數幾位石像鬼。主要認識 Wis-Sur，還有，」他輕哼一聲，「Ansikart。另外也知道一些無翼者。」")
                    add_answer("Ansikart")
                else
                    add_dialogue("「鎮上只住著少數幾位石像鬼。主要認識 Wis-Sur 與 Ansikart，另外也知道一些無翼者。」")
                end
                remove_answer("其他族人")
            elseif answer == "Ansikart" then
                add_dialogue("他的雙眼迅速左右掃視，最後才停留在你身上。")
                add_dialogue("「知道自從 Wis-Sur 發生轉變後，Ansikart 獲得了過多的敬重。確信自己研讀得更多，會是這裡更明智且更好的領袖。對推舉 Ansikart 這個選擇感到不滿。」")
                add_answer("轉變")
                remove_answer("Ansikart")
            elseif answer == "轉變" then
                add_dialogue("「不確定轉變何時發生，但對 Wis-Sur 影響甚鉅。如今見他避開他人並將自己關起來。對 Wis-Sur 感到擔憂。」")
                remove_answer("轉變")
            elseif answer == "告辭" then
                add_dialogue("「向你道別。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(219)
    end
    return
end