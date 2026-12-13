--- Best guess: Manages Morz's dialogue, a shy farmer in Moonglow with a stutter, discussing his work with Cubolt and Tolemac, and his uncertainty about joining The Fellowship, with flag-based responses to joining or not.
function npc_morz_0158(eventid, objectref)
    local var_0000, var_0001

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
        return
    end

    start_conversation()
    switch_talk_to(158)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(512) then
        add_dialogue("你面前的男子害羞地把視線移開。")
        set_flag(512, true)
    else
        add_dialogue("「請-請-請問我能幫-幫-幫你什麼忙嗎， " .. var_0001 .. "?\"")
        add_answer("口吃")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "口吃" then
            add_dialogue("「什-什-什麼口吃？」他轉身就要離開。")
            return
        elseif answer == "Moonglow" then
            add_dialogue("他指著腳下的地面。「那就是這裡！」")
            remove_answer("Moonglow")
        elseif answer == "姓名" then
            add_dialogue("「M-M-Morz。」")
            add_answer("口吃")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我和 C-C-Cubolt 一起在這裡種-種-種田。」")
            add_answer({"這裡", "口吃", "C-C-Cubolt", "Cubolt"})
        elseif answer == "這裡" then
            add_dialogue("「M-M-Moonglow。」")
            add_answer("Moonglow")
            remove_answer("這裡")
        elseif (answer == "T-T-Tolemac" or answer == "C-C-Cubolt") then
            add_dialogue("「這一點都-都-不好笑！」他漲紅了臉，氣呼呼地轉過身去。")
            return
        elseif answer == "Cubolt" then
            add_dialogue("「他是 T-T-Tolemac 的哥-哥-哥哥。我相-相-信任他。」")
            add_answer({"口吃", "T-T-Tolemac", "Tolemac"})
            remove_answer({"C-C-Cubolt", "Cubolt"})
        elseif answer == "Tolemac" then
            add_dialogue("「T-T-Tolemac 是我-我-我的朋-朋-朋友。我認-認-認識他很久了。他剛加入了友-友-友誼會。他也想叫我-我-我加入。」")
            add_answer("友誼會")
            remove_answer({"T-T-Tolemac", "Tolemac"})
        elseif answer == "友誼會" then
            add_dialogue("「T-T-Tolemac 說他們做-做-做了很多好-好-好事，而且能幫-幫-幫我更容易交到朋-朋-朋友。可 C-C-Cubolt 覺得他們是壞-壞-壞人。我真不-不-不知道該怎麼辦-辦-辦才好。」")
            if get_flag(471) then
                add_answer("別加入")
            end
            remove_answer("友誼會")
        elseif answer == "別加入" then
            add_dialogue("「你-你-你也覺得我不該加入嗎？C-C-Cubolt 也-也-也不想讓我加入。那我-我-我想我還是算了。謝-謝-謝謝你。」")
            utility_set_party_quest_prop8_1041(20)
            remove_answer("別加入")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「再-再-再見。」")
end