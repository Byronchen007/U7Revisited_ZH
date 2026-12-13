--- Best guess: Manages Yongi's dialogue in Vesper, a tavern keeper at the Gilded Lizard with strong anti-gargoyle sentiments.
function npc_yongi_0207(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000D

    if eventid == 1 then
        switch_talk_to(207)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = "聖者"
        var_0003 = npc_id_in_party(4)
        var_0004 = false
        var_0005 = false
        var_0006 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not var_0003 then
            add_dialogue("「啊，我的老朋友，Dupre。今天這麼好的日子，有什麼俺能替你效勞的？」")
            second_speaker(4, 0, "「啊，Yongi 老闆，你總是樂意奉上一大杯上等好酒。」")
        end
        if not get_flag(652) then
            add_dialogue("吧台後頭站著一名看起來快活開朗的漢子。「歡迎光臨金蜥蜴酒館。」")
            var_0006 = true
            set_flag(652, true)
        else
            add_dialogue("「歡迎回到金蜥蜴酒館。俺能為你做點啥？」Yongi 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「俺叫 Yongi，\" .. var_0001 .. \"。」")
                remove_answer("姓名")
                if not var_0006 then
                    add_dialogue("「那你貴姓大名？」")
                    var_0007 = utility_select_option_string_1035({var_0001, var_0002, var_0000})
                    if var_0007 == var_0002 then
                        add_dialogue("「正是，\" .. var_0001 .. \"。你說得沒錯。要是你不願告訴俺，俺可一點也不介意。」他眨了眨眼。")
                    elseif var_0007 == var_0000 then
                        add_dialogue("「歡迎來到俺的小酒館，\" .. var_0000 .. \"。」")
                    elseif var_0007 == var_0001 then
                        add_dialogue("「你說得沒錯，\" .. var_0001 .. \"。根本沒必要把名字告訴任何人。」")
                    end
                end
            elseif answer == "職業" then
                add_dialogue("「這還用問，俺就顧著這座吧台，順便聽聽客人的閒話。」他補充道，還特地摸了摸自己的右耳以示強調。")
                add_answer({"買賣", "客人"})
            elseif answer == "Vesper" then
                add_dialogue("「哎呀，除了這兒俺哪也不想去住。當然啦，要是能把石像鬼那幫豺狼趕出鎮子，這地方就更美好了。」")
                if not var_0005 then
                    add_answer("石像鬼")
                end
                remove_answer("Vesper")
            elseif answer == "石像鬼" then
                add_dialogue("「石像鬼！還有什麼好說的？牠們是這片偉大土地上爬過最卑鄙、最邪惡、最殘忍、最下賤的東西。俺再怎麼勸你離牠們遠點都不為過。俺真敢想像，要是沒了石像鬼，這座鎮子會有多美好。當然啦，俺也知道那群畜生大概也是這麼說咱們的。大家都曉得，總有一天晚上牠們會趁咱們睡覺時摸進來把大家全殺光。」")
                if not var_0004 then
                    add_dialogue("「唉，前幾天才有一隻襲擊了 Blorn。去吧，找他問問這事。」")
                    var_0004 = true
                    add_answer("Blorn")
                end
                var_0005 = true
                remove_answer("石像鬼")
                set_flag(643, true)
            elseif answer == "客人" then
                add_dialogue("「嗯，在 Vesper 裡俺熟識的其實也就那些常客：Cador、Mara 和 Blorn。你或許也想找鎮長 Auston，或是他的書記官 Liana 聊聊。啊，那可真是個標緻的小姑娘。」他朝你擠了擠眼。")
                add_answer({"Vesper", "Blorn", "Mara", "Cador"})
                remove_answer("客人")
            elseif answer == "Cador" then
                var_0008 = is_dead(get_npc_name(203))
                if var_0008 then
                    add_dialogue("「他以前每天晚上都會來這兒，直到在一場鬥毆裡送了命。」酒保說著瞇起了雙眼。")
                else
                    add_dialogue("「他每天下工後都會來這兒報到。是個好漢，幹活又賣力。」")
                end
                remove_answer("Cador")
            elseif answer == "Mara" then
                var_0009 = is_dead(get_npc_name(204))
                if var_0009 then
                    add_dialogue("「她之前跟 Cador 一起在礦場幹活。那女人比大多數男人還像條漢子。連死法也一樣——就在這酒館的一場鬥毆裡！」他說著，狐疑地打量了你一眼。")
                else
                    add_dialogue("「她跟 Cador 一起在礦場幹活。那性子硬得跟石頭似的，比鎮上大多數男人都像條漢子。」")
                end
                remove_answer("Mara")
            elseif answer == "Blorn" then
                add_dialogue("「那可是個明事理的傢伙。他最清楚這座鎮子到底出了什麼毛病！就是石像鬼！毛病全出在這兒。他痛恨牠們，恨透了。」")
                if not var_0004 then
                    add_dialogue("「不久前他甚至還被那群豺狼裡的其中一隻攔路找碴呢。你何不找他問問？」")
                    var_0004 = true
                end
                if not get_flag(643) and not var_0005 then
                    add_answer("石像鬼")
                end
                remove_answer("Blorn")
                set_flag(643, true)
            elseif answer == "買賣" then
                add_dialogue("「你是想要點食物還是飲料？」")
                add_answer({"飲料", "食物"})
                remove_answer("買賣")
            elseif answer == "食物" then
                utility_shopfood_1101()
                remove_answer("食物")
            elseif answer == "飲料" then
                utility_tavern_buy_drinks_1102()
                remove_answer("飲料")
            elseif answer == "告辭" then
                add_dialogue("「祝你一路順風、前途坦蕩！」")
                break
            end
        end
    elseif eventid == 0 then
        var_000A = get_schedule_time() -- part of the day (0-7)
        var_000B = get_schedule_type(get_npc_name(207))
        var_000C = random(4, 1)
        if var_000A >= 1 and var_000A <= 3 and var_000B == 14 then
            var_000D = "「呼嚕……呼嚕……」"
        elseif (var_000A == 4 or var_000A == 5 or var_000A == 6 or var_000A == 7 or var_000A == 0) and var_000B == 11 then
            if var_000C == 1 then
                var_000D = "「這裡有酒水點心！」"
            elseif var_000C == 2 then
                var_000D = "「來杯上等好酒吧！」"
            elseif var_000C == 3 then
                var_000D = "「我們這兒有最好的烈酒！」"
            elseif var_000C == 4 then
                var_000D = "「禁止石像鬼入內！」"
            end
        end
        bark(207, var_000D)
    end
    return
end