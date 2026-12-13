--- Best guess: Triggers a telepathic probe with narrative messages, hiding the NPC and altering game state, likely for a mystical quest event.
function object_darkcore_0990(eventid, objectref)
    local var_0000

    if eventid == 1 then
        if not get_flag(769) then
            set_flag(769, true)
            is_player_female()
            switch_talk_to(356)
            start_conversation()
            add_dialogue("你感覺彷彿有股力量正在探測你的心智，起初輕柔試探，隨後愈發強勢。塵封已久的記憶畫面在你眼前閃現，往昔的情感也隨之湧上心頭。某一刻，畫面停頓下來，你想起了「愛」、「太陽」、「雙月」與「死亡」這幾個詞語，接著當幻象推進至現今時，一股奇異的既視感席捲而來。畫面戛然而止，排山倒海般的力量將你吞沒。一道黑暗之牆轟然降下……")
            hide_npc(356)
            var_0000 = execute_usecode_array(356, {5, 2, 7947, 1, 17447, 8046, 1, 17447, 8045, 1, 17447, 7788})
            var_0000 = execute_usecode_array(objectref, {707, 8021, 5, 7719})
        else
            is_player_female()
            switch_talk_to(356)
            start_conversation()
            add_dialogue("你的心智瞬間遭到探查，隨即被棄如敝屣，令你感到有些不適，心頭滿是不祥的莫名預感。")
        end
    elseif eventid == 2 then
        fade_palette(1, 1, 12)
        var_0000 = execute_usecode_array(356, {8033, 1, 17447, 8044, 2, 17447, 8045, 3, 7719})
    end
    return
end