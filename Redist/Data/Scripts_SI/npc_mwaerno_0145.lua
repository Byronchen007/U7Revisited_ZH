--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=145, Mwaerno)
function npc_mwaerno_0145(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(145)
        start_conversation()
        add_dialogue("\"Rrrow! Meteka Gwani adu laseka!\" 這生物用憤怒的眼神看著你。")
        add_dialogue("\"Soko terama dok!\" 這傢伙狠狠地瞪了你一眼，然後吐了口口水。")
        add_dialogue("「聖者，是毛皮！他們聞到我們身上有猿怪毛皮的味道！我建議我們把它們丟掉！」")
        add_answer({"姓名", "猿怪", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「 Mwaerno 。意思是『雨雲』。」")
                remove_answer("姓名")
            elseif answer == "猿怪" then
                add_dialogue("「我們村莊近。去跟 Yenani 說。」")
                remove_answer("猿怪")
            else
                break
            end
        end
        end_conversation()
    end
end
