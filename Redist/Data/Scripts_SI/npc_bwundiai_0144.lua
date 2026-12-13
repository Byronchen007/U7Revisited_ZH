--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=144, Bwundiai)
function npc_bwundiai_0144(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(144)
        start_conversation()
        add_dialogue("\"Botoka na guta!\" 這生物用充滿恨意的眼神看著你，讓人看了都覺得痛苦。")
        add_dialogue("\"Umgabar fotuba na Gwani!\" 這傢伙用冷酷且野性的眼神看著你。")
        add_dialogue("「非常高興再次見到。」")
        add_answer({"姓名", "猿怪", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「 Bwundai ，我的名字。」")
                remove_answer("姓名")
            elseif answer == "猿怪" then
                add_dialogue("「我們村莊近。但是，你找 Gwenno …」他若有所思地停頓了一下，然後再次對你說話。「猿怪死亡神殿( Gwani Death Temple )在北方島嶼。冰龍洞穴西邊。」")
                remove_answer("猿怪")
            else
                break
            end
        end
        end_conversation()
    end
end
