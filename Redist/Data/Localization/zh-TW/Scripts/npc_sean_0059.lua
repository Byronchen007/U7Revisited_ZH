--- Best guess: Manages Sean's dialogue, handling his jewelry business, Fellowship involvement, and gem transactions, with flag-based progression and complex gem validation loops.
function npc_sean_0059(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    if eventid ~= 1 then
        if eventid == 0 then
            var_0001 = get_schedule_time() -- part of the day (0-7)
            var_0002 = get_schedule_type(get_npc_name(59))
            var_0011 = random2(4, 1)
            if var_0002 == 7 then
                if var_0011 == 1 then
                    var_0012 = "「精緻珠寶喔！」"
                elseif var_0011 == 2 then
                    var_0012 = "「需要金飾小物嗎？」"
                elseif var_0011 == 3 then
                    var_0012 = "「上等寶石喔！」"
                elseif var_0011 == 4 then
                    var_0012 = "「精雕細琢的珠寶喔！」"
                end
                bark(59, var_0012)
            else
                utility_npc_random_bark_1070(59)
            end
        end
        add_dialogue("「我想你一定有要事在身吧。」Sean 微笑著說。")
        return
    end

    start_conversation()
    switch_talk_to(59)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(59))
    var_0003 = is_player_wearing_fellowship_medallion()
    if var_0001 == 7 then
        var_0004 = utility_distance_under_20_1020(26, 59)
        if var_0004 then
            add_dialogue("Sean 正全神貫注地聆聽著友誼會的集會。")
            return
        elseif get_flag(218) then
            add_dialogue("「真不知道 Batlin 上哪去了。他從來沒缺席過友誼會的集會！」")
        else
            add_dialogue("「我現在可不能停下來閒聊！我趕著去參加友誼會的集會，快遲到了！」")
            return
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(188) then
        add_dialogue("你看見一名男子，稚氣未脫的臉龐上卻長著一雙銳利審視的眼眸，彷彿歷盡滄桑。")
        set_flag(188, true)
    else
        add_dialogue("「請問我有什麼能為你效勞的， " .. var_0000 .. "？」Sean 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我名叫 Sean。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「只要不是在處理友誼會的事務，我就在 Britain 這裡做個珠寶匠。想買點什麼的話，儘管開口！」")
            add_answer({"買賣", "Britain", "珠寶匠", "友誼會"})
        elseif answer == "珠寶匠" then
            add_dialogue("「這是門極為精細的手藝，需要少數人才具備的獨到巧勁。你必須精準掌握處理珍貴材料的方法。只有最頂尖的工匠才能成為珠寶匠，而我們獲得的報酬也最為豐厚。」")
            remove_answer("珠寶匠")
            add_answer({"頂尖工匠", "珍貴材料"})
        elseif answer == "珍貴材料" then
            add_dialogue("「我時常需要新材料來打造我那獨一無二的珠寶。我一直都在收購寶石。要是你哪天弄到了什麼寶石，想脫手換錢的話，找我就對了。」")
            remove_answer("珍貴材料")
            add_answer("寶石")
        elseif answer == "頂尖工匠" then
            add_dialogue("「就像我告訴過你的，只有最頂尖的工匠才能成為珠寶匠，而我就是珠寶匠中的翹楚。這還不足以說明一切嗎？」Sean 輕哼一聲。「我這買賣賺得比造幣廠還多呢！」他勉強乾笑了幾聲。")
            remove_answer("頂尖工匠")
        elseif answer == "寶石" then
            if var_0002 ~= 7 then
                add_dialogue("「珠寶店目前已經打烊了。晚點再來吧！」")
            else
                add_dialogue("「你有寶石要賣嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    add_dialogue("「每顆寶石我出價 30 枚金幣。這價錢你滿意嗎？」")
                    var_0006 = ask_yes_no()
                    if var_0006 then
                        var_0007 = {13, 12}
                        for _, item in ipairs(var_0007) do
                            if count_objects(item, 359, 760, 357) then
                                if item == 12 then
                                    add_dialogue("「你把我當傻瓜嗎？！這顆藍色小玩意根本一文不值！」")
                                elseif item == 13 then
                                    add_dialogue("Sean 的臉色一沉。「這顆寶石又小又黑，簡直像邪惡巫妖的心臟一樣陰森。拿走別讓我看見！」")
                                end
                                return
                            end
                        end
                        var_000B = count_objects(359, 359, 760, 357)
                        var_000C = var_000B * 30
                        var_000D = remove_party_items(var_000B, 760, -359, -359)
                        if var_000B == 0 then
                            add_dialogue("「你根本半顆寶石都沒有！你是個騙子！我才不跟這種人做生意！」")
                            return
                        end
                        if var_000B == 1 then
                            add_dialogue("「我看你身上有一顆寶石。」")
                        elseif var_000B > 1 then
                            add_dialogue("「我看你身上有 " .. var_000B .. " 顆寶石。」")
                        end
                        var_000E = add_party_items(true, 359, 359, 644, var_000C)
                        if var_000E then
                            add_dialogue("「這是付給你的錢。」")
                        else
                            add_dialogue("「你身上的東西太重了，拿不動這些錢！」")
                            var_000F = add_party_items(true, 359, 359, 760, var_000B)
                        end
                    else
                        add_dialogue("「那看來我們也沒什麼好談的了。」")
                    end
                else
                    add_dialogue("「既然沒寶石要賣，就別提這茬浪費我的時間！」")
                end
            end
            remove_answer("寶石")
        elseif answer == "友誼會" then
            if var_0003 then
                add_dialogue("「原來你是會員啊！」Sean 看向你的眼神頓時多了幾分敬意。「我敢保證，友誼會將來定會讓你受益無窮。」他帶著幾分居高臨下的神情微笑著。")
            else
                add_dialogue("「就連你也可以加入友誼會，我可以多跟你聊聊這件事。」")
                utility_ship_1049()
                add_dialogue("「如果你願意的話，我可以為你講解友誼會的理念。」")
            end
            remove_answer("友誼會")
            add_answer("理念")
        elseif answer == "理念" then
            add_dialogue("「你真的有興趣想聽更多嗎？」")
            var_0010 = ask_yes_no()
            if var_0010 then
                utility_ship_1050()
            else
                add_dialogue("「我還以為自己是在對牛彈琴呢。」")
            end
            remove_answer("理念")
        elseif answer == "Britain" then
            add_dialogue("「我把整個生意都搬來 Britain，就是為了離友誼會總會近一些。你絕對想不到我加入友誼會後，生意興隆了多少。」")
            remove_answer("Britain")
            add_answer("友誼會")
        elseif answer == "買賣" then
            if var_0002 == 7 then
                add_dialogue("「想買點什麼嗎？」")
                if ask_yes_no() then
                    utility_shop_0995()
                else
                    add_dialogue("「那請隨意挑挑看吧。」")
                end
            else
                add_dialogue("「請於正常營業時間再光臨本店。」")
            end
            remove_answer("買賣")
        elseif answer == "告辭" then
            break
        end
    end
    return
end