--- Best guess: Manages Gharl's dialogue, a troll prisoner, discussing his life of hunting and eating, now limited to sleeping in jail, with a flag-based food offering that reveals a secret about a troll ally.
function npc_gharl_0111(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
    end

    start_conversation()
    switch_talk_to(111)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(329) then
        add_dialogue("你看見一頭巨魔正縮在牢房裡生悶氣。隨著牠的呼吸，可見肋骨從粗糙的獸皮下清楚突出。")
    else
        add_dialogue("「你想幹嘛？」Gharl 低吼道。")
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
            add_dialogue("「我，Gharl。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("牠搖搖頭。「沒工作。打獵。吃飯。睡覺。現在，」牠朝牢房四周比劃著，「沒得打獵，沒得吃，只能睡覺。」")
            add_answer({"睡覺", "吃飯", "打獵"})
        elseif answer == "打獵" then
            add_dialogue("「我厲害獵手。抓很多東西。」")
            remove_answer("打獵")
        elseif answer == "睡覺" then
            add_dialogue("「我還是會睡，」牠聳聳肩說道，「但不如在家時睡得香。」")
            remove_answer("睡覺")
            add_answer("家")
        elseif answer == "家" then
            add_dialogue("牠古怪地盯著你說：「跟其他巨魔一起，肉臉傢伙！就在橋底下。」")
            remove_answer("家")
        elseif answer == "吃飯" then
            add_dialogue("「沒東西吃。」牠搖搖頭。「不給飯吃。恨死獄卒！」牠咆哮道。")
            remove_answer("吃飯")
            add_answer("給予食物")
        elseif answer == "給予食物" then
            add_dialogue("「你給我食物？」牠臉上露出又驚又喜的神情。「你給我食物，我告訴你秘密。好嗎？」")
            var_0002 = ask_yes_no()
            if var_0002 then
                var_0003 = remove_party_items(0, 359, 359, 377, 1)
                if var_0003 then
                    add_dialogue("牠三兩口便將食物吞下肚。~~「我謝你。想要秘密？」")
                    add_answer("秘密")
                else
                    add_dialogue("「你在戲弄我。我不喜歡你。」")
                    return
                end
            else
                add_dialogue("「滾開。」")
                return
            end
            remove_answer("給予食物")
        elseif answer == "秘密" then
            add_dialogue("「巨魔有強大盟友。危機逼近時，他會在腦袋裡警告我們。」")
            remove_answer("秘密")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("牠咕噥一聲，轉過身去。")
    return
end