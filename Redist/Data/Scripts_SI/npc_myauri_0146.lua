--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=146, Myauri)
function npc_myauri_0146(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(146)
        start_conversation()
        add_dialogue("「 Gwenno 預言的那個人來了！」")
        add_answer({"姓名", "Myauri", "Yenani", "Neyobi", "奇怪的病", "這什麼時候發生的？", "治療", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「我是 Myauri ，狩獵大師。我的伴侶 Yenani 是我們一族的酋長。我是 Neyobi 和 Kapyundi 的父親。」")
                remove_answer("姓名")
            elseif answer == "Myauri" then
                add_dialogue("「這是個古老而驕傲的猿怪名字。在我們的語言裡意思是『暴風雪』。」")
                remove_answer("Myauri")
            elseif answer == "Yenani" then
                add_dialogue("「她是我 Myauri 一生的伴侶。她不僅是猿怪一族的領袖，也是故事的守護者，以及我們歷史的傳承者。」")
                remove_answer("Yenani")
            elseif answer == "Neyobi" then
                add_dialogue("「 Neyobi 是我唯一的女兒。她病得很重。一種奇怪的病讓她沉睡。現在她醒不過來了。如果不快點治好，這沉睡病會殺了她。」")
                add_dialogue("「 Neyobi 的病好了！聖者治好了 Neyobi 。 Myauri 永遠不會忘記聖者為 Myauri 做的偉大事蹟。這是為猿怪一族做的偉大事蹟！」")
                remove_answer("Neyobi")
            elseif answer == "奇怪的病" then
                add_dialogue("「連我們的治療師 Baiyanda 也不知道這是什麼病，從哪裡來，該怎麼治。我擔心它會傳染給其他猿怪。也許我們無能為力。也許猿怪會滅絕。」")
                remove_answer("奇怪的病")
            elseif answer == "這什麼時候發生的？" then
                add_dialogue("「不久前 Neyobi 還好好的。然後有一天早上她就沒醒來。這就是我所知道的。」")
                remove_answer("這什麼時候發生的？")
            elseif answer == "治療" then
                add_dialogue("「去跟 Yenani 或 Baiyanda 說。她們知道該怎麼辦。」")
                remove_answer("治療")
            else
                break
            end
        end
        end_conversation()
    end
end
