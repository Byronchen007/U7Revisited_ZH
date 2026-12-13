--- Best guess: Handles final dialogue with Adjhar after mastering the Principle of Love.
function npc_adjhar_final_0915()
    start_conversation()
    switch_talk_to(288) --- Guess: Initiates dialogue
    add_dialogue("「Adjhar 似乎又恢復成那副更為傳統的魔像守護者姿態……」")
    add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
    while true do
        if compare_answer("name", 1) then
            add_dialogue("「我過去是、今後也永遠是那位名為 Adjhar 的存在。」")
            remove_answer("姓名") --- Guess: Removes dialogue option
        elseif compare_answer("job", 1) then
            add_dialogue("「既然你已領悟了愛之原則，我便不再負有任何職責了。」")
            remove_answer("職業") --- Guess: Removes dialogue option
        elseif compare_answer("bye", 1) then
            add_dialogue("「再會了，聖者。一如既往，我感謝你施以仁慈，援救這對陷入困境的兄弟……」")
            return
        end
    end
end