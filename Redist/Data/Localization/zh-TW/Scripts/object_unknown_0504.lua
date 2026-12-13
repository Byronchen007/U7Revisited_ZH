--- Best guess: Manages a boss encounter with Dracothraxus (dragon NPC, ID 293), delivering dialogue based on the player's inventory and battle outcome, with a courage test for a gem reward.
function object_unknown_0504(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006
    local var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D
    local var_000E

    if eventid == 1 then
        var_0000 = false
        var_0001 = get_object_shape(objectref)
        if var_0001 ~= 504 then
            var_0002 = check_flag_location(4, 80, 504, objectref)
            while true do
                var_0003 = var_0002
                var_0004 = var_0003
                var_0005 = var_0004
                if get_container_objects(4, 241, 797, var_0005) then
                    var_0000 = var_0005
                    break
                end
            end
        else
            var_0000 = objectref
        end
        if not check_inventory_space(4, 241, 797, var_0000) then
            return
        end
        switch_talk_to(293)
        if get_flag(785) ~= true then
            start_conversation()
            add_dialogue("「幸會，求道者。吾乃 Dracothraxus。汝之試煉——亦恐是汝之敗亡——就在此處迎候。蓋因汝當知曉，吾已受勇氣守護者賜予不朽之身。欲毀滅吾，非得藉助真正威力無窮的神器不可……而那等神器並不存在。」巨龍以巨爪刨著地面，蓄勢待發迎接即將來臨的決戰。")
            hide_npc(293)
            -- calli 001D, 2 (unmapped)
            set_schedule_type(0, var_0000)
        elseif not find_nearest(30, 707, var_0000) then
            start_conversation()
            add_dialogue("Dracothraxus 厭惡地嗅了嗅空氣：「吾感應到滅頂之災近在咫尺。或許吾終能迎來解脫。祝汝好運，凡人。接招吧！」語畢，巨龍朝汝猛撲而來。")
            hide_npc(293)
            -- calli 001D, 2 (unmapped)
            set_schedule_type(0, var_0000)
        else
            start_conversation()
            add_dialogue("「汝竟再度歸來考驗自身膽魄，小傢伙。汝之勇氣固然令汝倍添榮光，然吾料想汝將帶著這份榮光一同葬身墓穴。」")
            hide_npc(293)
            -- calli 001D, 2 (unmapped)
            set_schedule_type(0, var_0000)
        end
    elseif eventid == 2 then
        switch_talk_to(293)
        if get_flag(822) ~= true then
            start_conversation()
            add_dialogue("巨龍吐出一聲灼熱的長嘆：「吾終於獲得解脫了。吾現將前去領受賞賜，蓋因這不僅是對汝的試煉，亦是對吾之勇氣的考驗。汝之獎賞便在北方那扇門後。踏入藍色大門，勇氣護符便歸汝所有。」")
            -- calli 006F, 1 (unmapped)
            remove_item(objectref)
            hide_npc(293)
            var_0006 = check_flag_location(0, 40, 876, 356)
            while true do
                var_0007 = var_0006
                var_0008 = var_0007
                var_0009 = var_0008
                if get_object_quality(var_0009) == 10 then
                    var_000A = execute_usecode_array(var_0009, {935, 8021, 3, -1, 17419, 8016, 33, 8024, 4, 7750})
                end
                if not var_000A then
                    break
                end
            end
        else
            start_conversation()
            add_dialogue("「幹得好，渺小的人類。汝之實力與汝之勇氣般同樣強大。切莫以為汝已毀滅了吾，汝不過是勝過了吾罷了。憑此驚人之舉，吾認為汝配得一份獎賞。吾有一顆舉世無雙的寶石願贈予汝，倘若汝之勇氣尚能再堅持片刻的話。」Dracothraxus 張開血盆大口。口中滿是利齒，根根尖銳如針；而近咽喉深處，汝看見一顆雖小卻光芒璀璨的藍色寶石。汝可願伸手進去取出嗎？")
            -- call [0000] (090AH, unmapped)
            if not ask_yes_no() then
                add_dialogue("當汝將手伸入猶如煉獄火爐般的龍口時，不禁暗自思忖，一顆小小的寶石是否值得冒此奇險。")
                var_000B = create_new_object(760)
                set_object_frame(var_000B, 12)
                var_000C = give_last_created(get_npc_name(356))
                if var_000C then
                    add_dialogue("儘管如此，汝仍咬牙堅持，成功取出了那顆動人的小寶石。")
                else
                    add_dialogue("正當汝即將從死神口中親手摘下那顆寶石之際，巨龍輕柔地將它放回巢穴之中。Dracothraxus 闔上巨口，朝汝眨了眨眼。「那不過是對汝勇氣的又一場考驗罷了，小傢伙。」")
                    var_000D = {-359, 3}
                    var_000E = check_flag_location(16, 30, 275, var_000D)
                    if not var_000E then
                        var_000A = update_last_created(get_object_position(var_000E))
                    end
                end
            else
                add_dialogue("「可惜汝之勇氣僅止於戰場上的悍勇，卻未能信任一位光明磊落的對手。不過，汝確實贏得了獎賞，這便贈予汝吧。」巨龍用舌頭將寶石向前推，從口中取出，隨後輕柔地置於巢穴之中。")
                var_000B = create_new_object(760)
                set_object_frame(var_000B, 12)
                var_000D = {-359, 3}
                var_000E = check_flag_location(16, 30, 275, var_000D)
                if not var_000E then
                    var_000A = update_last_created(get_object_position(var_000E))
                end
            end
            add_dialogue("「吾現將前去歇息，然吾終將歸來。在汝尋得徹底擊敗吾之法以前，那扇門絕不會開啟。珍重再會了，渺小的凡人。」")
            -- calli 006F, 1 (unmapped)
            remove_item(objectref)
            set_flag(822, true)
            hide_npc(293)
        end
    end
    return
end