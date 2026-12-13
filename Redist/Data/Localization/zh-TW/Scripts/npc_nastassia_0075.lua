--- Best guess: Manages Nastassia's dialogue, a woman tending the Shrine of Compassion, discussing her family history, her parents' tragic past, and a romantic subplot with the Avatar, with flag-based progression and gender-specific interactions.
function npc_nastassia_0075(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 0 then
        return
    end
    if eventid == 1 then
        local arr = {7969, 1099, 17493, 7937, 1, 26, 17492, 7715}
        var_0000 = execute_usecode_array(arr, objectref)
    end

    start_conversation()
    switch_talk_to(75)
    var_0001 = false
    var_0002 = false
    var_0003 = false
    var_0004 = is_player_female()
    var_0005 = get_player_name()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(224) and not get_flag(226) then
        add_answer({"Yew", "Nadia", "Julius", "Ariana"})
    end
    if get_flag(297) then
        add_answer("你父親的消息")
    end
    if not var_0004 and not get_flag(230) then
        add_answer("親吻")
    end
    if not get_flag(232) then
        if var_0004 then
            add_dialogue("這是一位容貌動人、卻神情哀傷的年輕女子。")
        else
            add_dialogue("看著如此美麗的年輕女子流露出這般哀愁，你的心頭頓時湧上一陣憐惜之情。")
            add_dialogue("當你自我介紹時，她抬起頭來看了看你。")
        end
        set_flag(232, true)
    else
        add_dialogue("「又見面了， " .. var_0005 .. "！」Nastassia 說道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 Nastassia。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("她思索了片刻。「我想我的職責就是維護憐憫神殿的整潔，儘管這並不是什麼正式的職位。」")
            add_answer("神殿")
        elseif answer == "神殿" then
            add_dialogue("「憐憫神殿已在此屹立了好幾個世代，正如不列顛尼亞的所有神殿一樣。我的高祖母 Ariana 在遺囑中留下一份囑託，希望她的家族世世代代都能照料這座神殿。」")
            add_answer({"照料", "所有神殿"})
            remove_answer("神殿")
        elseif answer == "所有神殿" then
            add_dialogue("「許多神殿都已荒廢失修，或是被雜草蔓生掩沒到幾乎找不到了。真令人感傷。」")
            remove_answer("所有神殿")
        elseif answer == "照料" then
            add_dialogue("「恐怕你會發現其他的神殿都處於年久失修的狀態。我把這座維護得……嗯，還算體面。而我這麼做，不僅是為了延續高祖母傳承下來的傳統，其實……還有其他的原因。」")
            remove_answer("照料")
            add_answer({"原因", "傳統"})
        elseif answer == "傳統" then
            add_dialogue("「或許有些人會覺得奇怪，一個年輕人怎麼會如此執著於古老的傳統。但這件事能帶給我莫大的慰藉。它讓我覺得，這世上還有個能讓我有所歸屬的地方。」")
            remove_answer("傳統")
        elseif answer == "原因" then
            if not get_flag(224) then
                add_dialogue("「我……我寧願不說。請別再問了。」")
            else
                add_dialogue("「你已經知道那些原因了。」")
            end
            remove_answer("原因")
        elseif answer == "Ariana" then
            if var_0004 then
                var_0006 = "她"
            else
                var_0006 = "他"
            end
            add_dialogue("「是的，她是我的高祖母。我聽說她真的見過聖者，而且 " .. var_0006 .. " 對她的生命產生了深遠的影響。~~「說來奇怪，你長得真像我見過的聖者畫像。」")
            remove_answer("Ariana")
            add_answer("我就是聖者")
        elseif answer == "Julius" then
            add_dialogue("「你知道我父親的事嗎？我想鎮上的人一定又在私下議論了。真希望我曾有機會認識他。我內心深處一直渴望能聽到一點關於他的消息，任何消息都好。」")
            remove_answer("Julius")
            set_flag(225, true)
        elseif answer == "Nadia" then
            add_dialogue("「是為了我的母親。她死得非常悽慘，而且是親手了結自己的性命。這才是我前來這座神殿虔誠祈禱的真正原因。我希望有朝一日，能為她尋得安息的慰藉。」")
            remove_answer("Nadia")
        elseif answer == "Yew" then
            add_dialogue("「我的父親死在遠方的 Great Forest 裡。某種野獸之類的東西奪走了他的性命。你莫非正要動身前往 Yew 嗎？」")
            var_0007 = ask_yes_no()
            if var_0007 then
                add_dialogue("「噢， " .. var_0005 .. "，我真希望你能設法打聽一些關於我父親的事。他是怎麼死的？究竟發生了什麼事？拜託你！你願意去追尋真相，然後回來告訴我嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    add_dialogue("「願神明保佑你！我會在這裡等著你的消息。」")
                    if var_0004 then
                        add_dialogue("「我知道我們之間已結下了深厚的情誼。往後我們就像姊妹一樣。」")
                    else
                        add_dialogue("出乎意料地，Nastassia 拉下你的頭湊向她，輕輕吻上了你的唇。")
                        add_answer("親吻")
                    end
                    set_flag(226, true)
                else
                    add_dialogue("Nastassia 轉過身去，看起來彷彿快要哭出來了。「好吧。請讓我一個人靜一靜。」")
                    var_0000 = execute_usecode_array(objectref, {0, 26, 17492, 7715})
                    return
                end
            else
                add_dialogue("「不打算嗎？嗯，如果你將來有要去的話，請告訴我一聲。或許你能幫上我的忙。」")
            end
            remove_answer("Yew")
        elseif answer == "親吻" then
            if get_flag(230) and var_0003 then
                add_dialogue("你吻了 Nastassia，她不禁發出一聲輕吟。")
            elseif get_flag(230) and not var_0003 then
                add_dialogue("你們兩人奔向彼此的懷抱，雙唇緊緊相印。你幾乎都快忘了她的雙唇貼在自己唇上是多麼美妙的感覺。")
                var_0003 = true
            elseif not get_flag(230) and not var_0001 then
                add_dialogue("你再次吻上 Nastassia 動人的雙唇，她也熱情地回應著。~~「從來沒有男人像你這樣吻過我。」~~她睜大雙眼望著你。~~「再吻我一次，大人。」")
                var_0001 = true
                remove_answer("親吻")
                add_answer("再吻一次")
            end
        elseif answer == "再吻一次" then
            if not var_0002 then
                add_dialogue("你又一次吻了 Nastassia。這一次你們的身軀緊緊相依，你心裡明白，這段感情絕非在酒館裡與風塵女子的一夕露水情緣可比。")
                var_0002 = true
                set_flag(230, true)
            else
                add_dialogue("你吻了 Nastassia，她不禁發出一聲輕吟。")
            end
        elseif answer == "我就是聖者" then
            add_dialogue("Nastassia 端詳著你的面容。~~「不知為何，我心裡早有預感。世人一直流傳著你終會歸來。」")
            remove_answer("我就是聖者")
        elseif answer == "你父親的消息" then
            add_dialogue("你將從 Trellek 那裡打聽到的消息告訴了 Nastassia。她閉上雙眼，彷彿肩上的千斤重擔終於卸下。~~這名女子向著蒼穹高舉雙臂，放聲呼喊：「母親，您聽見了嗎？您的丈夫當時只是想養家糊口！而且他死得……像個英雄！他並不是什麼流浪漢！您聽見了嗎？您備受煎熬的靈魂現在可以安息了。求求您，母親，原諒他吧。請原諒他，好讓我現在也能原諒您。」~~她拭去臉上的淚水，望向了你。")
            if var_0004 then
                add_dialogue("「謝謝你， " .. var_0005 .. "。你讓我感到無比欣慰。我會永遠記得你的。」")
            else
                add_dialogue("她輕輕吻了你一下。「謝謝你， " .. var_0005 .. "。你讓我感到無比欣慰。若是日後你對冒險感到厭倦，我會一直在這裡等著你。隨時歡迎你回來與我共度餘生。現在動身吧，去完成你非做不可的使命，但別忘了要把我放在心上。」")
            end
            utility_set_party_quest_prop8_1041(50)
            remove_answer("你父親的消息")
        elseif answer == "告辭" then
            if not var_0004 then
                if var_0002 then
                    add_dialogue("「再會了。」她再次吻了你，隨後轉過身去，好讓自己不至於目睹你離去的背影。")
                else
                    add_dialogue("「再會了， " .. var_0005 .. ".\"")
                end
            else
                add_dialogue("「再會了， " .. var_0005 .. ".\"")
            end
            var_0000 = execute_usecode_array(objectref, {0, 26, 17492, 7715})
            break
        end
    end
    return
end