--- Best guess: Manages dialogue with Bollux after restoration, acknowledging Adjhar's revival.
function npc_bollux_restored_0917(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    switch_talk_to(289) --- Guess: Initiates dialogue
    add_dialogue("「Bollux 凝視著前方，眼神幾乎一片空洞……」")
    var_0000 = set_npc_location(0, 40, 1015, objectref) --- Guess: Sets NPC location
    for _, var_0003 in ipairs({1, 2, 3, 0}) do
        if get_containerobject_s(4, 243, 797, objectref) or get_object_quality(set_npc_location(176, 1, 797, objectref)) == 243 then
            add_dialogue("「Bollux 轉過身，看見 Adjar 活生生地站在不遠處……」")
            hide_npc(289) --- Guess: Hides NPC
            switch_talk_to(1, 289) --- Guess: Initiates dialogue
            switch_talk_to(288) --- Guess: Initiates dialogue
            add_dialogue("「Adjhar 只是微笑。~『你好，兄弟。』」")
        end
    end
    add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
    while true do
        if compare_answer("name", 1) then
            remove_answer("姓名") --- Guess: Removes dialogue option
            if not get_flag(797) then
                remove_answer("姓名") --- Guess: Removes dialogue option
                add_dialogue("「他歪著頭，疑惑地盯著你看……」")
            else
                add_dialogue("「我的主人為我取名為 Bollux。」")
                set_flag(797, true)
            end
        elseif compare_answer("job", 1) then
            add_dialogue("「我在這裡……是為了守護愛之……神殿。」")
        elseif compare_answer("bye", 1) then
            add_dialogue("「願你……安好。」")
            return
        end
    end
end