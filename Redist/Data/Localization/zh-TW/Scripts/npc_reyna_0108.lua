--- Best guess: Manages Reyna's dialogue, a healer near Empath Abbey, discussing her mother's grave, healing services, and local figures, with flag-based flower offerings and emergency healing checks using a loop.
function npc_reyna_0108(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
    end

    start_conversation()
    switch_talk_to(108)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = 108
    var_0003 = false
    var_0004 = false
    var_0005 = utility_party_has_items_1073(4, 359, 999, 1, 357)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(326) then
        add_dialogue("這名女子雙眼閃爍著光芒向你致意。")
        set_flag(326, true)
    else
        add_dialogue("「你好， " .. var_0000 .. "，」Reyna 說道。")
    end
    var_0006 = find_nearest(-1, 715, 356)
    if var_0006 == 0 and not get_flag(296) then
        add_answer("墓園")
    end
    if var_0005 and not get_flag(296) then
        add_answer("帶來花束")
    end
    if get_flag(355) then
        add_answer("治療")
        var_0004 = true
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
            add_dialogue("「我是 Reyna，」她說著，撥開臉龐上的髮絲。")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是名治療師，選擇在這片森林附近開設醫館。」")
            set_flag(355, true)
            if not var_0004 then
                add_answer("治療")
            end
            add_answer("森林")
            if get_flag(315) then
                add_answer("動物")
            end
        elseif answer == "森林" then
            add_dialogue("「我想在這裡生活與行醫，是因為這片土地十分美麗。我發掘了許多有趣的事物。可惜森林太過遼闊，住在這帶的許多鄰居我都還沒機會認識。我只知道修道院就在我家對面。~~「而且這附近還住著一位學者。」她沉思了片刻。「另外，修道院東邊好像還有一座監獄。」")
            remove_answer("森林")
            add_answer({"監獄", "學者", "修道院"})
        elseif answer == "監獄" then
            add_dialogue("「我其實從沒親眼見過，」她笑著說，「不過聽說牢房就設在法庭旁邊，好讓審判一結束就能省事地立刻關押犯人。」")
            remove_answer("監獄")
        elseif answer == "學者" then
            add_dialogue("「我聽 Aimi 說過，他才華橫溢，而且……對於教導那些渴望增長見聞的人，似乎有點太過熱心了。」")
            if not var_0003 then
                add_answer("Aimi")
            end
            remove_answer("學者")
        elseif answer == "Aimi" then
            var_0003 = true
            if get_flag(346) then
                add_dialogue("「她是修道院裡負責照料花園的修士。」")
            else
                add_dialogue("「她是住在修道院裡的修士之一。到目前為止，她也是我在這片森林裡唯一真正見過的人。」")
            end
            remove_answer("Aimi")
        elseif answer == "修道院" then
            add_dialogue("「這一帶——也就是 Empath Abbey——正是因住在玫瑰兄弟會修道院的修士們而得名。據說他們釀的酒十分香醇。其中有位修士會在閒暇時照料一座美麗的花園，事實上，我經常向她買花。~~不過，」她咧嘴一笑，「至於其他修士嘛，我只見過他們整天釀酒，然後在鄉間閒晃。」")
            set_flag(346, true)
            remove_answer("修道院")
            add_answer({"其他修士", "花朵"})
        elseif answer == "其他修士" then
            add_dialogue("「我只見過 Aimi，但我知道那裡還有一兩位在釀酒的修士。」")
            if not var_0003 then
                add_answer("Aimi")
            end
            remove_answer("其他修士")
        elseif answer == "花朵" then
            add_dialogue("「是的，我買花是為了獻給我的母親。」")
            if not get_flag(296) then
                add_answer("母親")
            end
            remove_answer("花朵")
        elseif (answer == "墓園" or answer == "母親") then
            set_flag(296, true)
            if var_0006 == 0 then
                var_0007 = ""
                var_0008 = find_nearby(0, 10, 999, 108)
                for var_000B in ipairs(var_0008) do
                    if get_object_frame(var_000B) == 4 then
                        var_0007 = "我知道這裡已經有許多很美的花朵了，但再多的花也訴說不盡我對她的思念。 "
                    end
                end
            end
            add_dialogue("她低頭看著自己的腳尖，隨即又抬眼望向你，顯然正強忍著淚水。~~「幾個月前，母親在她的家鄉過世了。她是在這片森林出生的，生前曾要求葬在這裡，好離我近一點。每天早晨我都會來這裡探望她，在她的墓前擺上鮮花。~~「可是，」一滴淚水滑落她的臉龐，「我們家只有我住在附近，其他人沒辦法常來探望或獻花。~~「她的墳墓有時看起來好孤單冷清。」她望向遠方嘆了口氣。「" .. var_0007 .. "要是有辦法能多帶些花來給她就好了。」~~她連忙轉過身來望著你。~~「真不好意思，我扯了這麼多。請見諒， " .. var_0000 .. ".\"")
            remove_answer({"墓園", "母親"})
            if var_0005 then
                add_answer("我有花")
            end
        elseif (answer == "我有花" or answer == "帶來花束") then
            add_dialogue("她一看到那束鮮花，雙眼頓時亮了起來。~~「花好美啊！你真是太善良了， " .. var_0000 .. "，竟然替我母親帶來了鮮花！我真迫不及待想把它們擺在她的墓前。」")
            var_000C = remove_party_items(true, 4, 359, 999, 1)
            var_000D = random2(6, 1)
            if var_000D == 1 or var_000D == 2 then
                var_000E = 9
            elseif var_000D == 3 or var_000D == 4 or var_000D == 5 then
                var_000E = 19
            elseif var_000D == 6 then
                var_000E = 90
            end
            utility_set_party_quest_prop8_1041(var_000E)
            set_flag(313, true)
            remove_answer({"帶來花束", "我有花"})
        elseif answer == "治療" then
            if var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                set_flag(314, true)
                if get_flag(313) then
                    var_000F = true
                    add_dialogue("「感謝你贈送的這束鮮花，往後我會以半價為你提供治療。」她對你微笑著說。")
                    utility_healer_resurrect_dialogue_0978(200, 5, 15)
                else
                    utility_healer_resurrect_dialogue_0978(400, 10, 30)
                end
            else
                add_dialogue("「很抱歉， " .. var_0000 .. "，但除非是緊急狀況，否則我希望能等醫館開門營業後再行診療。」")
                add_answer("緊急狀況")
            end
        elseif answer == "緊急狀況" then
            var_0010 = get_party_members()
            var_0011 = 0
            var_0012 = false
            for var_0013 in ipairs(var_0010) do
                var_0011 = var_0011 + 1
                var_0016 = get_item_flag(8, var_0015)
                if var_0016 then
                    var_0012 = true
                end
                var_0017 = get_npc_quality(3, var_0015)
                if var_0017 < 10 then
                    var_0012 = true
                end
            end
            if var_0011 > 1 then
                var_0018 = " 和你的夥伴們"
            else
                var_0018 = ""
            end
            add_dialogue("她迅速替你檢查了一番" .. var_0018 .. ".")
            if var_0012 == true then
                set_flag(314, true)
                add_dialogue("「你說得沒錯， " .. var_0000 .. "。這確實是萬分緊急的狀況！」")
                add_answer("治療")
            else
                add_dialogue("「抱歉，但你的傷勢並不致命。或許你可以等醫館開門時再過來。」")
            end
            remove_answer("緊急狀況")
        elseif answer == "動物" then
            add_dialogue("她害羞地笑了笑。~~「我非常喜歡動物。年紀還很小的時候，我曾撿到一隻病弱的鴿子，卻沒能把牠救活。從那時起，我便開始鑽研治療之術，希望能幫助其他需要救治的動物。~~「當然啦，」她輕笑著說，「既然學成了這門手藝，現在我也會用來醫治人們。」")
            remove_answer("動物")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「再會了， " .. var_0000 .. ".")
    if get_flag(313) then
        add_dialogue("「謝謝你送的花束！")
        if var_000F then
            set_flag(313, false)
        end
    end
    add_dialogue("「願健康永遠伴隨著你！」")
    set_flag(314, false)
    return
end