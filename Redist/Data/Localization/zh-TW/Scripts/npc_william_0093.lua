--- Best guess: Manages William's dialogue, a sawmill worker in Minoc, discussing the gruesome murders he discovered, his Fellowship membership, and Owen's monument, with flag-based progression and philosophy triggers.
function npc_william_0093(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(93)
        end
        add_dialogue("一打發走你，過度驚慌的 William 便雙手掩面。")
        return
    end

    start_conversation()
    switch_talk_to(93)
    var_0000 = get_schedule_type(get_npc_name(93))
    var_0001 = get_schedule_time() -- part of the day (0-7)
    if var_0001 == 7 and var_0000 ~= 16 then
        var_0002 = utility_distance_under_20_1020(81, 93)
        if var_0002 then
            add_dialogue("William 不願將注意力從友誼會的集會上移開。")
            return
        end
        add_dialogue("「我現在不能停下來跟你說話！我趕著去大廳參加友誼會的集會，已經遲到了！」")
        return
    end
    var_0003 = is_player_wearing_fellowship_medallion()
    var_0004 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(280) then
        add_dialogue("你看到一名面露極度憂慮神色的男子。")
        set_flag(280, true)
    else
        add_dialogue("「聖者！怎麼了？你為什麼又要找我說話？現在又出什麼事了？！」William 說道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 William， " .. var_0004 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            if get_flag(287) then
                add_dialogue("「我在 Minoc 這裡的鋸木廠工作。」")
                add_answer({"Minoc", "鋸木廠"})
            else
                add_dialogue("「在這種時候問這種問題真是太荒謬了！天哪，我剛走進我的鋸木廠時簡直嚇破了膽，我看見那兩個人不僅死透了，還被撕裂得幾乎面目全非！」")
                set_flag(287, true)
                add_answer("謀殺案")
            end
        elseif answer == "鋸木廠" then
            add_dialogue("「我把 Yew 的伐木工砍下來的原木運來，在當地的鋸木廠裡鋸成木板。然後再把木板賣出去——大多數賣給造船師 Owen，也有一些賣給藝術家公會。」")
            remove_answer("鋸木廠")
        elseif answer == "Minoc" then
            add_dialogue("「在這些謀殺案發生之前，這裡原本是個如此寧靜的小鎮。我簡直不敢相信。」")
            remove_answer("Minoc")
            add_answer("謀殺案")
        elseif answer == "謀殺案" then
            if not get_flag(266) then
                add_dialogue("「今早我一去開鋸木廠門時就發現了屍體。我動用了所有從內在力量三合一以及友誼會教誨中修得的克制力，才沒在看到那副慘狀時發瘋。這一定是昨晚某個時候發生的，但我向你發誓，我什麼聲音都沒聽到！」")
                set_flag(266, true)
            else
                add_dialogue("「我以友誼會的名義發誓，關於這起謀殺案，我已經把我所知道的一切都告訴你了！」")
            end
            remove_answer("謀殺案")
            add_answer("友誼會")
        elseif answer == "友誼會" then
            add_dialogue("「我加入友誼會才沒多久。我最近才開始參加 Elynor 主持的集會。也就是自從他們宣布要建造那座紀念碑之後。」")
            if var_0003 then
                add_dialogue("「真高興你也是我在友誼會裡的弟兄；我知道我可以信任你。我擔心的是這鎮上的其他所有人。」")
            else
                add_dialogue("「你想進一步了解友誼會嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    utility_ship_1049()
                else
                    add_dialogue("「相信我，你根本無法理解人生能有多麼殘酷和可怕！你需要友誼會！我很慶幸自己及時找到了它，才得以面對屬於我自己的關鍵時刻！我希望你能在為時已晚之前，明白你也需要友誼會！」")
                end
            end
            remove_answer("友誼會")
            add_answer("紀念碑")
        elseif answer == "理念" then
            utility_ship_1050()
            remove_answer("理念")
        elseif answer == "紀念碑" then
            add_dialogue("「你一定知道的！就是造船師 Owen 站在高桅帆船船首的那座紀念碑。全鎮的人都知道這件事！」")
            remove_answer("紀念碑")
        elseif answer == "告辭" then
            break
        end
    end
    return
end