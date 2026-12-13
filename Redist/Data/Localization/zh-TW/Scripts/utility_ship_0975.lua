--- Best guess: Manages a scripted Fellowship sermon focusing on trust, with NPC interactions and an option to leave early prompted by Iolo.
function utility_ship_0975()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0000 = npc_id_in_party(156)
    var_0001 = npc_id_in_party(157)
    var_0002 = npc_id_in_party(1)
    var_0003 = npc_id_in_party(4)
    add_dialogue("「各位會員，你們每個人都曾經歷過——而且毫無疑問將再次面對——感到狂熱灼燒的時刻。當你的心智被虛幻的念頭與異象蒙蔽的時刻。當你的認知毫無來由地徹底消失的時刻。甚至，當你或許曾懷疑起友誼會自身教誨的時刻！」")
    if not var_0000 then
        switch_talk_to(156)
        add_dialogue("你看見那名女書記倒抽一口氣，雙眼因難以置信而睜大。")
        hide_npc(156)
        switch_talk_to(250)
    end
    add_dialogue("「三合之道的第二條原則是『信任你的兄弟』。當你了解你的兄弟時，這是很容易實踐的事。但友誼會並非一直為你所熟知。或許曾有一段時間，你很難將信任託付給像友誼會這樣龐大的組織。~~然而，為了徹底領悟你內在的力量，人必須擁有踏上信任之火的勇氣！」")
    if not var_0001 then
        switch_talk_to(157)
        add_dialogue("「這是真的！信任正是我重獲自由的關鍵！」")
        hide_npc(157)
        switch_talk_to(250)
    end
    add_dialogue("「信任需要莫大的勇氣，而這份勇氣就存在於你自身之中。」")
    if not var_0002 then
        switch_talk_to(1)
        add_dialogue("Iolo 向你傾身靠過來。~~「我想我們聽得夠多了，不是嗎？」")
        var_0004 = ask_yes_no()
        if var_0004 then
            add_dialogue("「很好，我們走吧。」")
            return
        end
        add_dialogue("Iolo 深深嘆了口氣。")
        hide_npc(1)
        switch_talk_to(250)
    end
    add_dialogue("「但只要人能保持警覺，這個問題就不會困擾你。」")
    if not var_0003 then
        switch_talk_to(4)
        add_dialogue("「來吧，朋友，這些廢話聽夠了。酒錢算我的。」~~當你們走出大廳時，那位領袖的聲音依然喋喋不休地迴盪著。")
        return
    end
    return
end