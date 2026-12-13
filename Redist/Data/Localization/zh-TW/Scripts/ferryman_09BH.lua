-- Start ferryman_09BH.lua
local strings = {
    [0x0000] = "船上的兜帽身影對你完全置之不理。*",
    [0x0037] = "犧牲",
    [0x0041] = "你眼前的小幽靈船上站著一個高大的骷髏身影。他朝你伸出手，以陰森如墓穴般的聲音說道：「我乃 Skara Brae 的擺渡人……欲渡過迷霧海峽……必須支付兩枚錢幣。」",
    [0x0118] = "Skara Brae 的擺渡人站在幽靈船上，向願意付出代價的人伸出手。",
    [0x0186] = "Skara Brae 的擺渡人站在幽靈船上，將撐篙橫抱胸前。他察覺到你的靠近。「返回大陸……無需付費。」",
    [0x022C] = "返回",
    [0x0233] = "他似乎有些不悅。「我說過我會在此守候……直到永恆的盡頭。」",
    [0x028A] = "告辭",
    [0x028E] = "Skara Brae",
    [0x0299] = "迷霧海峽",
    [0x02A7] = "擺渡人",
    [0x02B0] = "職業",
    [0x02B4] = "姓名",
    [0x02B9] = "付費",
    [0x02C2] = "「我就是……擺渡人。」他的聲音宛如船身搖晃般發出嘎吱聲響。",
    [0x0312] = "擺渡人起初沒有回應，只是困惑地左右搖頭。「我就是……擺渡人。」",
    [0x038C] = "「沒錯，只要付錢給我……我便能載你渡過迷霧海峽。」",
    [0x03E4] = "他轉向一旁，伸出枯骨般的手掌，朝船隻所浮的水面揮動了一圈。「這片水域……便是迷霧海峽。」",
    [0x048E] = "他徹底轉過身，指向西方的水面彼端。「那邊……」",
    [0x04DF] = "「呃…… ",
    [0x04E7] = "，你確定我們真的要去那裡嗎？」*",
    [0x0513] = "「怎麼了，Shamino？難道你『怕』了嗎？」*",
    [0x0545] = "「當然沒有！我只是……呃，我……算了，沒事！我們走吧！」*",
    [0x0586] = "Iolo 瞇起雙眼，臉上露出居高臨下的神情。~~「那麼我想，你一定毫無畏懼囉？」他對 Spark 說道。*",
    [0x0601] = "「是的，先生。我才不怕區區一具骷髏，」他說道。然而當他望向擺渡人時，卻不禁嚥了口口水。*",
    [0x0665] = "那消瘦的身影彷彿困惑地環顧四周。「這裡……便是 Skara Brae。」",
    [0x06C3] = "「你可願付出代價……換取前往 Skara Brae 的渡船？」",
    [0x06FA] = "你將錢幣放進鬼魂的掌心，他骨瘦如柴的手指隨即合攏握住。「上船吧……若你執意前往……亡者之島。」",
    [0x0788] = "「沒有應得的報酬……我是不會渡河的。」",
    [0x07B4] = "「好吧。」他似乎略顯失望。",
    [0x07E1] = "「你是否希望……返回大陸？」",
    [0x0810] = "「我不能將靈魂帶往大陸。」他將撐篙橫舉於身前，擋住你登船的去路。",
    [0x0883] = "兜帽下的擺渡人似乎露出一絲微笑，並示意你再次登上他的幽靈船。",
    [0x08EC] = "你彷彿看見他兜帽深處、本該是雙眼的位置閃爍著蒼白的火焰。隨著他一聲輕嘆，火焰隨之黯淡：「無妨……」",
    [0x0981] = "有那麼一瞬間，你覺得擺渡人骷髏般的臉龐上掠過一絲轉瞬即逝的期盼，隨即又消失無蹤。「我必須履行我的職責……直到永恆的盡頭。」",
    [0x0A3C] = "「別用解脫的希望……來嘲弄我。我必須履行我的職責……直到永恆的盡頭。」",
    [0x0AAB] = "擺渡人對你的道別毫無反應，只是低垂著頭，將撐篙橫抱於胸前。*"
}
answers = {}
answer = nil
local debug = true
function log(...) if debug then print(...) end end

function ferryman_09BH(eventid, objectref)
    log("ferryman_09BH called with objectref:", objectref, "eventid:", eventid)
    if eventid == 1 then
        if get_flag(0x01B3) then
            add_dialogue(strings[0x0000])
            return
        end

        switch_talk_to(285) -- Avatar
        local shamino_id = get_party_member(-2) -- Shamino
        local iolo_id = get_party_member(-3) -- Iolo
        local player_name = get_player_name() or "聖者"
        local spark_id = get_party_member(-1) -- Spark

        if not get_flag(0x0198) then
            add_answer( strings[0x0037]) -- sacrifice
        end

        if not get_flag(0x01C3) then
            add_dialogue(strings[0x0041])
            set_flag(0x01C3, true)
        elseif not get_flag(0x0197) then
            add_dialogue(strings[0x0118])
        else
            add_dialogue(strings[0x0186])
            add_answer( strings[0x022C]) -- return
        end

        if get_flag(0x01A3) then
            add_dialogue(strings[0x0233])
        end

        -- Default answers
        answers = {strings[0x028A], strings[0x028E], strings[0x0299], strings[0x02A7], strings[0x02B0], strings[0x02B4]} -- bye, Skara Brae, Misty Channel, Ferryman, job, name
        if not get_flag(0x0197) then
            add_answer( strings[0x02B9]) -- pay
        end
        log("Initial answers: ", table.concat(answers, ", "))

        while true do
            if answer == strings[0x02BD] or answer == strings[0x0309] then -- name
                add_dialogue(strings[0x02C2])
                remove_answer(strings[0x0309])
            elseif answer == strings[0x030E] then -- job
                add_dialogue(strings[0x0312])
            elseif answer == strings[0x0383] or answer == strings[0x03CD] then -- Ferryman
                add_dialogue(strings[0x038C])
                remove_answer(strings[0x03CD])
            elseif answer == strings[0x03D6] or answer == strings[0x0475] then -- Misty Channel
                add_dialogue(strings[0x03E4])
                remove_answer(strings[0x0475])
            elseif answer == strings[0x0483] or answer == strings[0x06AD] then -- Skara Brae
                if not get_flag(0x0197) then
                    add_dialogue(strings[0x048E])
                    if iolo_id and shamino_id then
                        second_speaker(3, 0, strings[0x04DF] .. player_name .. strings[0x04E7])
                        second_speaker(2, 0, strings[0x0513])
                        second_speaker(3, 0, strings[0x0545])
                        if spark_id then
                            second_speaker(1, 0, strings[0x0586])
                            second_speaker(2, 0, strings[0x0601])
                        end
                        switch_talk_to(285) -- Avatar
                    end
                else
                    add_dialogue(strings[0x0665])
                end
                remove_answer(strings[0x06AD])
            elseif answer == strings[0x06BF] or answer == strings[0x0973] then -- pay
                if not get_flag(0x0197) then
                    add_dialogue(strings[0x06C3])
                    local choice = get_answer()
                    if choice == 1 then
                        local paid = spend_gold(2) -- Two coins
                        if paid then
                            add_dialogue(strings[0x06FA])
                            trigger_ferry(objectref) -- Start boat travel
                        else
                            add_dialogue(strings[0x0788])
                        end
                    else
                        add_dialogue(strings[0x07B4])
                    end
                end
                remove_answer(strings[0x0973])
            elseif answer == strings[0x06B8] or answer == strings[0x096C] then -- return
                add_dialogue(strings[0x07E1])
                local choice = get_answer()
                if choice == 1 then
                    local party_members = get_party_members()
                    local is_spirit = is_party_member(-144, party_members) or is_party_member(-147, party_members)
                    if not is_spirit then
                        add_dialogue(strings[0x0810])
                    else
                        add_dialogue(strings[0x0883])
                        trigger_ferry(objectref) -- Return to mainland
                    end
                else
                    add_dialogue(strings[0x08EC])
                end
                remove_answer(strings[0x096C])
            elseif answer == strings[0x0977] or answer == strings[0x0A32] or answer == strings[0x0A9D] then -- sacrifice
                if not get_flag(0x0199) then
                    add_dialogue(strings[0x0981])
                    remove_answer(strings[0x0A32])
                    set_flag(0x0199, true)
                else
                    add_dialogue(strings[0x0A3C])
                    remove_answer(strings[0x0A9D])
                end
            elseif answer == strings[0x0AA7] then -- bye
                add_dialogue(strings[0x0AAB])
                answers = {}
                answer = nil
                return
            end
            answers = {strings[0x028A], strings[0x028E], strings[0x0299], strings[0x02A7], strings[0x02B0], strings[0x02B4]} -- Reset answers
            if not get_flag(0x0197) then
                add_answer( strings[0x02B9]) -- pay
            else
                add_answer( strings[0x022C]) -- return
            end
            if not get_flag(0x0198) then
                add_answer( strings[0x0037]) -- sacrifice
            end
            log("Updated answers: ", table.concat(answers, ", "))
        end
    elseif eventid == 0 then
        return
    end
    log("ferryman_09BH completed")
end
-- End ferryman_09BH.lua
