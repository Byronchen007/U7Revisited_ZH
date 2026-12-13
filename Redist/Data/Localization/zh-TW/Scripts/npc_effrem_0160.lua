--- Best guess: Manages Effrem's dialogue in Moonglow, discussing his stay-at-home role and wife Jillian, with gender-specific responses.
function npc_effrem_0160(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid == 1 then
        switch_talk_to(160)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = "聖者"
        var_0003 = is_player_female()
        var_0004 = false
        var_0005 = npc_id_in_party(159)
        if var_0003 then
            var_0006 = "女子"
            var_0007 = "她"
        else
            var_0006 = "男子"
            var_0007 = "他"
        end
        if not get_flag(500) then
            var_0008 = var_0000
        else
            var_0008 = var_0001
        end
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(514) then
            add_dialogue("你看見一名抱著男嬰的男子，臉上帶著酸楚的神情。一見到你，他的臉色頓時亮了起來。")
            set_flag(514, true)
        else
            add_dialogue("「又見面了， " .. var_0008 .. "。我還是一如既往地待在這裡照顧小 Mikhail。」Effrem 苦著臉說道。")
        end
        while true do
            start_conversation()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Effrem， " .. var_0001 .. "。我只不過是 Moonglow 的一名普通居民罷了。」")
                if not get_flag(500) then
                    add_dialogue("「請問你叫什麼名字？」")
                    var_0009 = utility_select_option_string_1035(var_0001, var_0002, var_0000)
                    if var_0009 == var_0000 then
                        add_dialogue("「你好， " .. var_0000 .. "。」他轉向嬰兒。「來，跟 " .. var_0000 .. " 說聲『你好』吧，Mikhail。」")
                        set_flag(500, true)
                    elseif var_0009 == var_0001 then
                        add_dialogue("「好吧， " .. var_0001 .. "，既然你希望別人這樣稱呼你。」他看著懷裡的嬰兒。「這位 " .. var_0006 .. " 可真是目中無人， " .. var_0007 .. " 難道不是嗎，Mikhail？」")
                    elseif var_0009 == var_0002 then
                        add_dialogue("「啊哈，你說你是聖者啊。隨你怎麼想吧……」他轉向嬰兒。「眼前這位可憐人想當聖者呢。可惜世上只有一位聖者，對吧，Mikhail？」")
                    end
                    remove_answer("姓名")
                    add_answer({"Moonglow", "Mikhail"})
                end
            elseif answer == "職業" then
                add_dialogue("「我嗎？我沒有工作。沒有像我妻子那樣正經的工作。我整天做的就是待在這兒照看我的小 Mikhail。」他轉頭看著嬰兒，用哄小孩的語氣說道：「是呀，爸爸照顧你，對不對呀？對呀，是爸爸在照顧你呢。」他親了親小男孩，接著抬頭看向你，顯得有些尷尬。「我剛才說到哪兒了？哦，對了。我整天就只是照顧這孩子。我真正該做的是出去工作，而不是待在家裡。那才該是 Jillian 的分內事。待在家裡照顧家室的是她，不該是我。」")
                if not var_0004 then
                    add_answer("Jillian")
                end
            elseif answer == "Mikhail" then
                add_dialogue("「這是我兒子的名字。挺好聽的，對吧？」")
                remove_answer("Mikhail")
            elseif answer == "Jillian" or answer == "妻子" then
                add_dialogue("「我妻子？Jillian 嗎？她是位學者，而且相當優秀。倒不是說我就做不好。我本來也行，甚至能做得更好。不過現在爭論這些也沒意義了。就算我沒有職業，她也算是有份差事。但我還是該有份工作才對。你說是不是啊， " .. var_0001 .. "？這可不是男人該做的事。像這樣待在家裡帶小孩，簡直太丟臉了！」")
                if var_0005 then
                    second_speaker(159, 0, "「哎呀，Effrem！小 Mikhail 出生時我們說好了什麼，你心裡再清楚不過了。說出這種胡話，你真該感到羞愧才是。」")
                    add_dialogue("他縮起肩膀，神情顯得十分窘迫羞愧。")
                end
                remove_answer({"Jillian", "妻子"})
                var_0004 = true
            elseif answer == "Moonglow" then
                add_dialogue("「Moonglow 嗎？」他聳聳肩，「這座城鎮還算不錯，只是近來顯得有些太擁擠了。聽說從前 Moonglow 還跟 Lycaeum 分開的時候，這兒是個更宜人的地方，也小巧得多。現在這裡太大了，實在很難真正去認識什麼人。倒不是說我有多大的機會去交際啦，畢竟我還得待在家裡照顧兒子。」他低頭看著男嬰，微笑著輕輕撓了撓寶寶的鼻子。")
                if not var_0004 then
                    add_answer("妻子")
                end
                remove_answer("Moonglow")
            elseif answer == "告辭" then
                if is_player_female() then
                    add_dialogue("「這麼快就要走了？好啊，把我跟寶寶獨自丟下吧。走吧，丟下我吧，就跟我妻子一樣！」")
                else
                    add_dialogue("「這麼快就要走了？啊，沒關係的， " .. var_0001 .. "。我理解，你還有真正的大丈夫要事得去辦呢。」")
                end
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(160)
    end
    return
end