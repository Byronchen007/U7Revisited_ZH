--- Best guess: Manages interaction with the Shrines of Truth, Love, and Courage, providing dialogue and boons based on quest progress and flags.
function object_shrines_truth_love_courage_0854(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        if not get_flag(789) then
            abort()
        end
        var_0000 = get_object_frame(objectref)
        if var_0000 == 16 then
            switch_talk_to(287)
            if get_flag(780) then
                add_dialogue("「我們向你致上謝意，聖者。你拯救了不列顛尼亞，使其免於淪入第二個黑暗時代。你再次證明了自己無愧為不列顛王的忠實臂膀。」")
                abort()
            elseif get_flag(790) then
                add_dialogue("「向你致敬，聖者。我已無法再助你一臂之力，但請銘記吾言：心靈終將歸於核心……」")
                abort()
            elseif not get_flag(788) then
                add_dialogue("突然間，一個權威而清澈共鳴的聲音迴盪在你的腦海中。~~「向你問候。吾乃真理守望者。汝是否在尋求真理的智慧與恩賜？」")
                set_flag(788, true)
            else
                add_dialogue("真理聖壇開口說道：「問候汝，追尋者。吾再次問汝，汝是否尋求吾之啟迪？」")
            end
            if select_option() then
                add_dialogue("「甚好。做好準備吧。」那聲音隨即歸於沉寂。")
                var_0001 = execute_usecode_array(objectref, {1785, 8021, 1, 7719})
            else
                add_dialogue("「那麼，願汝一切安好。」")
                abort()
            end
        elseif var_0000 == 14 then
            switch_talk_to(287, 1)
            if get_flag(780) then
                add_dialogue("「汝對生命之愛無窮無盡。汝發自內心的善行，實為全不列顛尼亞之光輝典範。」")
                abort()
            elseif get_flag(799) then
                add_dialogue("「歡迎，聖者。吾已無法再助汝更多，唯有重申吾先前之忠告：一股巨大的邪惡正在不列顛尼亞蠢蠢欲動……」")
                abort()
            elseif not get_flag(792) then
                add_dialogue("一道宛如天籟的動人聲音輕輕嘆息著傳入你的意識。~~「問候汝，聖者。吾乃仁愛之化身。若汝欲尋求啟迪，必先接受仁愛試煉。其道路便在南方那道發光的藍色傳送門後方。」")
                set_flag(792, true)
            else
                add_dialogue("「再次歡迎汝，追尋者。在汝成功通過仁愛試煉之前，吾無法助汝。」")
            end
            abort()
        elseif var_0000 == 15 then
            switch_talk_to(287, 2)
            if get_flag(780) then
                add_dialogue("「汝之重擔已卸，不列顛尼亞也再次擺脫了 Exodus 的魔掌。汝之偉業必將長存青史，成為這片大地上最英勇的事蹟。」")
                abort()
            elseif get_flag(833) then
                add_dialogue("「向汝致敬，偉大的聖者！尋覓無盡護符之使命絕不可失敗。切記：解開其奧祕的卷軸就在這座城堡之中。」")
                abort()
            elseif not get_flag(801) then
                add_dialogue("一個堅定而宏亮的聲音在你的腦海中響起。~~「問候汝，追尋者！吾乃勇氣守望者。若汝有志尋求吾之獎賞，便須步入南方之傳送門。」")
                set_flag(801, true)
            else
                add_dialogue("「吾再言之，吾之道途就在南方傳送門之後。追尋者，若有勇氣，便步入其中吧……」")
            end
            abort()
        end
    elseif eventid == 4 then
        var_0000 = get_object_frame(objectref)
        if var_0000 == 16 then
            switch_talk_to(287)
            add_dialogue("「汝已精通真理試煉，故將賜予汝卓越智慧與魔法造詣之恩惠。聖者，妥善運用——並敬重——汝之力量吧。」")
        elseif var_0000 == 14 then
            switch_talk_to(287, 1)
            add_dialogue("「得知汝如此珍視仁愛之道，吾心甚慰，汝成功通過仁愛試煉便是最好的明證。如今，敏捷與巧技之祝福將歸於汝。」")
        elseif var_0000 == 15 then
            switch_talk_to(287, 2)
            add_dialogue("「幹得好，強大的戰士！流淌於汝血脈中的無雙勇氣，唯聖者莫屬。汝已以英勇、犧牲、榮譽與靈性證明自己無愧於勇氣之獎賞……如今，請懷著謙卑之心領受它吧。」")
        end
        hide_npc(287)
        var_0002 = execute_usecode_array(-356, {8033, 2, 17447, 8044, 10, 17447, 8045, 2, 17447, 8044, 2, 7719})
        var_0001 = execute_usecode_array(objectref, {854, 8021, 8, 7719})
    elseif eventid == 2 then
        var_0000 = get_object_frame(objectref)
        if var_0000 == 16 then
            if not get_flag(790) then
                var_0003 = get_object_position(-356)
                sprite_effect(-1, 0, 0, 0, var_0003[2] - 1, var_0003[1] - 1, 7)
                play_sound_effect(67)
                var_0004 = {get_npc_quality(2, get_npc_name(-356)), get_npc_quality(6, get_npc_name(-356)), get_npc_quality(5, get_npc_name(-356))}
                if var_0004[1] < 30 then
                    set_npc_quality(30 - var_0004[1], 2, get_npc_name(-356))
                end
                if var_0004[2] < 30 then
                    set_npc_quality(30 - var_0004[2], 6, get_npc_name(-356))
                    set_npc_quality(30 - var_0004[3], 5, get_npc_name(-356))
                end
                set_flag(790, true)
                var_0006 = execute_usecode_array(objectref, {854, 8021, 15, 7719})
            else
                switch_talk_to(287)
                add_dialogue("「如今汝已體會了真理原則的全部真諦。其價值無可估量，因真理將在汝一生的奮鬥中指引方向。」")
                add_dialogue("雕像的聲音轉為警戒的語調。~~「銘記此真理：心靈終將歸於核心……」語畢，雕像再次歸於沉寂。")
                set_flag(789, false)
                abort()
            end
        elseif var_0000 == 14 then
            if not get_flag(799) then
                var_0003 = get_object_position(-356)
                sprite_effect(-1, 0, 0, 0, var_0003[2] - 1, var_0003[1] - 1, 7)
                play_sound_effect(67)
                var_0004 = {get_npc_quality(1, get_npc_name(-356)), get_npc_quality(4, get_npc_name(-356))}
                if var_0004[1] < 30 then
                    set_npc_quality(30 - var_0004[1], 1, get_npc_name(-356))
                end
                if var_0004[2] < 30 then
                    set_npc_quality(30 - var_0004[2], 4, get_npc_name(-356))
                end
                set_flag(799, true)
                var_0006 = execute_usecode_array(objectref, {854, 8021, 15, 7719})
            else
                switch_talk_to(287, 1)
                add_dialogue("「如今汝已真切領悟了仁愛之一切。此乃切不可輕忽之恩惠，因仁愛實為無堅不摧之動力。永遠銘記汝所精熟的慈悲、犧牲與正義之課題。」")
                add_dialogue("仁愛守望者的聲音在說話時充滿了慈悲。~~「務必多加留心，聖者。因不列顛尼亞境內正有一股巨大的邪惡在蠢蠢欲動，吾亦不知其源頭。」")
                set_flag(789, false)
                abort()
            end
        elseif var_0000 == 15 then
            if not get_flag(833) then
                var_0003 = get_object_position(-356)
                sprite_effect(-1, 0, 0, 0, var_0003[2] - 1, var_0003[1] - 1, 7)
                play_sound_effect(67)
                var_0004 = {get_npc_quality(0, get_npc_name(-356)), get_npc_quality(3, get_npc_name(-356))}
                if var_0004[1] < 30 then
                    set_npc_quality(30 - var_0004[1], 0, get_npc_name(-356))
                end
                if var_0004[2] < 30 then
                    set_npc_quality(30 - var_0004[2], 3, get_npc_name(-356))
                end
                set_flag(833, true)
                var_0006 = execute_usecode_array(objectref, {854, 8021, 15, 7719})
            else
                switch_talk_to(287, 2)
                add_dialogue("雕像的聲音忽然變得急迫起來。~~「吾向汝降下神聖誓約，而身為聖者，汝必當應允。汝之使命乃是尋得無盡護符。這座城堡中藏有一份能告訴汝其用途的卷軸。即刻動身吧，時間所剩無幾。」")
                set_flag(789, false)
                abort()
            end
        end
    end
end