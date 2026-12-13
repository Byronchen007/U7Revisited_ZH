--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=154, Kapyundi)
function npc_kapyundi_0154(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(154)
        start_conversation()
        add_dialogue("「問候，偉大的獵人。」")
        add_dialogue("「我們的狩獵很糟。」")
        add_answer({"姓名", "狩獵", "冰龍巢穴", "死路一條", "三人死亡", "Gwani 死亡神殿", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「我叫 Kapyundi，意思是小冰河。我是 Yenani 和 Myauri 的兒子。」")
                remove_answer("姓名")
            elseif answer == "狩獵" then
                add_dialogue("「我們試著殺死冰龍( Ice Dragon )，用血來拯救 Neyobi。但是冰龍的巢穴絕對是死路一條。」")
                remove_answer("狩獵")
            elseif answer == "冰龍巢穴" then
                add_dialogue("「正門太危險了！一定有其他入口！」")
                remove_answer("冰龍巢穴")
            elseif answer == "死路一條" then
                add_dialogue("「我們有三個人死在冰龍巢穴。我們兩個受傷了。必須羞愧地回到村莊。」")
                remove_answer("死路一條")
            elseif answer == "三人死亡" then
                add_dialogue("「我們和三個 Gwani 獵人一起戰鬥，他們死在冰龍巢穴。龍吃了他們。現在我們永遠無法將他們的屍體帶到 Gwani 的死亡神殿了。」")
                remove_answer("三人死亡")
            elseif answer == "Gwani 死亡神殿" then
                add_dialogue("「我不知道神殿在哪裡。Gwani 的死亡之地在冰龍巢穴的西邊。神殿就在那裡的某個地方。」")
                remove_answer("Gwani 死亡神殿")
            else
                break
            end
        end
        end_conversation()
    end
end
