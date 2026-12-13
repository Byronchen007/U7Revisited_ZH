--- Best guess: Manages Gordon's dialogue, handling his fish and chips business, Fellowship membership, and aspirations to visit Buccaneer's Den, with flag-based transactions and random vendor calls.
function npc_gordon_0058(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    if eventid ~= 1 then
        if eventid == 0 then
            var_0002 = get_schedule_time() -- part of the day (0-7)
            var_0003 = get_schedule_type(get_npc_name(58))
            var_0009 = random2(4, 1)
            if var_0003 == 7 then
                if var_0009 == 1 then
                    var_000A = "「炸魚薯條喔！」"
                elseif var_0009 == 2 then
                    var_000A = "「熱騰騰的炸魚薯條！」"
                elseif var_0009 == 3 then
                    var_000A = "「香脆炸魚薯條！」"
                elseif var_0009 == 4 then
                    var_000A = "「這裡有炸魚薯條喔！」"
                end
                bark(58, var_000A)
            else
                utility_npc_random_bark_1070(58)
            end
        end
        add_dialogue("「祝你有個愉快的一天， " .. get_lord_or_lady() .. ".\"")
        return
    end

    start_conversation()
    switch_talk_to(58)
    var_0000 = get_lord_or_lady()
    var_0001 = is_player_wearing_fellowship_medallion()
    var_0002 = get_schedule_time() -- part of the day (0-7)
    var_0003 = get_schedule_type(get_npc_name(58))
    if var_0002 == 7 then
        var_0004 = utility_distance_under_20_1020(26, 58)
        if var_0004 then
            add_dialogue("Gordon 正全神貫注地聆聽友誼會的集會，根本沒聽見你說話。")
            return
        elseif get_flag(218) then
            add_dialogue("「Batlin 到底上哪去了？他集會要遲到了！」")
        else
            add_dialogue("「哎呀！我得立刻走了！我參加友誼會的集會快遲到了！」")
            return
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(187) then
        add_dialogue("你看見一張友善的面孔正望著你。")
        set_flag(187, true)
    else
        add_dialogue("「在這美好的一天，你近來可好啊， " .. var_0000 .. "？」Gordon 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Gordon。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我推著貨車賣炸魚薯條。」")
            add_answer({"貨車", "炸魚薯條"})
        elseif answer == "炸魚薯條" then
            if var_0003 ~= 7 then
                add_dialogue("「等我開始營業的時候再來吧。」")
                return
            else
                add_dialogue("「我這裡有全不列顛尼亞最美味的炸魚薯條。每份只要 8 枚金幣。你想來一份嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    var_0006 = remove_party_items(8, 644, -359, -359)
                    if var_0006 then
                        var_0007 = add_party_items(true, 30, 359, 377, 1)
                        if var_0007 then
                            add_dialogue("他遞給你一盤。")
                            add_dialogue("「這確實是全不列顛尼亞最棒的炸魚薯條。」")
                        else
                            add_dialogue("「你身上帶的東西太多了，拿不動我的炸魚薯條！」")
                        end
                    else
                        add_dialogue("「你的金幣不夠買炸魚薯條。抱歉啦！」")
                    end
                else
                    add_dialogue("「等你餓了再回來吧，我敢保證你一定會改變心意的。」")
                end
            end
            remove_answer("炸魚薯條")
        elseif answer == "貨車" then
            add_dialogue("「我最近剛把貨車重新漆過一遍。現在吸引到更多目光，生意好上許多了。我正在存錢，打算去一趟 Buccaneer's Den。」")
            remove_answer("貨車")
            add_answer({"Buccaneer's Den", "生意"})
        elseif answer == "生意" then
            add_dialogue("「自從我成為友誼會的一員後，生意便穩步上揚。我改良並精進了炸魚麵糊的配方，如今它幾乎成了 Britain 城裡人見人愛的美饌。我甚至還曾親自為不列顛王端上過我的炸魚薯條呢。」")
            add_answer({"不列顛王", "友誼會"})
            remove_answer("生意")
        elseif answer == "不列顛王" then
            add_dialogue("「你曉得的嘛——就是那位戴著皇冠、舉止像個國王的傢伙。」")
            remove_answer("不列顛王")
        elseif answer == "友誼會" then
            if var_0001 then
                add_dialogue("「很高興看到你也是會員。下次集會能見到你嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    add_dialogue("「那我們九點整見！」")
                else
                    add_dialogue("「你應該更加嚴謹地奉行友誼會的教誨！我們的集會在九點舉行。依我看，你肯定得出席才行。」")
                end
            else
                utility_ship_1049()
            end
            remove_answer("友誼會")
        elseif answer == "理念" then
            utility_ship_1050()
            remove_answer("理念")
        elseif answer == "Buccaneer's Den" then
            add_dialogue("「我想去 Buccaneer's Den 贏點錢。那裡是海盜的享樂勝地，還有一座極為豪華的博弈館。」")
            add_answer({"博弈館", "海盜勝地"})
            remove_answer("Buccaneer's Den")
        elseif answer == "海盜勝地" then
            add_dialogue("「想必你也知道，Buccaneer's Den 過去曾是盜賊與惡徒的巢穴。正因如此，對於那些渴望體驗冒險生涯的人而言，那裡總帶著一股浪漫的吸引力。我坦白說，我正是其中之一。當你一輩子都守著貨車賣魚時，總會渴望點刺激。海盜們後來也發覺眾人私底下有多麼羨慕他們，於是便將那座島嶼改造成充滿刺激娛樂的去處。」")
            remove_answer("海盜勝地")
        elseif answer == "博弈館" then
            add_dialogue("「據說那裡有好幾種賭博遊戲！只要押注駿馬競速的勝負，就能贏得大把金幣。」")
            remove_answer("博弈館")
        elseif answer == "友誼會" then
            add_dialogue("「我親眼看見你領取徽章了。我敢說友誼會徹底改善了我的人生，而我也深信對你同樣如此。」他朝你露出心照不宣的微笑。")
            remove_answer("友誼會")
        elseif answer == "告辭" then
            break
        end
    end
    return
end