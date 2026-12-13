--- Best guess: Handles dialogue with Mariah, a mage at the Lycaeum in Moonglow, discussing her spell and potion sales, her disorientation, and her appreciation for the library's shelves and quills.
function npc_mariah_0153(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(153)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name() --- Guess: Gets player info
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(507) then
            add_dialogue("你看見你的老友 Mariah。")
            set_flag(507, true)
        else
            if get_flag(3) then
                add_dialogue("「怎麼了， " .. var_0000 .. "？」Mariah 微笑著，那笑容顯得有些過於甜膩。")
            else
                add_dialogue("「怎麼了， " .. var_0001 .. "？我有什麼能幫你的嗎？」Mariah 向你問候道。")
            end
        end
        if not get_flag(3) then
            while true do
                var_0002 = get_answer()
                if var_0002 == "姓名" then
                    var_0003 = npc_id_in_party(1) --- Guess: Checks player status
                    if var_0003 then
                        second_speaker(1, 0, "「你肯定認得你的老夥伴 Mariah 吧？」")
                    else
                        add_dialogue("「你已經忘了我嗎， " .. var_0001 .. "？我是 Mariah 啊。」")
                    end
                    remove_answer("姓名")
                elseif var_0002 == "職業" then
                    add_dialogue("「我在 Lycaeum 這裡販售法術、藥材，有時也賣些藥水。你想買些什麼嗎， " .. var_0001 .. "?\"")
                    add_answer({"Lycaeum", "藥水", "藥材", "法術"})
                elseif var_0002 == "法術" then
                    utility_shop_0955(153) --- Guess: Buys spells
                elseif var_0002 == "藥材" then
                    utility_shopreagents_0956("Reagents") --- Guess: Buys reagents or potions
                elseif var_0002 == "藥水" then
                    add_dialogue("「恐怕， " .. var_0001 .. "，我手頭的存貨少得可憐。」")
                    utility_shopreagents_0956("Potions") --- Guess: Buys reagents or potions
                elseif var_0002 == "Lycaeum" then
                    add_dialogue("她傷感地搖搖頭。「我『神智不清』了這麼久，簡直快認不出這座城鎮了。」她睜大了眼睛。")
                    add_dialogue("「如今 Lycaeum 周遭多了這麼多建築，你看見了嗎？」")
                    add_dialogue("她停頓下來，望著你。")
                    add_dialogue("「對了，老朋友。想來是你的功勞讓以太恢復正常的吧。我由衷感謝你。」")
                    remove_answer("Lycaeum")
                elseif var_0002 == "告辭" then
                    add_dialogue("「祝你前途順遂，朋友 " .. var_0001 .. ".\"")
                    abort()
                end
            end
        else
            while true do
                var_0002 = get_answer()
                if var_0002 == "姓名" then
                    var_0003 = npc_id_in_party(1) --- Guess: Checks player status
                    if var_0003 then
                        second_speaker(1, 0, "「你肯定認得你的老夥伴 Mariah 吧？」")
                        add_dialogue("「是啊，你不認得我嗎？」她停頓了一下，瞪著你。「不過你是誰，還有我的糕點跑哪去了？」")
                    else
                        add_dialogue("「對，你可以告訴我你的名字，」她說著，環顧著整棟建築。「這麼多書，難道不美嗎？」")
                    end
                    remove_answer("姓名")
                elseif var_0002 == "職業" then
                    add_dialogue("她微笑著。「我的工作非常重要，真的。哎呀，那些書架是不是很可愛？如此整齊又有條理。」她回頭看著你。")
                    add_dialogue("「小心點！墨水瓶都裝得滿滿的，鵝毛筆也尖銳得很呢。」她咯咯笑了起來。")
                    add_answer({"鵝毛筆", "墨水瓶", "書架"})
                elseif var_0002 == "書架" then
                    add_dialogue("「這難道不是你見過最整齊、最有條理、維護得最好的書架嗎？他們把書架照料得真是太棒了！」")
                    add_answer("他們")
                    remove_answer("書架")
                elseif var_0002 == "墨水瓶" then
                    add_dialogue("「裡面總是裝得滿滿的，隨時都能派上用場。他們把墨水瓶補得滿又擦得乾淨，真是太厲害了！」")
                    add_answer("他們")
                    remove_answer("墨水瓶")
                elseif var_0002 == "鵝毛筆" then
                    add_dialogue("「哦，是啊，它們可是非常鋒利呢！每當有人需要書寫信函時總能派上用場。他們總能隨時備妥一大堆，真是太能幹了！」")
                    add_answer("他們")
                    remove_answer("鵝毛筆")
                elseif var_0002 == "他們" then
                    add_dialogue("「是啊，他們真能幹！」她的臉色忽然轉為憂傷。「但我只是負責販售罷了。」")
                    add_answer("販售")
                    remove_answer("他們")
                elseif var_0002 == "販售" then
                    add_dialogue("「沒錯，」她贊同道，「我確實負責販售。我甚至還會施法呢。事實上，我連法術都賣！不過，如果你想要藥材，那你可就不走運了，因為我只在每週七天裡的其中一天販售藥材。你想知道是哪一天嗎？」")
                    add_dialogue("「你一定收藏了一套很棒的書！我正好有件物品能配得上你的書架——一瓶藥水。只要你向我購買法術或藥材，我就只按原價賣給你一瓶藥水！」")
                    add_answer({"藥水", "藥材", "哪一天"})
                    remove_answer("販售")
                elseif var_0002 == "哪一天" then
                    add_dialogue("「哎呀，就是今天。你真走運。買個法術吧。」")
                    utility_shop_0955(153) --- Guess: Buys spells
                    remove_answer("哪一天")
                elseif var_0002 == "藥材" then
                    utility_shopreagents_0956("Reagents") --- Guess: Buys reagents or potions
                elseif var_0002 == "藥水" then
                    utility_shopreagents_0956("Potions") --- Guess: Buys reagents or potions
                elseif var_0002 == "告辭" then
                    add_dialogue("「當然，歡迎隨時回來買東西。」")
                    abort()
                end
            end
        end
    elseif eventid == 0 then
        var_0003 = get_schedule_type(153) --- Guess: Gets schedule
        var_0004 = random(1, 4)
        if var_0003 == 11 then
            if not get_flag(3) then
                if var_0004 == 1 then
                    var_0005 = "「那些糕點究竟跑哪去了！」"
                elseif var_0004 == 2 then
                    var_0005 = "「可愛又美麗的書架！」"
                elseif var_0004 == 3 then
                    var_0005 = "「可愛又美麗的墨水瓶！」"
                elseif var_0004 == 4 then
                    var_0005 = "「魔法正瀰漫在空氣之中……」"
                end
                bark(153, var_0005)
            else
                utility_npc_random_bark_1070(153) --- Guess: Triggers game event
            end
        end
    end
end