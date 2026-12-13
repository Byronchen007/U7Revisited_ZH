--- Best guess: Manages Blorn's dialogue in Vesper, a surly resident hostile to gargoyles, seeking revenge against Lap-Lem and involved in an amulet dispute.
function npc_blorn_0208(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(208)
        var_0000 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(653) then
            add_dialogue("你面前的男子一看到你，雙眼便瞇成了一條縫。")
            set_flag(653, true)
        else
            add_dialogue("Blorn 重重地嘆了口氣。「你現在來煩我做什麼？」")
            if get_flag(643) and not get_flag(640) then
                add_answer("石像鬼")
            end
        end
        if not get_flag(641) then
            set_flag(642, false)
            set_flag(665, false)
        end
        if get_flag(642) then
            add_answer("歸還護符")
        elseif get_flag(665) then
            add_answer("Lap-Lem")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「Blorn，如果你非要知道的話。」")
                remove_answer("姓名")
                if get_flag(643) and not get_flag(640) then
                    add_answer("石像鬼")
                end
            elseif answer == "職業" then
                add_dialogue("「我想我並不想告訴你。」")
            elseif answer == "石像鬼" then
                add_dialogue("他喉嚨裡發出一聲低吼。")
                add_dialogue("「那些該死的石像鬼又怎麼樣？別告訴我你是個喜歡石像鬼的傢伙。」")
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「你真令人作嘔，蠢豬！」他朝你的靴子吐了一口痰。")
                    return
                else
                    add_dialogue("「這就對了，我的朋友。」")
                    add_dialogue("他臉上似乎突然閃過一絲靈感。")
                    add_dialogue("「也許你能幫我一個忙。正如你無疑知道的，不久前我遭到一隻殘暴的石像鬼襲擊，他差點就要了我的命！」")
                    add_dialogue("「若能蒙你，\" .. var_0000 .. \"，答應替我報仇，實乃莫大榮幸！你可願意？」")
                    var_0002 = ask_yes_no()
                    if var_0002 then
                        add_dialogue("「謝謝你，\" .. var_0000 .. \"，太感謝你了。不過我得警告你，他是個極為暴戾的石像鬼。他的名字叫 Lap-Lem，意思是『殺人者』。還有，千萬別提起我的名字，因為他痛恨我勝過任何其他人類，只要提到我的名字，他肯定會二話不說就攻擊你。」")
                        set_flag(665, true)
                    else
                        add_dialogue("「好吧，\" .. var_0000 .. \"。你不過是個懦夫罷了。」他搖了搖頭。")
                    end
                    set_flag(640, true)
                end
                remove_answer("石像鬼")
            elseif answer == "歸還護符" then
                add_dialogue("他瞪了你一會兒，隨即聳了聳肩，喃喃自語道：「反正這又不是他靠正當手段得來的……」")
                var_0003 = add_party_items(true, 3, 359, 955, 1)
                if var_0003 then
                    add_dialogue("「拿去！我真希望這東西能勒死他！」他將護符塞進你掌心。「也希望他把你這混蛋一併勒死！」")
                    set_flag(641, true)
                else
                    add_dialogue("「你連放這東西的空位都沒有！滾開，你這豺狼養的！」")
                    return
                end
                remove_answer("歸還護符")
            elseif answer == "Lap-Lem" then
                add_dialogue("「你殺了那隻豺狼？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("「太好了！你真是個值得信賴的朋友。多謝你的相助！」他朝你咧嘴一笑。")
                else
                    add_dialogue("「好吧，我相信很快就會有機會的，因為他肯定會再往這邊來襲擊我。」")
                end
                remove_answer("Lap-Lem")
            elseif answer == "告辭" then
                add_dialogue("他微微點了點頭，輕哼一聲，便回頭忙自己的事去了。")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end