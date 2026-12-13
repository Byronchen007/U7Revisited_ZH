--- Best guess: Manages a training session with Lucky, teaching sleight-of-hand tricks and potentially increasing intelligence, with gold and experience checks.
---@param training_cost integer The gold cost for the training session
---@param max_stat_value integer The maximum stat value allowed for training
function utility_training_lucky_sleight_0950(training_cost, max_stat_value)
    local var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011

    var_0002 = utility_select_party_member_for_training_1056()
    if var_0002 == 0 then
        return
    end
    var_0003 = 1
    var_0004 = utility_check_training_okay_1058(var_0003, var_0002, training_cost, max_stat_value)
    if var_0004 == 0 then
        add_dialogue("「啊！但你現在還沒有足夠的實戰經驗來跟我受訓！去歷練一下人生，過陣子再來吧。」")
        return
    elseif var_0004 == 1 then
        var_0005 = get_party_gold()
        add_dialogue("你把金幣聚攏數了數，發現你總共有 " .. var_0005 .. " 枚金幣。")
        if var_0005 < training_cost then
            add_dialogue("「嗯，你的金幣好像不太夠呢。也許你可以去賭場贏點戰利品，然後再回來！」")
            return
        end
    elseif var_0004 == 2 then
        add_dialogue("「你的天賦已經跟我一樣高了！不需要我的指導啦！」")
        return
    end
    var_0006 = remove_party_items(true, 359, 359, 644, training_cost)
    add_dialogue("你支付了 " .. training_cost .. " 枚金幣，訓練課程隨即開始。")
    add_dialogue("Lucky 掏出一副紙牌、三個海貝殼與一顆小石子，還有一對骰子。這名海盜依序拿起每樣道具，開始展示各種運用手法。他示範了如何從牌堆底下發牌，以及如何做假洗牌。接著用貝殼和石子展示閃電般的手法，把石子藏在其中一個絕不可能被猜到的貝殼底下。最後，他示範如何用唾液加重骰子的一側，讓它們總是擲出好運的點數。")
    -- The picker returns -356 for the Avatar (original 0x8B6: v02 == -356).
    if var_0002 == -356 then
        var_0007 = utility_party_has_items_1073(0, 359, 955, 1, 357)
        if var_0007 then
            var_0008 = "高興地把你的生命十字架還給你，它剛才 "
            var_0009 = "不知怎麼就從你的脖子上滑落，時間正好是在 "
            var_0010 = "這場課程期間。"
        else
            var_0008 = "高興地伸出手想與你握手， "
            var_0009 = "但當你準備握上去時， "
            var_0010 = "卻又迅速將手抽了回去。"
        end
        add_dialogue("訓練課程結束後，Lucky " .. var_0008 .. var_0009 .. var_0010)
    end
    var_0011 = utility_get_training_level_1040(2, var_0002)
    if var_0011 < 30 then
        utility_init_training_2_7_1046(1, var_0002)
    end
    return
end