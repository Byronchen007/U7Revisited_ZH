--- Best guess: Manages the Ferryman of Skara Brae's dialogue, handling payment for passage, return trips, and refusal of sacrifice, with party member interactions (Shamino, Spark, Iolo).
function npc_ferryman_skara_brae_0155(eventid, objectref)
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(285)
        var_0000 = npc_id_in_party(2)
        var_0001 = npc_id_in_party(3)
        var_0002 = get_player_name()
        if not get_flag(435) then
            add_dialogue("船上那個兜帽遮面的身影對你完全視若無睹。")
            return
        end
        if not get_flag(408) then
            add_answer("犧牲")
        end
        if not get_flag(451) then
            add_dialogue("眼前一艘幽靈船上立著一個高大的骷髏身影。他朝你伸出手，用陰森低沉的嗓音說道：「我是 Skara Brae 的擺渡人……欲渡迷霧海峽……須付兩枚錢幣。」")
            set_flag(451, true)
        elseif not get_flag(407) then
            add_dialogue("Skara Brae 的擺渡人立於幽靈船上，伸出手等待任何願付渡資之人。")
        else
            add_dialogue("Skara Brae 的擺渡人立於幽靈船上，將長篙橫抱胸前。他察覺到你走近。「返回大陸……不必付費。」")
            add_answer("返回")
        end
        if get_flag(419) then
            add_dialogue("他似乎有些慍怒。「我說過我會待在這裡……直到永恆的盡頭。」")
        end
        add_answer({"告辭", "Skara Brae", "迷霧海峽", "擺渡人", "職業", "姓名"})
        if not get_flag(407) then
            add_answer("付費")
        end
        while true do
            local answer = get_answer()
            if type(answer) ~= "string" then
                answer = get_answer()
            end
            if type(answer) ~= "string" then
                break
            end
            local response = string.lower(answer)
            if response == "姓名" then
                add_dialogue("「我乃……擺渡人。」他的聲音宛如船身搖晃般發出咯吱聲響。")
                remove_answer("姓名")
            elseif response == "職業" then
                add_dialogue("擺渡人起初沒有回應，只是困惑地左右搖了搖頭。「我乃……擺渡人。」")
            elseif response == "擺渡人" then
                add_dialogue("「正是，只要付我渡資……我便能載你渡過迷霧海峽。」")
                remove_answer("擺渡人")
            elseif response == "迷霧海峽" then
                add_dialogue("他側過身，舉起白骨手掌朝船下泛著的水面揮掃了一圈。「此處……便是迷霧海峽。」")
                remove_answer("迷霧海峽")
            elseif response == "Skara Brae" then
                if not get_flag(407) then
                    add_dialogue("他轉過身，伸手指向西方海面彼端。「那裡……」")
                    if not (var_0001 and var_0000) then
                        second_speaker(3, 0, "「呃…… " .. var_0002 .. "，你確定我們非去那邊不可嗎？」")
                        second_speaker(2, 0, "「怎麼了，Shamino？你該不會是在——害怕吧？」")
                        second_speaker(3, 0, "「當然沒有！我只是……呃，我……哎，算了！走吧！」")
                        var_0003 = npc_id_in_party(1)
                        if var_0003 then
                            second_speaker(1, 0, "Iolo 瞇起雙眼，臉上露出一副居高臨下的神情。~~「那我猜你肯定無所畏懼囉？」他對 Spark 說道。")
                            second_speaker(2, 0, "「才不是呢，先生。我才不怕區區一具骷髏，」他說道。然而當他望向擺渡人時，卻還是嚥了口口水。")
                        end
                        switch_talk_to(285)
                    end
                else
                    add_dialogue("那道消瘦枯槁的身影彷彿困惑地環顧四周。「此處……便是 Skara Brae。」")
                end
                remove_answer("Skara Brae")
            elseif response == "付費" or response == "返回" then
                remove_answer({"返回", "付費"})
                if not get_flag(407) then
                    add_dialogue("「你可願付我渡資……乘船前往 Skara Brae？」")
                    var_0004 = ask_yes_no()
                    if var_0004 then
                        var_0005 = remove_party_items(true, 359, 359, 644, 2)
                        if var_0005 then
                            add_dialogue("你將錢幣放進幽魂掌心，他那白骨手指隨即合攏握住。「上船吧……若你想前往……亡靈之島。」")
                            utility_ship_0898(objectref)
                        else
                            add_dialogue("「未見足額渡資……我絕不開船。」")
                        end
                    else
                        add_dialogue("「罷了。」他看起來似乎有些失望。")
                    end
                else
                    add_dialogue("「你可想要……返回大陸？」")
                    var_0004 = ask_yes_no()
                    if var_0004 then
                        var_0006 = get_npc_name(-144)
                        var_0007 = get_party_list2()
                        var_0008 = get_npc_name(-147)
                        if table.contains(var_0007, var_0006) or table.contains(var_0007, var_0008) then
                            add_dialogue("兜帽下的擺渡人似乎微微一笑，並示意你再度登上他的幽靈船。")
                            utility_ship_0898(objectref)
                        else
                            add_dialogue("「我不得載運亡靈前往大陸。」他將長篙橫在身前，擋住了你登船的去路。")
                        end
                    else
                        add_dialogue("你彷彿看見他兜帽深處本該是雙眼的地方閃爍著蒼白的火光。隨著他一聲嘆息，火光隨即黯淡下來：「罷了……」")
                    end
                end
            elseif response == "犧牲" then
                if not get_flag(409) then
                    add_dialogue("有那麼一瞬間，你彷彿看見一抹希望的神色閃過擺渡人的骷髏面龐，隨即又消逝無蹤。「我必須恪盡職守……直到永恆的盡頭。」")
                    remove_answer("犧牲")
                    set_flag(409, true)
                else
                    add_dialogue("「別拿解脫的希望……來戲弄我。我必須恪盡職守……直到永恆的盡頭。」")
                    remove_answer("犧牲")
                end
            elseif response == "告辭" then
                add_dialogue("擺渡人並未回應你的道別，只是低垂著頭，將長篙橫抱在胸前。")
                return
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end