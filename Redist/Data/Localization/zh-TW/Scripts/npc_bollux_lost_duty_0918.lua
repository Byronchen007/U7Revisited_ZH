--- Best guess: Handles dialogue with Bollux after he loses his duty.
function npc_bollux_lost_duty_0918()
    start_conversation()
    switch_talk_to(289) --- Guess: Initiates dialogue
    add_dialogue("「這具魔像似乎已恢復他那沉穩冷靜的神態……」")
    add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
    while true do
        if compare_answer("name", 1) then
            remove_answer("姓名") --- Guess: Removes dialogue option
            if not get_flag(797) then
                add_dialogue("「他歪著頭，疑惑地凝視著你……」")
            else
                add_dialogue("「我的主人為我取名為 Bollux。」")
                set_flag(797, true)
            end
        elseif compare_answer("job", 1) then
            add_dialogue("「我在此守衛……」他停頓了一下，顯然陷入深思。「我現在已無職責可守。」")
            remove_answer("職業") --- Guess: Removes dialogue option
        elseif compare_answer("bye", 1) then
            add_dialogue("「再……會。」")
            return
        end
    end
end