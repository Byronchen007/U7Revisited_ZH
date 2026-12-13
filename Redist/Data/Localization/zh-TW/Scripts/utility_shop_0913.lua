--- Best guess: Advances the quest by revealing how to restore Bollux using a new heart from the Tree of Life.
function utility_shop_0913(eventid, objectref)
    set_flag(802, true)
    add_dialogue("「果然不出我所料。Bollux 以為他必須獻出自己的心臟……」")
    hide_npc(288) --- Guess: Hides NPC
    say_with_newline("「我並非有意冒犯，但這件事難道不牽涉到死亡嗎……」") --- Guess: Says with newline
    switch_talk_to(288) --- Guess: Initiates dialogue
    add_dialogue("「『然而，』Adjhar 微笑道，『這並無必要，因為若 Bollux 早知如此……』」")
    set_flag(801, true)
end