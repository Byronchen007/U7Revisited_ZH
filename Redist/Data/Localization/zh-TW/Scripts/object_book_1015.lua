--- Best guess: Manages a golem's dialogue in Moonglow, seeking a book or aiding a fallen golem, part of a quest.
function object_book_1015(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        if not get_container_objects(4, 243, 797, objectref) then
            switch_talk_to(288)
            if not get_flag(808) then
                -- call [0000] (0893H, unmapped)
                npc_adjhar_final_0915()
            end
            if not get_flag(796) then
                -- call [0001] (0892H, unmapped)
                npc_adjhar_talisman_love_0914()
            end
            if not get_flag(799) then
                var_0000 = utility_party_has_items_1073(359, 144, 642, 1, 357)
                if not var_0000 then
                    start_conversation()
                    add_dialogue("「閣下身上可帶著那本記述 Castambre 之石 的典籍？」")
                    if ask_yes_no() then
                        add_dialogue("他的雙眼流露出期盼之色。當他從你手中接過書籍時，神情幾乎像是在微笑一般。")
                        -- call [0004] (0891H, unmapped)
                        utility_shop_0913()
                    else
                        add_dialogue("「那實在是太遺憾了，」他悲傷地搖搖頭說道。")
                    end
                end
            end
            if not get_flag(788) then
                start_conversation()
                add_dialogue("「向你致敬，尊貴之人。想來我之所以能現身於此，必是出自閣下之手。」很快便能察覺，這具造物比起他倒下的同伴擁有更為流暢的言語能力。")
                if not get_flag(796) then
                    var_0001 = check_flag_location(0, 40, 414, 356)
                    while true do
                        var_0002 = var_0001
                        var_0003 = var_0002
                        var_0004 = var_0003
                        var_0005 = get_object_frame(var_0004)
                        if var_0005 == 4 or var_0005 == 5 then
                            add_dialogue("這具剛被喚醒的魔像低頭凝視著 Bollux 倒臥在地、毫無生氣的身軀，隨即猛然抬頭望向你。「發、發生了什麼事？」")
                            -- call [0005] (0890H, unmapped)
                            npc_adjhar_dialogue_0912()
                        end
                        if not var_0004 then
                            break
                        end
                    end
                else
                    add_dialogue("「此刻請容我先行告退，我必須前去尋覓我的守衛同伴。」")
                    set_flag(788, true)
                    return
                end
            elseif get_flag(798) then
                start_conversation()
                add_dialogue("「向你問好，朋友。但願我能略盡綿薄之力相助。」")
                -- call [0005] (0890H, unmapped)
                npc_adjhar_dialogue_0912()
            else
                start_conversation()
                add_dialogue("「你此行是來協助我救治我的兄弟嗎？」")
                if ask_yes_no() then
                    add_dialogue("「甚好。能稱你為友，實乃吾之榮幸。」")
                    set_flag(798, true)
                    -- call [0005] (0890H, unmapped)
                    npc_adjhar_dialogue_0912()
                else
                    add_dialogue("「那便速速離去吧，我尚有要務在身！」")
                    return
                end
            end
        elseif get_container_objects(4, 244, 797, objectref) or check_flag_location(176, 1, 797, objectref) == 244 then
            -- call [0006] (0894H, unmapped)
            utility_shop_0916(objectref)
        end
    end
    return
end