--- Best guess: Handles dialogue with Caroline, a Fellowship recruiter in Trinsic, discussing her role and the local murder, with invitations to Fellowship meetings.
function npc_caroline_0022(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(22)
        var_0000 = get_schedule_time()
        if var_0000 == 7 then
            var_0001 = utility_distance_under_20_1020(22, 16) -- the leader (Klog) is near: the meeting is in progress
            if var_0001 then
                add_dialogue("Caroline 請你放低音量，友誼會的集會正在進行中。")
            else
                add_dialogue("「喔！我現在沒空停下來與你說話了！我趕著去參加友誼會的集會，就要遲到了！」")
            end
            return
        end
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if not get_flag(86) then
            add_dialogue("你看見一位帶著燦爛笑容的年輕女子。")
            set_flag(86, true)
        else
            add_dialogue("「又見面啦！」Caroline 爽朗地說道。")
        end
        while true do
            coroutine.yield()
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我父母為我取名為 Caroline，」她自豪地說道。")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue("「嚴格來說我並沒有『職業』。我將心力全奉獻給協助友誼會，希望能招募更多新成員。」")
                add_answer("友誼會")
            elseif var_0002 == "謀殺案" then
                add_dialogue("她露出憂傷的神色。「這真是太可怕了！Christopher 是個好人。你知道他也是我們的一員嗎？我簡直不敢相信他已經死了……」")
                remove_answer("謀殺案")
                add_answer("成員")
            elseif var_0002 == "成員" then
                add_dialogue("「友誼會的成員呀。我們每晚都在集會堂聚會，你也該來看看！」")
                remove_answer("成員")
            elseif var_0002 == "友誼會" then
                debug_print("Clicked 'Fellowship'")
                utility_fellowship_intro_1049()
                remove_answer("友誼會")
                add_answer({"會社"})
            elseif var_0002 == "會社" then
                add_dialogue("「每晚九點整我們都會在友誼會集會堂舉辦聚會，就當作我們誠摯邀請你前來旁聽吧。」")
                remove_answer("會社")
            elseif var_0002 == "理念" then
                remove_answer("理念")
                utility_fellowship_philosophy_1050()
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「再見！」")
        clear_answers()
    elseif eventid == 0 then
        var_0002 = get_schedule_type(22) --- Guess: Gets object state
        var_0003 = random(1, 4)
        if var_0002 == 12 then
            if var_0003 == 1 then
                var_0004 = "「來友誼會集會堂吧！」"
            elseif var_0003 == 2 then
                var_0004 = "「追求團結！」"
            elseif var_0003 == 3 then
                var_0004 = "「信任你的同胞！」"
            elseif var_0003 == 4 then
                var_0004 = "「德配其位，方得回報！」"
            end
            bark(22, var_0004)
        else
            utility_npc_random_bark_1070(22) --- Guess: Triggers a game event
        end
    end
end