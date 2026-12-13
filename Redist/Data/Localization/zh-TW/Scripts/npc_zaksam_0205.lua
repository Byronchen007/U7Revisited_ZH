--- Best guess: Manages Zaksam's dialogue in Vesper, a trainer wary of gargoyles and suspicious of certain residents like Blorn.
function npc_zaksam_0205(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(205)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = get_schedule_type(get_npc_name(205))
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(650) then
            add_dialogue("一名體格魁梧強壯的男子望向你，點頭致意。")
        else
            add_dialogue("「有什麼我能效勞的嗎？」Zaksam 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我就是 Zaksam。」他自豪地說道。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我教導人們成為強悍的戰士。我是 Vesper 這裡的訓練師。」")
                add_answer({"訓練", "Vesper"})
            elseif answer == "Vesper" then
                add_dialogue("「我在這裡執教多年。我喜歡這座城鎮，但對鎮上的某些居民卻不太有好感。」")
                add_answer({"居民", "城鎮"})
                remove_answer("Vesper")
            elseif answer == "城鎮" then
                add_dialogue("「東北方的土地雖然有些乾燥，但綠洲與鄰近的水岸為我們提供了充足的飲水與沐浴水源。」")
                remove_answer("城鎮")
            elseif answer == "居民" then
                add_dialogue("「我們大多數人都正派體面，但有幾個人令我起疑。舉例來說，像是 Blorn 和鎮長。」")
                add_answer({"Blorn", "鎮長"})
                remove_answer("居民")
            elseif answer == "鎮長" then
                add_dialogue("「倒也不是我不信任他，只是我懷疑他治理城鎮的能力。他叫 Auston。你親自去跟他談談，看看自己覺得如何。更好的辦法是去找他的書記官 Liana 聊聊。」")
                remove_answer("鎮長")
            elseif answer == "Blorn" then
                add_dialogue("「那傢伙我一點也不喜歡。我不信任他。他讓我想起那些石像鬼。」")
                add_answer("石像鬼")
                remove_answer("Blorn")
            elseif answer == "石像鬼" then
                add_dialogue("「還有什麼好說的呢，總之別讓牠們靠太近，否則牠們會搶劫你。說不定哪天牠們就會試圖用暴力佔領這座城鎮。鎮長本人也要求我必要時出面作戰。雖然我並不畏懼死亡，但那絕不是我樂見的一戰。」")
                remove_answer("石像鬼")
                add_answer({"暴力", "搶劫"})
            elseif answer == "搶劫" then
                add_dialogue("「我已經聽說有不少鎮民的東西被那些卑劣的怪物偷走了。」")
                remove_answer("搶劫")
            elseif answer == "暴力" then
                add_dialogue("「想必你也清楚，所有石像鬼都容易陷入毫無理智的暴怒之中。牠們為了私利而訴諸暴力也是再自然不過的事。」")
                remove_answer("暴力")
            elseif answer == "訓練" then
                if var_0002 == 7 then
                    add_dialogue("「我可以訓練你，收費 40 枚金幣。可以嗎？」")
                    if ask_yes_no() then
                        utility_combat_training_1103(40, 4, 0)
                    else
                        add_dialogue("「也許下次吧，\" .. var_0001 .. \"。」")
                    end
                else
                    add_dialogue("「我在訓練場時就能訓練你，\" .. var_0001 .. \"。歡迎在開放時段隨時來找我。」")
                end
            elseif answer == "告辭" then
                add_dialogue("「願你的力量成為你的指引。」")
                break
            end
        end
    elseif eventid == 0 then
        var_0002 = get_schedule_type(get_npc_name(205))
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = random(4, 1)
        if var_0002 == 14 and (var_0003 == 7 or var_0003 == 0 or var_0003 == 1) then
            var_0005 = "「呼嚕……呼嚕……」"
        elseif var_0003 >= 2 and var_0003 <= 5 and var_0002 == 7 then
            if var_0004 == 1 then
                var_0005 = "「來這裡精進你的技藝！」"
            elseif var_0004 == 2 then
                var_0005 = "「來這裡鍛鍊你的力量！」"
            elseif var_0004 == 3 then
                var_0005 = "「打得更勇猛，變得更強壯！」"
            elseif var_0004 == 4 then
                var_0005 = "「學會抵禦石像鬼的侵襲！」"
            end
        elseif var_0003 == 6 and var_0002 == 26 then
            var_0005 = "「嗯……真是絕佳的美酒！」"
        end
        bark(205, var_0005)
    end
    return
end