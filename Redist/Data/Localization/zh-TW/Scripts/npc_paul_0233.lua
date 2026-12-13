--- Best guess: Manages Paul's dialogue — actor organizing the Passion Play about The Fellowship
--- (ticket sales + scheduling). Conversation loop matches npc_gargan_0021.lua.
function npc_paul_0233(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0009, var_000A, var_000B, var_000C

    --- True if the actor exists (and, when possible, is near the Avatar).
    --- Note: original decompile used npc_id_in_party(234/235), which is wrong —
    --- Meryl/Dustin are never party members.
    local function actor_ready(npc_id)
        local npc = get_npc_name(npc_id)
        if not npc then
            return false
        end
        local ok, sched = pcall(get_schedule_type, npc)
        if ok and sched ~= nil and sched ~= 29 then
            return false
        end
        if get_npc_object_id and is_near_object then
            local obj_id = get_npc_object_id(npc_id)
            if obj_id and obj_id >= 0 then
                return is_near_object(0, obj_id, 24)
            end
        end
        return true
    end

    start_conversation()
    if eventid == 1 then
        switch_talk_to(233)
        var_0000 = get_schedule_type(get_npc_name(233))
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(696) then
            add_dialogue("你看到一名年輕的藝人正朝你招手。")
            set_flag(696, true)
        else
            add_dialogue("「有什麼事嗎？」Paul 問道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Paul。我的兩位夥伴分別是 Meryl 和 Dustin。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我們正在演出一場關於友誼會的受難劇。觀賞票價每人只需 2 枚金幣。如果你想看我們演出，請儘管告訴我。」")
                add_answer({"演出", "友誼會", "受難劇"})
            elseif answer == "受難劇" then
                add_dialogue("「受難劇是一種在舞台上演出的道德寓言劇。」")
                remove_answer("受難劇")
            elseif answer == "友誼會" then
                add_dialogue("「直接觀賞這齣戲會比口頭解釋清楚得多。」")
                remove_answer("友誼會")
            elseif answer == "演出" then
                if var_0000 ~= 29 then
                    add_dialogue("「很抱歉，我們現在正值休息時間。請在正常演出時段再回到舞台區來吧。」")
                    remove_answer("演出")
                else
                    add_dialogue("「你想觀賞我們的受難劇嗎？」")
                    if ask_yes_no() then
                        var_0001 = actor_ready(234) -- Meryl
                        var_0002 = actor_ready(235) -- Dustin
                        if var_0001 and var_0002 then
                            var_0003 = get_party_members() or {}
                            var_0004 = #var_0003
                            if var_0004 < 1 then
                                var_0004 = 1
                            end
                            local cost = var_0004 * 2
                            var_0005 = get_party_gold()
                            if var_0005 >= cost then
                                var_0009 = remove_party_items(true, 359, 359, 644, cost)
                                add_dialogue("Paul 收下你的金幣。「多謝惠顧。請隨意找個舒適的位置坐下，我們這就開始演出。」")
                                clear_answers()
                                -- Play queues into this conversation; then we exit the answer loop.
                                utility_ship_0967()
                                return
                            else
                                add_dialogue("「哎呀。恐怕你身上的金幣不夠支付這場演出的費用。希望改天還有機會。」")
                                remove_answer("演出")
                            end
                        else
                            add_dialogue("「真抱歉。看來我的幾位劇團夥伴目前都不在。這場受難劇暫時停演了。」")
                            remove_answer("演出")
                        end
                    else
                        add_dialogue("「那麼，希望改天再會了。」")
                        remove_answer("演出")
                    end
                end
            elseif answer == "告辭" then
                add_dialogue("這名演員向你鞠了一躬。")
                clear_answers()
            end
        end
    elseif eventid == 0 then
        var_000A = get_schedule_time() -- part of the day (0-7)
        var_0000 = get_schedule_type(get_npc_name(233))
        if var_0000 == 29 then
            var_000B = random2(4, 1)
            if var_000B == 1 then
                var_000C = "「快來看受難劇喔！」"
            elseif var_000B == 2 then
                var_000C = "「友誼會隆重呈獻……」"
            elseif var_000B == 3 then
                var_000C = "「快來觀賞受難劇！」"
            elseif var_000B == 4 then
                var_000C = "「包君滿意的精彩演出！」"
            end
            bark(233, var_000C)
        else
            utility_npc_random_bark_1070(233)
        end
    end
end
