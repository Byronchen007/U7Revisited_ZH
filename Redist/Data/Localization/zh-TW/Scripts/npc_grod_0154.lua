--- Best guess: Manages Grod's dialogue, a troll torturer in a dungeon, proudly discussing his job and Fellowship membership, offering the player a chance to torture prisoners, with flag-based interactions and prisoner banter.
function npc_grod_0154(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    if eventid ~= 1 then
        return
    end

    start_conversation()
    switch_talk_to(154)
    add_answer({"告辭", "友誼會", "職業", "姓名"})
    var_0000 = npc_id_in_party(1)
    var_0001 = npc_id_in_party(2)
    var_0002 = npc_id_in_party(240)
    var_0003 = npc_id_in_party(220)
    var_0004 = get_lord_or_lady()
    var_0005 = get_player_name()
    set_alignment(get_npc_name(154), 2)
    if not get_flag(702) then
        add_dialogue("這隻巨魔朝汝低聲咆哮，顯然對汝的出現極為不悅。")
        set_flag(702, true)
    else
        add_dialogue("「你想要什？」Grod 問道。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            var_0006 = is_player_wearing_fellowship_medallion()
            if var_0006 then
                add_dialogue("「我叫 Grod。你幹嘛問？難道那聲音不高興了？」")
                var_0007 = ask_yes_no()
                if var_0007 then
                    add_dialogue("他看來是真的十分擔憂。~~「我會把活幹更好。我保證！我會打更用力、更常打！」")
                    if var_0002 then
                        add_dialogue("*")
                        switch_talk_to(240)
                        if not get_flag(707) then
                            var_0008 = "Anton，"
                        else
                            var_0008 = "一名囚犯，"
                        end
                        add_dialogue("「可真是太感謝汝了， " .. var_0004 .. "，」 " .. var_0008 .. " 語帶諷刺地說道。")
                        hide_npc(240)
                        switch_talk_to(154)
                    end
                    if var_0002 and var_0003 then
                        second_speaker(220, 0, "「好了，好了，Anton，這位好心人不過是在回答問題罷了。」")
                    end
                else
                    add_dialogue("「很好。我幹活幹得好！」")
                end
            else
                add_dialogue("「我叫 Grod。你是誰？」")
                var_0005 = get_player_name()
                var_0009 = "聖者"
                var_000A = utility_select_option_string_1035({var_0004, var_0005, var_0009})
                if var_000A == var_0005 then
                    add_dialogue("「我不認識你。」他聳了聳肩。")
                elseif var_000A == var_0004 then
                    add_dialogue("「古怪名字。不過，所有人類名字都古怪。」他聳了聳肩。")
                elseif var_000A == var_0009 then
                    add_dialogue("「聖者？」他大笑了起來。「聖者已經不在這兒好……，」他開始掰著手指頭數。試了幾回後便放棄了，說道：「好多年了！~~「你不是聖者。」")
                end
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我拷打囚犯，」他驕傲地拍打著胸膛說道。")
            if var_0001 then
                second_speaker(2, 0, "Spark 的雙眼頓時一亮。~~「拷打？哇！」他連忙看了汝一眼，隨即收起神色改口。~~「我、呃，我是說，這實在太可怕了。」")
            end
            var_000B = is_player_wearing_fellowship_medallion()
            if var_000B then
                add_dialogue("「想幫忙嗎？」")
                var_000C = ask_yes_no()
                if var_000C then
                    if var_0003 and var_0002 then
                        add_dialogue("他指向其中一名囚犯。~~「他不像另一個那麼好玩。先拷打另一個。」")
                        second_speaker(220, 0, "「什麼？不，沒關係的， " .. var_0004 .. "。先拷打我吧。」")
                        second_speaker(240, 0, "「沒錯， " .. var_0004 .. "。先拷打他吧。」")
                        second_speaker(220, 0, "「多謝你了，」他對另一人說道。")
                        add_dialogue("「動手吧，」Grod 說道。")
                        var_000D = add_party_items(true, 359, 359, 622, 1)
                        if var_000D then
                            add_dialogue("他遞給汝一條皮鞭。")
                        else
                            add_dialogue("「你太懦弱，使不動皮鞭！」")
                        end
                        return
                    else
                        add_dialogue("「這兒沒人可折磨。」他顯得頗為失望。")
                    end
                else
                    add_dialogue("「你真會開玩笑。去吧，盡情拷打。」")
                    return
                end
            end
            add_answer({"囚犯", "拷打"})
        elseif answer == "友誼會" then
            var_000E = is_player_wearing_fellowship_medallion()
            if var_000E then
                add_dialogue("「是呀，」他點點頭。「我也是其中一員。我為團結而奮勉。我配得獎賞。而且我信賴我的兄弟。」~~他咧嘴笑著，顯然對自己頗為得意。")
                add_answer({"信賴", "配得", "奮勉"})
            else
                add_dialogue("「大組織，好多人。你該加入！」")
                add_answer("入隊")
            end
            remove_answer("友誼會")
        elseif (answer == "信賴" or answer == "配得" or answer == "奮勉") then
            add_dialogue("「你不知道？」他皺起眉頭。~~「在那個聲音生氣之前，你最好趕快去學！」")
            remove_answer({"信賴", "配得", "奮勉"})
        elseif answer == "入隊" then
            add_dialogue("「好，加入。去找 Abraham 或 Danag 談加入的事。」")
            remove_answer("入隊")
        elseif answer == "囚犯" then
            if get_flag(738) and get_flag(737) then
                add_dialogue("「眼下這兒一個也沒有……」他顯得著實惶恐不安。")
            else
                add_dialogue("「那兒有一個！」他指著一名男子說道。")
                if not get_flag(737) and get_flag(738) then
                    add_dialogue("「那兒還有另一個！」他指著另一名男子說道。")
                    second_speaker(220, 0, "「今日可好啊， " .. var_0004 .. "？」他微笑著說道。")
                end
            end
            remove_answer("囚犯")
        elseif answer == "拷打" then
            add_dialogue("「太有趣了！囚犯哀嚎得可大聲呢。」")
            if var_0003 then
                add_dialogue("「除了那傢伙。他不慘叫，只是一直講話、一直講話。我無聊到火大，就加倍拷打他。結果，」他兩手一攤，「他卻講得更起勁！我真拿他沒轍。」")
            end
            if var_0000 then
                second_speaker(1, 0, "「這太駭人聽聞了， " .. var_0005 .. "。我們必須喝令他住手！」")
                if var_0003 then
                    add_dialogue("「我試過叫他閉嘴，但他講個不停。你去試試？也許他會停。」")
                end
                add_answer("停止拷打")
            end
            remove_answer("拷打")
        elseif answer == "停止拷打" then
            add_dialogue("「喔，不！Grod 愛這份差事！Grod 絕不停止。你現在快走開。」")
            return
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「記得再回來找 Grod 玩。一起聽獵物慘叫！」")
end