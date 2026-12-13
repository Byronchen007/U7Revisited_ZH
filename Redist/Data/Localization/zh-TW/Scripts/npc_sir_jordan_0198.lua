--- Best guess: Manages Sir Jordan's dialogue in Serpent's Hold, a blind knight running Iolo's South and providing clues about the statue defacement.
function npc_sir_jordan_0198(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid == 1 then
        switch_talk_to(198)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = "聖者"
        var_0003 = npc_id_in_party(1)
        var_0004 = npc_id_in_party(3)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(606) and not get_flag(609) then
            add_answer("雕像")
        end
        if not get_flag(623) then
            add_dialogue("你看見一名男子，儘管雙目失明，卻仍敏銳地察覺到了你的到來。")
            add_dialogue("「我是 Jordan，Jordan 爵士。請問閣下是？」")
            var_0006 = utility_select_option_string_1035({var_0002, var_0001})
            if var_0006 == var_0001 then
                add_dialogue("「幸會，\" .. var_0001 .. \"。」他握了握你的手。")
                var_0005 = var_0001
                set_flag(602, true)
            else
                add_dialogue("他笑了起來。「是啊，你當然就是囉。」")
                var_0005 = var_0002
                set_flag(603, true)
                if not var_0003 then
                    second_speaker(1, 0, "「這是真的，Jordan 爵士。他就是聖者。」")
                    add_dialogue("Jordan 微笑道。「原來如此。那麼你又是哪位？Shamino 嗎？」")
                    if var_0004 then
                        second_speaker(1, 0, "「不。」他指著 Shamino。「他才是。我是 Iolo！」")
                    else
                        second_speaker(1, 0, "「不，我是 Iolo，不是 Shamino！」")
                    end
                    add_dialogue("「當然！」他用敷衍的口吻說道。「我怎麼可能認不出大名鼎鼎的 Iolo 呢。」")
                end
            end
            set_flag(623, true)
        else
            add_dialogue("「你好，\" .. var_0005 .. \"。」")
        end
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(602) then
            var_0005 = var_0001
        elseif get_flag(603) then
            var_0005 = var_0002
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「正如我告訴過你的，我的名字是 Jordan 爵士。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在這間 Iolo's South 販售弓與十字弓。」")
                add_answer({"販售", "Iolo's South"})
            elseif answer == "Iolo's South" then
                add_dialogue("「總店在 Britain。不過我在這要塞裡的生意也相當不錯。」")
                remove_answer("Iolo's South")
                add_answer({"要塞", "總店"})
            elseif answer == "要塞" then
                add_dialogue("「Serpent's Hold，\" .. var_0000 .. \"。我在這兒賣出了許多上等好弓給當地的騎士們。」")
                remove_answer("要塞")
                add_answer("騎士們")
            elseif answer == "總店" then
                add_dialogue("「兩百多年前，偉大的弓箭手 Iolo 本人親自創立了那家店。」")
                if var_0003 then
                    add_dialogue("*")
                    second_speaker(1, 0, "「我，呃，多謝你的美言。」")
                    add_dialogue("「要是你真是 Iolo 本人，這番話才更有份量！」")
                    second_speaker(1, 0, "「聽著，無禮之徒，我真的就——是——……」")
                    add_dialogue("「是是是，我知道。你真的——就是——Iolo……那我還是不列顛王呢！」")
                end
                remove_answer("總店")
            elseif answer == "騎士們" then
                add_dialogue("「在這要塞的高牆之內住著許多人。Hallowed Dock 酒館的酒保 Denton 爵士全都認識他們。」")
                remove_answer("騎士們")
            elseif answer == "販售" then
                var_0007 = get_schedule_type(get_npc_name(198))
                if var_0007 == 7 then
                    add_dialogue("「要買武器還是箭矢？」")
                    save_answers()
                    add_answer({"箭矢", "武器"})
                else
                    add_dialogue("「抱歉，\" .. var_0000 .. \"，我只能在店舖營業時間內做買賣——早上六點到晚上六點。」")
                end
                remove_answer("販售")
            elseif answer == "武器" then
                utility_shopweapons_0932()
            elseif answer == "箭矢" then
                utility_shopweapons_0931()
            elseif answer == "雕像" then
                add_dialogue("他露出戒備的神色。「那件事與我無關。」")
                add_dialogue("「不過我可以告訴你，案發當晚，我聽到公共廣場傳來打鬥扭打的聲響。接著到了深夜，我還聽見一名女子驚呼出聲，彷彿受到驚嚇一般！」")
                add_answer("女子")
                remove_answer("雕像")
                set_flag(604, true)
            elseif answer == "女子" then
                add_dialogue("「我不敢百分之百確定，\" .. var_0005 .. \"，但我相信那是 Jehanne 夫人的聲音。」他若有所思地點了點頭。「有人失去了他們對團結的信念。」")
                remove_answer("女子")
            elseif answer == "告辭" then
                add_dialogue("「希望能再見到你，\" .. var_0005 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(198)
    end
    return
end