--- Best guess: Manages Stuart's dialogue, discussing his role as Iolo in the Royal Theatre's play, his rivalry with Jesse, and his acting philosophy, with flag-based interactions involving Iolo.
function npc_stuart_0029(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid ~= 1 then
        if eventid == 0 then
            var_0001 = get_schedule_time() -- part of the day (0-7)
            var_0002 = get_schedule_type(get_npc_name(29))
            var_0003 = random2(4, 1)
            if var_0002 == 29 then
                if var_0003 == 1 then
                    var_0004 = "「在下正是 Iolo，我主！」"
                elseif var_0003 == 2 then
                    var_0004 = "「我聽見東邊有動靜！」"
                elseif var_0003 == 3 then
                    var_0004 = "「此處便是 Despise 地牢！」"
                elseif var_0003 == 4 then
                    var_0004 = "「備好長弓，準備使用！」"
                end
                bark(-29, var_0004)
            else
                utility_npc_random_bark_1070(29)
            end
        end
        add_dialogue("「告辭了。開演之時務必前來捧場！」")
        return
    end

    start_conversation()
    switch_talk_to(29)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(158) then
        add_dialogue("這位演員極具舞台架勢，嗓音洪亮如鐘。")
        set_flag(158, true)
    else
        add_dialogue("Stuart 拿鼻孔瞪著你。「有何貴幹？」")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「在下的本名是 Stuart，藝名則是 Laurence。」")
            remove_answer("姓名")
            add_answer("Laurence")
        elseif answer == "職業" then
            add_dialogue("「我乃古往今來最偉大的演員，」他毫無謙遜之意地宣告道。「我在這齣新戲裡飾演『Iolo』一角。」")
            add_answer("Iolo")
        elseif answer == "Laurence" then
            add_dialogue("「那正是我心目中某位英雄的名字。」")
            remove_answer("Laurence")
        elseif answer == "Iolo" then
            add_dialogue("Stuart 顯然有些惱火。「沒錯。我又一次被安排演個配角！論起演繹聖者，我分明更勝一籌，可 Raymundo 卻選了我嗎？才沒有呢！」")
            var_0000 = npc_id_in_party(1)
            if var_0000 then
                second_speaker(1, 0, "「可你與我簡直判若兩人！」")
                add_dialogue("「敢問閣下又是何方神聖？」")
                second_speaker(1, 0, "「這還用說，我才是『真正的』Iolo！」")
                add_dialogue("「那當然啦。而我其實是不列顛王呢。你必定是把我當成蠢驢，才會以為我會相信這種鬼話。」")
                second_speaker(1, 0, "你的同伴對你低聲說道：「這些演戲的人啊。真是群容易炸毛的傢伙，對吧？」")
            end
            add_answer({"聖者", "Raymundo"})
            remove_answer("Iolo")
        elseif answer == "Raymundo" then
            add_dialogue("「我想他算得上是位好導演。只不過他從未給過我真正合適的角色。真教人難以置信，我當年還與他同窗求學呢！我們甚至是一起加入第一個劇組的！」")
            remove_answer("Raymundo")
        elseif answer == "聖者" then
            add_dialogue("Stuart 對你低聲說道：「Jesse 簡直糟透了！要我說，連你來演聖者都比他強得多！儘管你恐怕連演個藥材袋都演不好！這可不是在貶損你，而是在說 Jesse。」")
            add_answer("演戲")
            remove_answer("聖者")
        elseif answer == "演戲" then
            add_dialogue("「演戲乃是最高形式的藝術。它能讓人跳脫自我，化身為另一個人。這簡直就像一場遊戲！」")
            remove_answer("演戲")
        elseif answer == "告辭" then
            break
        end
    end
    return
end