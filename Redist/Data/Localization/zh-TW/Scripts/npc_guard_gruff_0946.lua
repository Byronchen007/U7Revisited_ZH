--- Best guess: Manages a guard NPC's dialogue, responding gruffly to name and job queries, likely for immersion or quest interaction.
function npc_guard_gruff_0946(eventid, objectref)
    local var_0000

    var_0000 = get_schedule_type(get_npc_name(objectref))
    if eventid == 0 then
        return
    end
    switch_talk_to(258)
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    add_dialogue("你看見一名神情嚴厲的守衛，他把自己的職責看得「非常」嚴肅。")
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我是守衛。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("這名男子看你的眼神彷彿你是個蠢才。「我是守衛，笨蛋。你該去忙你自己的事了。」")
        elseif answer == "告辭" then
            add_dialogue("「再見。」")
            break
        end
    end
    return
end