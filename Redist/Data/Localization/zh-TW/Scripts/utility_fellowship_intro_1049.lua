--- This function is called by Fellowship members who are asked about the Fellowship.
--- They respond with a random blurb to make the conversation feel more real.
function utility_fellowship_intro_1049()
    debug_print("utility_fellowship_intro_1049")
    local var_0000, var_0001, var_0002

    var_0001 = random(1, 4)
    if var_0001 == 1 then
        add_dialogue("「友誼會是一個心靈追尋者的社群，致力於達到人類潛能的最高境界，並將這套理念自由地分享給所有民眾。」")
        add_dialogue("「友誼會是在二十年前由 Batlin 創立的，並獲得了不列顛王的全力認可與支持。」")
    elseif var_0001 == 2 then
        add_dialogue("「友誼會是一個很棒的組織，對所有不列顛尼亞的人民敞開大門。」")
        add_dialogue("「透過研習它的理念，我學到了許多東西，這幫助我活出了最充實的人生。」")
        add_dialogue("「透過友誼會，我得以達成我人生立下的目標，加入它讓我成為一個更好的人。」")
    elseif var_0001 == 3 then
        add_dialogue("「友誼會是一個致力於追隨真正偉大人物 Batlin 教誨的哲學團體。」")
        add_dialogue("「在聖者缺席的這段期間，Batlin 某種程度上成了不列顛尼亞人民的精神導師。」")
        add_dialogue("「透過他的演說與著作，他改變了許多人的生命，也包括我自己在內。」")
    elseif var_0001 == 4 then
        add_dialogue("「友誼會是近年來在不列顛尼亞民眾之間大受歡迎的團體。」")
        add_dialogue("「雖然表面上它看起來只像是一個研討特定理念的學術社團，但它的教義擁有永遠改變不列顛尼亞社會面貌的力量。」")
        add_dialogue("「它的儀式是令人深受感動的體驗。」")
    end
    add_answer("理念")
end