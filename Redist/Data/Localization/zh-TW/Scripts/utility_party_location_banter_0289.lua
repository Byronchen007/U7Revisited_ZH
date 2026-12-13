--- Party-member location banter (eggs near towns/dungeons/shrines).
--- var_0003 == 0 → bark only; == 1 → short dialogue.
--- IMPORTANT: do NOT call start_conversation() for bark-only lines — that opened
--- an empty conversation UI (flicker) whenever these eggs fired at game start.

function utility_party_location_banter_0289(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid ~= 3 then
        return
    end

    var_0000 = ""
    var_0001 = get_object_quality(objectref)
    var_0002 = objectref
    var_0003 = 0
    if var_0001 == 0 then
        var_0000 = "「歡迎光臨，聖者。」"
        var_0003 = 0
    elseif var_0001 == 1 then
        -- Usecode Func0621: the crystal-ball hint only once the Wisp has the notebook.
        if get_flag(343) then
            var_0000 = "也許你該使用那顆水晶球。"
            var_0002 = 357
            var_0003 = 1
        else
            return
        end
    elseif var_0001 == 2 then
        var_0000 = "我們到了嗎？"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 3 then
        var_0000 = "我真想喝上一杯。"
        var_0002 = 4
        var_0003 = 0
    elseif var_0001 == 4 then
        var_0000 = "我這把老骨頭可經不起這種折騰了。"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 5 then
        var_0000 = "我聽到什麼動靜！"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 6 then
        var_0000 = "天啊！怎麼又下雨了！"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 7 then
        var_0000 = "真希望能有雙沼澤長靴！"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 8 then
        var_0000 = "我們什麼時候才能歇息？"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 9 then
        var_0000 = "這裡是 Destard 地城。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 10 then
        var_0000 = "這裡是 Despise 地城。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 11 then
        var_0000 = "這裡是 Deceit 地城。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 12 then
        var_0000 = "這裡是蜂穴。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 13 then
        var_0000 = "這裡是 Minoc 礦坑。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 14 then
        var_0000 = "這裡是 Vesper 礦坑。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 15 then
        var_0000 = "這看起來挺有意思的。"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 16 then
        var_0000 = "這地方陰森森的。"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 17 then
        var_0000 = "哇……！"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 18 then
        var_0000 = "大夥來唱首船歌吧！"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 19 then
        var_0000 = "咱們去贏點金幣吧！"
        var_0002 = 4
        var_0003 = 0
    elseif var_0001 == 20 then
        var_0000 = "聖者，他們正在上演以你為主角的戲劇呢！"
        var_0002 = 1
        var_0003 = 1
    elseif var_0001 == 21 then
        var_0000 = "Britain 真是座大城啊！"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 22 then
        var_0000 = "務必小心謹慎。誰知道林間樹影中潛藏著什麼東西……"
        var_0002 = 357
        var_0003 = 1
    elseif var_0001 == 23 then
        var_0000 = "你的石像鬼語練得如何了？"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 24 then
        var_0000 = "這裡住的才是真正的戰士！"
        var_0002 = 4
        var_0003 = 0
    elseif var_0001 == 25 then
        var_0000 = "你當年的舊聖物就在這兒呢！"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 26 then
        var_0000 = "那麵包聞起來真香……"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 27 then
        var_0000 = "那食物聞起來真香……"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 28 then
        var_0000 = "那水果看起來真誘人……"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 29 then
        var_0000 = "我有點犯睏了……"
        var_0002 = 2
        var_0003 = 0
    elseif var_0001 == 30 then
        var_0000 = "憐憫神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 31 then
        var_0000 = "誠實神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 32 then
        var_0000 = "正義神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 33 then
        var_0000 = "靈性神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 34 then
        var_0000 = "榮譽神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 35 then
        var_0000 = "勇氣神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 36 then
        var_0000 = "犧牲神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 37 then
        var_0000 = "謙卑神殿！"
        var_0002 = 3
        var_0003 = 0
    elseif var_0001 == 38 then
        var_0000 = "當心橋邊的巨魔。"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 39 then
        var_0000 = "啊，溫暖甜蜜的家。"
        var_0002 = 1
        var_0003 = 0
    elseif var_0001 == 40 then
        var_0000 = "那噪音！啊！頭痛欲裂！"
        var_0002 = 357
        var_0003 = 0
    elseif var_0001 == 41 then
        if not utility_party_has_items_1073(0, 359, 981, 1, 357) and get_flag(4) then
            var_0000 = "你把小球體忘在後頭了！"
            var_0002 = 357
            var_0003 = 1
        else
            return
        end
    elseif var_0001 == 42 then
        if not utility_party_has_items_1073(1, 359, 981, 1, 357) and get_flag(5) then
            var_0000 = "你把小立方體忘在後頭了！"
            var_0002 = 357
            var_0003 = 1
        else
            return
        end
    elseif var_0001 == 43 then
        if not utility_party_has_items_1073(2, 359, 981, 1, 357) and get_flag(3) then
            var_0000 = "你把小四面體忘在後頭了！"
            var_0002 = 357
            var_0003 = 1
        else
            return
        end
    else
        -- Unknown quality — nothing to say
        return
    end

    if var_0000 == nil or var_0000 == "" then
        return
    end

    if var_0002 == 357 then
        var_0002 = get_player_id and get_player_id() or get_avatar_ref()
        if var_0002 == 356 or var_0002 == -356 or var_0002 == 0 then
            return
        end
    end

    if var_0003 == 0 then
        -- Bark only — no conversation UI
        if string.sub(var_0000, 1, 1) ~= "@" then
            var_0000 = "「" .. var_0000 .. "@"
        end
        if npc_id_in_party(var_0002) then
            bark(var_0002, var_0000)
        end
    else
        -- Short dialogue from a party member
        if npc_id_in_party(var_0002) then
            start_conversation()
            switch_talk_to(var_0002)
            add_dialogue(var_0000)
            hide_npc(var_0002)
        end
    end
end