--- Best guess: Handles dialogue with Kelly, a farmer's wife at the Farmer's Market, discussing her husband Fred, their produce, and local farmers Brownie and Mack.
function npc_kelly_0051(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(51)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(51) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(180) then
            add_dialogue("汝見一位體格健壯的農婦。她向汝露出熱情好客的微笑，隨後便繼續手邊的雜務。")
            set_flag(180, true)
        else
            add_dialogue("「今日有何貴幹，竟能有幸再度迎來汝的大駕， " .. var_0000 .. "？」Kelly 說道。")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「吾名為 Kelly， " .. var_0000 .. ".\"")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「吾夫 Fred 與吾共同經營著這座農夫市集。」")
                add_answer({"買賣", "農夫市集", "Fred"})
            elseif var_0003 == "Fred" then
                add_dialogue("「吾夫 Fred 乃是 Britain 最受敬重的商人之一。他販售 Brownie 與 Mack 所生產的雞蛋與蔬菜，以及來自異域的進口水果。」")
                remove_answer("Fred")
                add_answer({"Mack", "Brownie", "蔬果", "雞蛋"})
            elseif var_0003 == "農夫市集" then
                add_dialogue("「Britain 大多數居民都是在此農夫市集採買糧食的。甚至連 Paws 的人也會專程來此購買雞蛋與蔬菜。自多年前開張以來，Fred 從未漲過任何一樣貨品的價錢。」")
                remove_answer("農夫市集")
                add_answer({"Paws", "Britain"})
            elseif var_0003 == "雞蛋" then
                add_dialogue("「農夫 Mack 養的母雞產蛋量極豐。幸好這兒的人們食慾皆如此旺盛！」")
                remove_answer("雞蛋")
            elseif var_0003 == "蔬果" then
                add_dialogue("「那些多半是賣給年長者的。吾確信汝也知曉，孩童向來不喜吃蔬菜；而有些人則因擔憂招來果蠅，不敢在家中囤放太多水果。」")
                remove_answer("蔬果")
            elseif var_0003 == "Brownie" then
                add_dialogue("「Brownie 是個好人。吾由衷盼望他能再次角逐市長之位。屆時汝可務必投他一票。」")
                remove_answer("Brownie")
            elseif var_0003 == "Mack" then
                add_dialogue("「吾想可憐的老 Mack 定是與他的雞群待在雞舍裡太久了。他是個好人，切莫被他口中那些離奇故事嚇著。他夜裡幾乎不曾闔眼，多半時間都在仰望星空。偏偏他的公雞拂曉便啼，莊稼漢可沒有睡過日出的福氣。因此他的精神便有些恍惚了。」")
                remove_answer("Mack")
            elseif var_0003 == "Britain" then
                add_dialogue("「噢，在 Britain，人們講究的是上等農產。吾見來此採買的顧客，總會仔細檢視每顆雞蛋有無裂痕，每棵蔬菜有無腐壞跡象。」")
                remove_answer("Britain")
            elseif var_0003 == "Paws" then
                add_dialogue("「Paws 的居民總是手頭拮据。吾著實同情他們。他們總是挑最廉價的貨色購買，只因那是他們僅能負擔得起的。」")
                remove_answer("Paws")
            elseif var_0003 == "買賣" then
                if var_0002 ~= 7 then
                    add_dialogue("「市集現已收攤。待我們開市營業時汝再前來吧。」")
                else
                    add_dialogue("「汝可想買些雞蛋、水果或蔬菜？我們備有大量新鮮美味的雞蛋供汝挑選，而我們的蔬菜定能保汝身強體健。」")
                    var_0003 = select_option()
                    if var_0003 then
                        add_dialogue("「吾確信此處定有合汝心意的貨品。」")
                        utility_shop_0935() --- Guess: Processes egg, fruit, or vegetable purchase
                    else
                        add_dialogue("「那麼或許改日再說吧。」")
                    end
                end
                remove_answer("買賣")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「祝汝安好， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(51) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0004 = random(1, 4)
            if var_0004 == 1 then
                var_0005 = "「快來農夫市集瞧瞧！」"
            elseif var_0004 == 2 then
                var_0005 = "「市集開張囉！」"
            elseif var_0004 == 3 then
                var_0005 = "「新鮮蔬菜！鮮美肉品！」"
            elseif var_0004 == 4 then
                var_0005 = "「走過路過莫錯過！」"
            end
            bark(51, var_0005)
        else
            utility_npc_random_bark_1070(51) --- Guess: Triggers a game event
        end
    end
end