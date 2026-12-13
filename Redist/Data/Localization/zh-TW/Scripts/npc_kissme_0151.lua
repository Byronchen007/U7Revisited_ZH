--- Best guess: Handles dialogue with Kissme, a flirtatious fairy in Ambrosia, spreading love dust and discussing the island's history, Caddellite, and the hydra. Includes an option to accept a kiss.
function npc_kissme_0151(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(151)
        var_0000 = npc_id_in_party(1) --- Guess: Checks player status
        var_0001 = npc_id_in_party(2) --- Guess: Checks player status
        var_0002 = npc_id_in_party(4) --- Guess: Checks player status
        var_0003 = npc_id_in_party(3) --- Guess: Checks player status
        var_0004 = get_lord_or_lady()
        var_0005 = get_schedule_type(151) --- Guess: Gets schedule
        var_0006 = is_player_female()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(710) then
            add_dialogue("這隻活潑的小精靈圍著你翩翩起舞，一邊咯咯笑著，一邊將某種閃閃發亮的粉末撒在你頭上。")
            add_dialogue("「我愛你！沒錯，我愛你！我好愛你！」")
            set_flag(710, true)
        else
            add_dialogue("「怎麼了，我的愛人？」Kissme 問道。")
        end
        while true do
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「Kissme！Kissme！」她咯咯笑著。")
                if var_0000 then
                    second_speaker(1, 0, "「千萬別這麼做， " .. var_0004 .. "！誰知道這古怪的小東西身上藏著什麼邪惡的法術！」他湊近仔細打量著小精靈。「也許應該由我先試試，好確認是否安全……」")
                end
                if var_0001 then
                    second_speaker(2, 0, "「嘿，『我』來親她！我才不會被她嚇到呢！」")
                end
                if var_0003 then
                    second_speaker(3, 0, "「她『確實』看起來挺誘人的，不是嗎？」")
                end
                if var_0002 then
                    second_speaker(4, 0, "「我家大人問的是你的『名字』，卑劣的小怪物！」")
                end
                switch_talk_to(151)
                add_dialogue("「但這『就是』我的名字呀！Kissme！Kissme！這是真的！」")
                remove_answer("姓名")
            elseif var_0007 == "職業" then
                add_dialogue("「我的職責就是四處灑下愛情粉塵，歡迎你來到 Ambrosia！我愛你！沒錯，我好愛你！」")
                if var_0003 then
                    add_dialogue("她飛舞到 Shamino 的頭頂上方。")
                    add_dialogue("「我也愛『你』！」")
                    second_speaker(3, 0, "「要是你再大隻一點就好了……」")
                end
                if var_0001 then
                    add_dialogue("接著她繞著 Spark 飛來飛去。")
                    add_dialogue("「噢，我也愛『你』喔！」")
                    second_speaker(2, 0, "Spark 臉紅了起來。「噢，別這樣啦！」")
                end
                if var_0002 then
                    add_dialogue("Kissme 隨即飛到 Dupre 身旁。")
                    add_dialogue("「俊男！俊男！我愛你！真的！這是真的！」")
                    second_speaker(4, 0, "Dupre 揮手想趕走這隻小精靈。「離我遠點！你才不愛我！你甚至根本『不認識』我！」")
                end
                if var_0000 then
                    add_dialogue("Kissme 輕盈地滑翔到 Iolo 身邊，在他臉頰上狠狠親了一大口。")
                    add_dialogue("「沒錯！我愛你！我好愛你！」")
                    second_speaker(1, 0, "Iolo 露出一臉苦相，擦了擦自己的臉頰。")
                    second_speaker(1, 0, "「聖者，這是我這輩子遇過最邋遢、最濕黏、最……『噁心』的一個吻了！」")
                end
                add_answer({"愛情粉塵", "Ambrosia"})
            elseif var_0007 == "Ambrosia" then
                add_dialogue("「這裡就是呀！這是真的！噢，沒錯！就是 Ambrosia！」")
                if var_0000 then
                    second_speaker(1, 0, "「Ambrosia！這麼說來，它真的存在！」")
                end
                add_dialogue("「Ambrosia，不列顛尼亞失落的島嶼！你真的來到這裡了！」")
                remove_answer("Ambrosia")
                add_answer("失落的島嶼")
            elseif var_0007 == "愛情粉塵" then
                add_dialogue("「據我所知它沒有什麼特別的作用！但它很漂亮呀！」Kissme 像個孩子般咯咯笑著。「這是我向你表達愛意的方式！這是真的！」")
                remove_answer("愛情粉塵")
            elseif var_0007 == "失落的島嶼" then
                add_dialogue("「幾百年前，Ambrosia 被來自天外的巨石擊中！噢，真的沒錯！整座島都被砸得支離破碎！這是真的！」")
                remove_answer("失落的島嶼")
                add_answer({"幾百年前", "天外巨石"})
            elseif var_0007 == "天外巨石" then
                add_dialogue("「我想那叫做卡德萊特石。沒錯，我想確實是這樣！」")
                add_dialogue("「而且我『真的』好愛你，這是千真萬確的！」")
                remove_answer("天外巨石")
                add_answer("卡德萊特石")
            elseif var_0007 == "卡德萊特石" then
                add_dialogue("「大部分都聚集在九頭蛇盤據的深坑裡。你得去問問九頭蛇才行。這是真的！」")
                remove_answer("卡德萊特石")
                add_answer("九頭蛇")
            elseif var_0007 == "九頭蛇" then
                add_dialogue("「那頭九頭蛇其實是由三兄弟組成的——他們全是巨龍！這是真的！你可千萬小心別惹怒他們，他們脾氣暴躁得很呢！噢，真的就是這樣！他們非常護著自己的卡德萊特石，所以務必先找他們談談！」")
                remove_answer("九頭蛇")
            elseif var_0007 == "幾百年前" then
                add_dialogue("「Ambrosia 曾經非常美麗！沒錯，真的！那時候我的祖先們全都住在這裡！空氣中處處飄散著愛情粉塵，每一天都像寶石般璀璨！沒錯，這是真的！對呀，你會看到的！」")
                add_dialogue("「噢，我非得再親你一下不可！」")
                if not var_0006 then
                    add_dialogue("「不管你是男是女都沒關係！一點都沒關係！反正我就是要親你！」")
                end
                remove_answer("幾百年前")
                add_answer("親吻")
            elseif var_0007 == "親吻" then
                if var_0000 then
                    second_speaker(1, 0, "「不！千萬別這樣， " .. var_0004 .. ".\"")
                end
                if var_0001 then
                    second_speaker(2, 0, "「天啊，又來了！」")
                end
                if var_0003 then
                    second_speaker(3, 0, "「嘿，我覺得她挺可愛的啊！」")
                end
                if var_0002 then
                    second_speaker(4, 0, "「如果你非做不可的話， " .. var_0004 .. "，就快點解決吧。我們沒時間浪費在這種荒唐事上。」Dupre 看起來對這整件事感到相當厭煩。")
                end
                switch_talk_to(151)
                add_dialogue("你要讓 Kissme 親你嗎？")
                if select_option() then
                    add_dialogue("Kissme 在你的嘴唇上印下了一個你生平所經歷過最濕潤、最黏膩、最濡濕又最肉麻的響吻。")
                    add_dialogue("「噢，好棒！真好玩！我愛你！沒錯，這是真的！」")
                else
                    add_dialogue("「不管怎樣我都愛你！這是真的！」Kissme 咯咯笑著，又在你的頭髮上灑下更多愛情粉塵。")
                end
                remove_answer("親吻")
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「再見了，我的愛人！噢，是的！我愛你！這是真的！」")
    elseif eventid == 0 then
        var_0007 = get_schedule_time() -- part of the day (0-7)
        var_0005 = get_schedule_type(151) --- Guess: Gets schedule
        if var_0005 == 4 then
            var_0008 = random(1, 4)
            if var_0008 == 1 then
                var_0009 = "「我愛你！」"
            elseif var_0008 == 2 then
                var_0009 = "「我想親你！」"
            elseif var_0008 == 3 then
                var_0009 = "「我愛你，沒錯，我好愛你！」"
            elseif var_0008 == 4 then
                var_0009 = "「你就是我的摯愛！」"
            end
            bark(151, var_0009)
        end
    end
end