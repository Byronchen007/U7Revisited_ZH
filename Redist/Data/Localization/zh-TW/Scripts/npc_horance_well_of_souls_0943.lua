--- Best guess: Advances Horance's Well of Souls quest dialogue, checking party members and flags to guide the player toward finding a sacrificial spirit.
function npc_horance_well_of_souls_0943()
    start_conversation()
    local var_0001, var_0002, var_0003

    switch_talk_to(141, 1)
    if not npc_id_in_party(147) then
        add_dialogue("「遇到什麼麻煩了嗎？這項任務讓你感到棘手了嗎？」")
        var_0001 = ask_yes_no()
        if not var_0001 then
            add_dialogue("「那麼，我建議你趕緊完成任務，以免在事成之前，井中的靈魂便已消逝。」")
            return
        else
            add_dialogue("「你找不到鎮上的亡魂嗎？」")
            var_0002 = ask_yes_no()
            if not var_0002 then
                add_dialogue("「那麼，我建議你趕快行動，以免井中的靈魂消逝。」")
                return
            else
                add_dialogue("「啊，那你能回來真是太好了。市長認識鎮上大多數的居民，能為你講述他們的事。」")
                return
            end
        end
    elseif not get_flag(419) then
        add_dialogue("「很好，現在你必須帶著市長前往靈魂之井，而且他必須出於自由意志踏入井中。只要他這麼做，島上與井中的所有靈魂便能獲得自由，踏上各自應許的歸宿。遺憾的是，Forsythe 市長將會從此永遠消逝。」")
        var_0003 = npc_id_in_party(147)
        if var_0003 then
            add_dialogue(" 他哀傷地望著那位幽靈紳士。")
        end
        add_dialogue("*")
    elseif not get_flag(427) then
        utility_shop_0945()
    else
        npc_horance_post_quest_0946()
    end
    return
end