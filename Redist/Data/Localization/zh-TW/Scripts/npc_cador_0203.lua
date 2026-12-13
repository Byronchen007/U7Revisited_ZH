--- Best guess: Manages Cador's dialogue in Vesper, a mining overseer with mixed feelings about gargoyles and pride in The Fellowship.
function npc_cador_0203(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(203)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = "聖者"
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = get_npc_name(203)
        var_0005 = get_npc_name(204)
        var_0006 = get_schedule_type(var_0004)
        var_0007 = get_alignment(var_0004)
        start_conversation()
        add_answer({"友誼會", "告辭", "職業", "姓名"})
        if var_0007 == 2 then
            set_schedule_type(0, var_0004)
            set_schedule_type(0, var_0005)
        end
        if get_flag(644) then
            add_answer("Elizabeth and Abraham")
        end
        if not get_flag(648) then
            add_dialogue("你看見一名肩膀寬闊、神情嚴肅的男子。")
            set_flag(648, true)
        else
            add_dialogue("「有什麼事嗎，\" .. var_0000 .. \"？」 Cador 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("那名男子與你握手。「我是 Cador 。」")
                if var_0006 == 26 then
                    add_dialogue("「請問閣下尊姓大名？」")
                    var_0008 = utility_select_option_string_1035({var_0000, var_0002, var_0001})
                    if var_0008 == var_0002 then
                        add_dialogue("「什麼？你是說，就是你把那些石像鬼帶到我們這片寶貴的土地上的嗎？」他頓時勃然大怒。")
                        add_dialogue("「惡魔的走狗！」")
                        set_schedule_type(0, var_0004)
                        set_alignment(2, var_0004)
                        set_schedule_type(0, var_0005)
                        set_alignment(2, var_0005)
                        return
                    else
                        add_dialogue("「很高興認識你，\" .. var_0000 .. \"。」")
                    end
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我負責掌管不列顛尼亞礦業公司在 Vesper 的分部。我們開採許多不同種類的礦物。」")
                add_answer({"礦物", "我們", "Vesper"})
            elseif answer == "礦物" then
                add_dialogue("「黃金與鉛。」")
                remove_answer("礦物")
            elseif answer == "Vesper" then
                add_dialogue("「那是我們這座城鎮的名字。市政廳的 Liana 能提供你所需的任何其他資訊；至於我，自從分部設立以來便與家人一同住在這兒。」")
                add_answer({"家人", "Liana"})
                remove_answer("Vesper")
            elseif answer == "友誼會" then
                add_dialogue("「那是個了不起的組織。他們行善無數，還會舉辦特別活動——好比遊行之類的。」他指著自己的徽章。「如你所見，我也是會員之一。我完全信奉內在力量的三元真諦。」")
                if get_flag(644) then
                    add_dialogue("「事實上，才剛有兩位友誼會的官員來過這兒。他們說在城鎮設立分會之前，必須先了解當地的經濟運作情況。你明白這代表什麼嗎？」他自豪地笑了起來。「他們打算在 Vesper 這裡設立一間友誼會分會。」")
                end
                add_answer("三元真諦")
                remove_answer("友誼會")
            elseif answer == "三元真諦" then
                add_dialogue("「那就是友誼會的三項基本準則：致力團結、信任兄弟，以及功德先於獎賞。」")
                remove_answer("三元真諦")
            elseif answer == "Elizabeth and Abraham" then
                add_dialogue("「他們就是來過這裡的那兩位友誼會官員！他們只待了一兩分鐘，我完全不知道他們現在去了哪裡。」")
                remove_answer("Elizabeth and Abraham")
            elseif answer == "我們" then
                add_dialogue("「我和 Mara 還有一個名叫 Lap-Lem 的石像鬼共事。」")
                add_answer({"Lap-Lem", "Mara"})
                remove_answer("我們")
            elseif answer == "Mara" then
                add_dialogue("「她是個非常出色的工人，比我共事過的大多數男礦工都還要強。」")
                remove_answer("Mara")
            elseif answer == "Lap-Lem" then
                add_dialogue("「呃，就石像鬼來說，他還不算太懶惰。他比另外那個離開的傢伙 Anmanivas 勤奮多了。不過要不是我們人手吃緊，我真恨不得把他辭退。」")
                remove_answer("Lap-Lem")
            elseif answer == "Liana" then
                add_dialogue("「她在市政廳負責保管紀錄。」")
                remove_answer("Liana")
            elseif answer == "家人" then
                add_dialogue("「是的，我有妻子 Yvella 和女兒 Catherine 。」")
                remove_answer("家人")
            elseif answer == "告辭" then
                add_dialogue("「與你交談真是愉快，\" .. var_0000 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end