--- Best guess: Explains The Fellowship's philosophy and offers to join, directing the player to Batlin if interested, or noting existing membership.
function utility_fellowship_philosophy_1050()
    debug_print("Starting script utility_fellowship_philosophy_1050()")
    local var_0000, var_0001
    add_dialogue("「友誼會倡導『樂觀認知』的哲學，這是一種將自信的思維秩序運用於生活的方法，")
    add_dialogue("透過所謂的『內在力量三原則』來實踐。這套三原則其實就是三項基本準則，只要將它們融會貫通並共同實踐，就能使人變得更有創造力、")
    add_dialogue("更為滿足，並在人生中取得成功。這三項準則分別是：追求團結、信任同胞，以及德配其位。")
    add_dialogue("『追求團結』基本上意味著人們應當彼此合作、同心協力。")
    add_dialogue("『信任同胞』蘊含著我們皆為一體的道理，我們不該彼此仇恨或恐懼。")
    add_dialogue("『德配其位』則指出，我們每個人都必須努力讓自己配得上人生中所追求的事物。」")
    var_0000 = is_player_wearing_fellowship_medallion()
    if not var_0000 then
        var_0001 = ask_yes_no("「你想加入嗎？」")
        if var_0001 == true then
            add_dialogue("「那你應該立刻前往位於 Britain 的友誼會總部拜訪 Batlin。」")
        else
            add_dialogue("「喔。好吧，也許改天你就能領悟其中的奧義了。」")
        end
    else
        add_dialogue("「哎呀！我現在才注意到你的徽章！這些道理你早就知道了！你已經是我們的一員了！真抱歉，剛才還對你長篇大論一番！」")
    end
end