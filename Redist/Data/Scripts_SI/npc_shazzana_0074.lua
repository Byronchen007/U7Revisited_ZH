--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=74, Shazzana)
function npc_shazzana_0074(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(74)
        start_conversation()
        add_dialogue("「我們鎮上最近沒什麼陌生人。讓我自我介紹一下。我是 Shazzana ，獵豹( Leopards )的一名騎士。」")
        add_dialogue("「我不是個會把時間浪費在廢話上的人。你找我有什麼事，騎士？」")
        add_answer({"Pomdirgun", "Simon", "神秘的水手", "職責", "最好的", "訓練", "獵豹", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Pomdirgun" then
                add_dialogue("「你殺了哥布林國王 Pomdirgun 。太棒了！」")
                remove_answer("Pomdirgun")
            elseif answer == "Simon" then
                add_dialogue("「我了解是你查出我們鎮上的叛徒是 Simon 。我確定你已經妥善處理了他。」")
                remove_answer("Simon")
            elseif answer == "神秘的水手" then
                add_dialogue("「你說的那個神秘水手是一個名叫 Deadeye 的海盜。我們在比武場進行了騎士般的戰鬥，並在其他地方進行了更深奧的肉搏戰。他非常…有趣。」")
                add_dialogue("「不久前有一個非常奇怪的男人來到鎮上。他說他叫巴特林。他要我為他工作。但我感覺我不能信任他，所以我拒絕了。」")
                remove_answer("神秘的水手")
            elseif answer == "職責" then
                add_dialogue("「這關你什麼事？如果你想和我一起訓練，中午在比武場見。」")
                add_dialogue("「如果不想，那就走你的路。」")
                add_dialogue("「我是這個鎮上最好的戰士之一。這就是為什麼所有的騎士都渴望接受我的訓練。」")
                add_dialogue("「我比任何活著的男人或女人都更努力地戰鬥。我通常會贏，但當我沒有贏時，勝利者知道他們經歷了一場極其激烈的戰鬥。」")
                remove_answer("職責")
            elseif answer == "最好的" then
                add_dialogue("「很少有人能與我匹敵！秘訣在於控制自己。一個在戰鬥中發脾氣的騎士就是一個被擊敗的騎士。」")
                add_dialogue("「巨熊說力量是關鍵。嗯，我可以在那些肌肉發達的野獸反應過來之前進行打擊！」")
                add_dialogue("「野狼為他們的狡猾感到自豪。傻瓜！在我令人眼花撩亂的劍擊下，他們根本無法思考。」")
                add_dialogue("「既然你質疑我的技巧，我向你發起比賽的挑戰。你接受嗎？」")
                remove_answer("最好的")
            elseif answer == "訓練" then
                add_dialogue("「我教導戰鬥的藝術。我的技巧是基於動作的敏捷和準確性。如果你中午在比武場，我可以和你對練。」")
                add_dialogue("「我確信我也能教你的朋友一兩手…」")
                add_dialogue("「你是在說我嗎？」")
                add_dialogue("「我相信她是在說你！」")
                remove_answer("訓練")
            elseif answer == "獵豹" then
                add_dialogue("「野狼和巨熊充滿了夢想。我們獵豹是現實的。我們只活在當下。」")
                remove_answer("獵豹")
            else
                break
            end
        end
        end_conversation()
    end
end
