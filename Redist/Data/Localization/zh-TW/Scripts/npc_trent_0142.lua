--- Best guess: Manages Trent's dialogue, a ghostly blacksmith in Skara Brae crafting a Soul Cage to destroy Horance and free his wife Rowena, with flag-based interactions involving a ring and music box.
function npc_trent_0142(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
        return
    end

    start_conversation()
    switch_talk_to(142)
    var_0000 = utility_party_has_items_1073(359, 0, 295, 1, 357)
    var_0001 = get_lord_or_lady()
    var_0002 = find_nearest(-1, 747, 142)
    var_0003 = false
    if get_flag(463) then
        add_dialogue("Trent 怒目而視，那股銳利的眼神讓你毫無疑問地感受到他的態度。「要是我早知道你隨時準備落跑，就不會請你幫忙解救我的摯愛了。~~「現在，請帶著牢籠去找 Mordra。她會指導你該如何使用。」他的態度緩和下來，「我把與 Rowena 重逢的唯一希望，都託付在你這雙能幹的手裡了。」")
        set_flag(463, false)
        return
    end
    if get_flag(463) and not get_flag(424) then
        add_dialogue("「拜託，在我打造這座牢籠時別來打擾我，我滿腦子想的只有毀滅那個卑鄙的 Horance！」他繼續著手打造靈魂牢籠。")
        return
    end
    if not get_flag(438) then
        if var_0002 then
            add_dialogue("這個身材魁梧、一臉憤怒的幽靈無視你的存在，繼續敲打著一個奇特的鐵籠。")
        else
            add_dialogue("這個身材魁梧、神情憤怒的幽靈無視你的存在，顯然正在尋找某樣東西。")
        end
        return
    end
    if var_0000 then
        add_answer("戒指")
    end
    if get_flag(408) then
        add_answer("犧牲")
    end
    if not get_flag(422) then
        switch_talk_to(1, 142)
        npc_trent_rowena_reunion_1008()
    end
    if not get_flag(421) then
        switch_talk_to(1, 142)
        set_flag(449, false)
        npc_trent_dialogue_1007()
    end
    if not get_flag(455) then
        add_dialogue("在幽靈鐵匠鋪的火光映照下，你看見一個身材魁梧、肌肉虯結且蓄著濃密絡腮鬍的幽靈。他並未察覺你的接近。")
        set_flag(455, true)
    else
        if var_0002 then
            add_dialogue("Trent 繼續打造那座造型奇特的鐵籠。")
            add_answer("鐵籠")
        else
            add_dialogue("Trent 似乎正在尋找某樣東西。")
            add_answer("某樣東西")
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("濃密的雙眉在幽靈疲憊的額頭上擠出深深的皺紋。他頭也不抬地繼續手邊的工作。「我叫 Trent。現在，請讓我專心幹活。」")
            if var_0002 then
                add_dialogue("他繼續敲打著一個造型奇特的鐵籠。")
                if not var_0003 then
                    add_answer("鐵籠")
                end
            end
            remove_answer("姓名")
        elseif answer == "某樣東西" then
            add_dialogue("「我找不到那個鐵籠了！」他大喊道。「一定是哪個蠢貨拿走了！等我查出是誰幹的、東西在哪裡，那個傢伙一定會為把它搬離我的鋪子而痛悔莫及！」")
            return
        elseif answer == "職業" then
            add_dialogue("「你是瞎了嗎！難道看不出我是個鐵匠嗎？」他看起來不是那種會跟人閒話家常的類型。")
            remove_answer("職業")
        elseif answer == "鐵籠" then
            add_dialogue("怒火彷彿化作實質的氣浪，從這名高大的幽靈身上散發出來。他從牢籠旁抬起頭，你這才發現那火光並非來自鍛爐，而是源自他的雙眼。「我造這座牢籠，就是為了毀滅那個從我身邊奪走我妻子的混帳 Horance。」~~有一瞬間，你以為他要朝你揮拳了，但隨即他沉重地嘆了口氣，鬆開緊握的雙拳，回到工作崗位上。")
            var_0003 = true
            remove_answer("鐵籠")
            add_answer({"妻子", "Horance"})
        elseif answer == "Horance" then
            add_dialogue("你話一出口，他全身便緊繃起來。~~「Horance……」這個名字從他口中吐出，簡直像一句詛咒。「我要親眼看著他那骯髒的靈魂在眼前焚毀。等他可憐兮兮地哭喊求饒時，我會放聲大笑。」不知為何，你心想自己最好別聽到那種笑聲。")
            remove_answer("Horance")
        elseif answer == "妻子" then
            add_dialogue("一滴滾燙的淚水從幽靈眼角滑落，滴在燒紅的鐵籠零件上，發出嘶的一聲便蒸發殆盡。~~「Rowena 是我的全部，是我這世上唯一的喜悅。」他的嗓音幾乎帶著柔情，但隨即又恢復了低沉沙啞的語調。「是他殺了她，奪走了我的這份喜悅。如今的我，不過是一具被恨意焚燒的空殼罷了。」")
            remove_answer("妻子")
            add_answer({"殺害", "Rowena"})
        elseif answer == "殺害" then
            add_dialogue("「那個邪惡的魔頭為了把她從我身邊偷走，竟派出不死爪牙要把她帶往黑塔。那些毫無理智的怪物在她反抗時將她殺害。」幽靈痛苦地轉向你，「我卻無力救她……蜂擁而至的骷髏戰士將我壓倒在地，我就這麼眼睜睜看著她失去性命。」~~瘋狂的執念在高大幽靈眼中閃爍，「這筆血債，我永不饒恕，也永不相忘。」")
            remove_answer("殺害")
        elseif answer == "Rowena" then
            add_dialogue("當你說出他亡妻的名字時，他舉起一隻手制止。「請不要提起那個名字。那會消磨我的恨意，而恨意是我現在僅存的一切。難道你要奪走唯一支撐我活下去的東西嗎？」看來他並未意識到自己其實早已不在人世。他臉上閃過一絲古怪的神情。~~「我們成親時，我送了她一個音樂盒，如今那成了我懷念她的唯一遺物。」他的語氣忽然一變。~~「你看看你都做了什麼？！一想到她，我就沒法幹活了！」他重新燃起一股狂熱，回到工作之中。")
            var_0004 = find_nearest(-1, 752, -356)
            if var_0004 then
                add_dialogue("你注意到他所說的那個音樂盒就放在附近。")
            end
            remove_answer("Rowena")
        elseif answer == "戒指" then
            var_0005 = remove_party_items(false, 359, 0, 295, 1)
            add_dialogue("你將戒指遞給 Trent。起初他置之不理，但隨即認出了這枚戒指，從你手中接過並舉在眼前端詳。他內心某道防線瞬間崩塌，龐大的身軀向前頹然垮下。~~你讓幽靈哭泣了一會兒；等他平復下來時，你發現他的模樣出現了驚人的變化。")
            hide_npc(142)
            switch_talk_to(1, 142)
            add_dialogue("曾經在他眼中燃燒的烈焰已然熄滅，取而代之的是深邃的幽藍。他看起來煥然一新——或者該說，成了一個截然不同的幽靈。~~「請原諒我方才的失態， " .. var_0001 .. "。我不知道自己剛才怎麼了。我只記得一片火海，卻遠不及我心中的恨意熾烈。」回憶起這一切，他露出了痛苦的神色。~~「你見過她了？你見過 Rowena 了？而且她依然掛念著我。既然如此，我更非完成這座靈魂牢籠不可。我們必須將她從 Horance 卑劣的巫術中解救出來。」")
            set_flag(421, true)
            remove_answer({"告辭", "戒指", "殺害", "Rowena", "妻子", "Horance", "職業", "姓名", "鐵籠"})
            set_flag(449, true)
            npc_trent_dialogue_1007()
        elseif answer == "告辭" then
            add_dialogue("就算他聽見了，在你告辭離去時也依舊不予理會。面對這個傷痕累累的靈魂，你心中不禁湧起深深的憐憫。")
            return
        end
    end
end