--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=143, Baiyanda)
function npc_baiyanda_0143(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(143)
        start_conversation()
        add_dialogue("「我們又見面了。」")
        add_dialogue("「你是聖者！」")
        add_answer({"帶來了血", "姓名", "Mwaerno", "獵人", "Yenani", "Gwenno", "神殿在哪裡？", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "帶來了血" then
                add_dialogue("「快！把冰龍血帶給 Yenani ！沒時間耽擱了！」")
                remove_answer("帶來了血")
            elseif answer == "姓名" then
                add_dialogue("「我是 Baiyanda ， Mwaerno 的伴侶，也是猿怪一族的治療師。」")
                remove_answer("姓名")
            elseif answer == "Mwaerno" then
                add_dialogue("「他是個偉大的獵人。許多年前， Yenani 讓 Mwaerno 和 Baiyanda 結合在一起。」")
                remove_answer("Mwaerno")
            elseif answer == "獵人" then
                add_dialogue("「 Myauri 是猿怪的首席獵人。他知道獵物在哪裡，也知道怎麼找到牠們。但 Mwaerno 最擅長捕捉獵物。我為他感到驕傲。」")
                remove_answer("獵人")
            elseif answer == "Yenani" then
                add_dialogue("「她是我們的酋長。猿怪一族總是由女性領導。 Yenani 是 Gwenno 的好朋友。」")
                remove_answer("Yenani")
            elseif answer == "Gwenno" then
                add_dialogue("「 Gwenno 死了。她是個好女人。非常慷慨。她曾經送給 Baiyanda 一個水桶作為禮物。 Baiyanda 把她的遺體安放在神聖的猿怪死亡神殿( Gwani Death Temple )裡。」")
                add_dialogue("「 Baiyanda 很高興 Gwenno 又活過來了！」")
                remove_answer("Gwenno")
            elseif answer == "神殿在哪裡？" then
                add_dialogue("「這不是你該知道的事。 Gwenno 現在必須安息，讓她的靈魂安息。別去打擾她。我知道這很痛苦，但你必須這麼做。即使你找到了她，如果沒有猿怪的神聖號角( sacred horn of Gwani )，你也無法解封她的遺體。很久以前，它被一個偷走我們死者的惡魔給奪走了。」")
                remove_answer("神殿在哪裡？")
            else
                break
            end
        end
        end_conversation()
    end
end
