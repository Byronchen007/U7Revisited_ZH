--- Best guess: Manages Sintag's dialogue in Buccaneer's Den, a tough guard at the House of Games who distrusts Avatars and provides information about Hook and a torture chamber.
function npc_sintag_0225(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(225)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(225))
        var_0002 = utility_party_has_items_1073(1, 359, 981, 1, 357)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(260) or get_flag(309) then
            add_answer("Hook")
        end
        if not get_flag(686) then
            add_dialogue("你看見眼前站著你在不列顛尼亞見過最兇惡、最不好惹的守衛。")
            set_flag(686, true)
        else
            add_dialogue("「幹嘛？」Sintag 低哼一聲。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「Sintag。」那漢子咕噥道。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是博弈屋的守衛。負責把那些找碴的傢伙趕出去。」")
                add_answer({"找碴的傢伙", "博弈屋"})
            elseif answer == "博弈屋" then
                add_dialogue("「打從『那位老爺』答應付我工錢並留我下來起，我就在博弈屋幹活了。誰進誰出我都一清二楚。什麼都逃不過我的眼睛。」")
                remove_answer("博弈屋")
                add_answer("那位老爺")
            elseif answer == "那位老爺" then
                add_dialogue("「就是 Gordy 先生，博弈屋的主管。營業時間你可以在他的辦公室裡找到他。」")
                remove_answer("那位老爺")
            elseif answer == "找碴的傢伙" then
                add_dialogue("「我們這兒見過形形色色找碴的傢伙。我尤其討厭那些自稱是聖者的人。我覺得這簡直是褻瀆神明。上一個自稱是聖者的傢伙詐賭被逮了個正著。他再也沒機會這麼幹了！」")
                remove_answer("找碴的傢伙")
                add_answer({"再也沒機會", "形形色色"})
            elseif answer == "形形色色" then
                add_dialogue("「以前有個叫 Robin 的傢伙常來這兒詐賭。他帶著兩個名叫 Battles 和 Leavell 的無賴，誰敢攔他就把誰嚇跑。有天我那幾個兄弟來探望我，我們聯手把 Robin、Battles 和 Leavell 一路趕出了這座島！打那以後就再也沒見過他們了！」")
                remove_answer("形形色色")
            elseif answer == "再也沒機會" then
                if var_0002 then
                    add_dialogue("魔方微微震動了一下。「他在洞窟裡，就在拷問室。至少他剩下的殘骸還在那兒。」")
                    add_answer({"剩下的殘骸", "拷問室"})
                else
                    add_dialogue("「你不該知道得太多。」")
                    add_dialogue("Sintag 怒目瞪著你。")
                end
                remove_answer("再也沒機會")
            elseif answer == "拷問室" then
                if var_0002 then
                    add_dialogue("魔方震動了起來。「那是友誼會審訊囚犯的地方。」")
                else
                    add_dialogue("「什麼拷問室？我有說過拷問室嗎？」")
                end
                remove_answer("拷問室")
            elseif answer == "剩下的殘骸" then
                add_dialogue("「他已經由我們『照料』好一陣子了。」Sintag 露出高深莫測的微笑。")
                remove_answer("剩下的殘骸")
            elseif answer == "Hook" then
                if var_0001 == 7 then
                    if var_0002 then
                        add_dialogue("隨著 Sintag 開口，魔方震動了起來。「Hook 住在博弈屋後方的洞窟裡。賭場大廳有一扇上鎖的門通往那裡。鑰匙就在我身上。另外 Gordy 的辦公室裡也有一道密門，Hook 平常都是從那裡回家的。」")
                        add_answer("鑰匙")
                    else
                        add_dialogue("「我不認識長那樣的人。」")
                    end
                else
                    add_dialogue("「我看起來像在上班嗎？少來煩我。等正常營業時間再來博弈屋吧。」")
                end
                remove_answer("Hook")
            elseif answer == "鑰匙" then
                add_dialogue("「你想要那把鑰匙嗎？」")
                if ask_yes_no() then
                    var_0003 = add_party_items(false, 10, 234, 641, 1)
                    if var_0003 then
                        add_dialogue("「拿去吧。」")
                        utility_set_party_quest_prop8_1041(300)
                    else
                        add_dialogue("「你身上帶的東西太多了！」")
                    end
                else
                    add_dialogue("「隨便你。」")
                end
                remove_answer("鑰匙")
            elseif answer == "告辭" then
                add_dialogue("Sintag 低哼了一聲。")
                break
            end
        end
    elseif eventid == 0 then
        var_0001 = get_schedule_type(get_npc_name(225))
        var_0004 = random2(4, 1)
        if var_0001 == 7 then
            if var_0004 == 1 then
                var_0005 = "「我正盯著你的手呢！」"
            elseif var_0004 == 2 then
                var_0005 = "「不准出老千！」"
            elseif var_0004 == 3 then
                var_0005 = "「把手放在我看得見的地方。」"
            elseif var_0004 == 4 then
                var_0005 = "「別在賭桌上搞小動作。」"
            end
            bark(225, var_0005)
        else
            return
        end
    end
    return
end