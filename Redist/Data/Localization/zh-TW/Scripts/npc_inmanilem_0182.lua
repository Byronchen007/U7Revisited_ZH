--- Best guess: Manages Inmanilem's dialogue in Terfin, a gargoyle healer providing information about the city and its residents.
function npc_inmanilem_0182(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        switch_talk_to(182)
        var_0000 = 182
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(583) then
            add_dialogue("一名友善的石像鬼向你致意。")
            set_flag(583, true)
        else
            add_dialogue("「喜見你安好無恙，人類，」Inmanilem 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Inmanilem，人類。可欲探詢關於 Terfin 之消息？」")
                remove_answer("姓名")
                add_answer({"Inmanilem", "消息"})
            elseif answer == "Inmanilem" then
                add_dialogue("「於石像鬼語中意為『令其痊癒之人』。」")
                remove_answer("Inmanilem")
            elseif answer == "職業" then
                add_dialogue("「乃治療師。」")
                add_answer("治療")
                if get_flag(580) then
                    add_answer("紛爭")
                end
            elseif answer == "治療" then
                var_0001 = get_schedule_time() -- part of the day (0-7)
                if var_0001 == 2 or var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                    utility_gargoyle_healer_services_0925(430, 10, 25)
                else
                    add_dialogue("「深感抱歉，此刻正忙於他務。請於吾有暇為你療傷之時再來。」")
                end
                remove_answer("治療")
            elseif answer == "消息" then
                add_dialogue("「建議你去尋 Draxinusom 或 Forbrak，人類。彼等皆知曉諸多關於 Terfin 之事。」")
                remove_answer("消息")
                add_answer({"Terfin", "Forbrak", "Draxinusom"})
            elseif answer == "Forbrak" then
                add_dialogue("「乃酒館掌櫃。體魄強健，心志亦堅。」")
                remove_answer("Forbrak")
            elseif answer == "Terfin" then
                add_dialogue("「乃石像鬼之城。為眾多石像鬼聚居之兩座城鎮之一。甚喜此地，」他微笑補充道。")
                remove_answer("Terfin")
                add_answer("之一？")
            elseif answer == "之一？" then
                add_dialogue("「另有一座名為 Vesper。位於不列顛尼亞東北方沙漠之中。有別於此地，彼處亦有人類居住。」")
                remove_answer("之一？")
            elseif answer == "Draxinusom" then
                add_dialogue("「乃吾等之領袖。居於知識殿堂近旁。」")
                remove_answer("Draxinusom")
                add_answer("殿堂")
            elseif answer == "殿堂" then
                add_dialogue("「乃供奉三座歸一祭壇之處。」")
                remove_answer("殿堂")
                add_answer("祭壇")
            elseif answer == "祭壇" then
                add_dialogue("「分別為熱情、克制與勤勉。乃多數石像鬼奉為立身之本的準則。」")
                remove_answer("祭壇")
                add_answer({"立身之本", "多數石像鬼"})
            elseif answer == "立身之本" then
                add_dialogue("他鄭重地點了點頭。「與人類所言之美德甚為相近。」")
                remove_answer("立身之本")
            elseif answer == "多數石像鬼" then
                add_dialogue("「如今有了競爭者——友誼會。不知其為善為惡，惟知吾不追隨之！」")
                remove_answer("多數石像鬼")
            elseif answer == "紛爭" then
                add_dialogue("「僅知一名心懷不滿之石像鬼。向來屢生事端，近來更顯敵意與躁動。其名為園丁 Silamo。」")
                add_dialogue("「建議你與 Silamo 談談。」")
                remove_answer("紛爭")
                set_flag(573, true)
            elseif answer == "告辭" then
                add_dialogue("「祝願安康，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(182)
    end
    return
end