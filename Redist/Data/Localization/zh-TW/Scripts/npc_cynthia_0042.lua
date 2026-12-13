--- Best guess: Manages Cynthia's dialogue, handling Mint operations, tax council duties, gold exchange, and personal concerns about her husband James, with flag-based progression and inventory checks.
function npc_cynthia_0042(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(42)
        end
        add_dialogue("「日安，" .. get_lord_or_lady() .. ".\"")
        return
    end

    start_conversation()
    switch_talk_to(42)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(220) then
        add_answer("兌換")
    end
    if get_flag(175) then
        add_answer("James")
    end
    if not get_flag(171) then
        add_dialogue("你看到一位看起來樂於助人且幹練能幹的女子。")
        set_flag(171, true)
    else
        add_dialogue("「請問有什麼能為你效勞的嗎？」Cynthia 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我的名字是 Cynthia。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是鑄幣廠的出納員，同時也是不列顛尼亞稅務委員會的成員。」")
            add_answer({"不列顛尼亞稅務委員會", "鑄幣廠"})
        elseif answer == "鑄幣廠" then
            add_dialogue("「我們鑄幣廠負責儲存黃金、監督錢幣的鑄造，並精確核算王國可動用的資金，以支應農業、修築道路、開發潔淨水源、維護國民健康、修繕貴族領地、招募守衛民兵以及執行不列顛王的各項法令。」")
            remove_answer("鑄幣廠")
            add_answer({"守衛", "領地", "健康", "水源", "道路", "農業", "資金"})
        elseif answer == "不列顛尼亞稅務委員會" then
            add_dialogue("「不列顛尼亞稅務委員會負責稅款的核算、評估與徵收。如果你打算在不列顛尼亞賺取任何收入，你就必須拿好這份文件。」")
            var_0002 = add_party_items(true, 359, 12, 797, 1)
            if var_0002 then
                add_dialogue("「把它填妥，等到年底你回來繳稅時一併交回這裡。」")
            else
                add_dialogue("「你身上攜帶的東西太多了。等你的負重沒那麼沉時再回來，我再把文件交給你。」")
            end
            remove_answer("不列顛尼亞稅務委員會")
        elseif answer == "資金" then
            add_dialogue("「為了維持貨幣本位的穩定，我們也為持有大量黃金的人提供兌換服務。")
            add_dialogue("我們會依黃金的等值金額，發放王國內可流通的金幣給他們，再將收來的黃金鑄造成更多錢幣。所以正如你所見，這是個非常有效率的體系。」")
            set_flag(220, true)
            remove_answer("資金")
            add_answer({"體系", "兌換"})
        elseif answer == "農業" then
            add_dialogue("「相信你也一定清楚，那場幸好已在數年前結束的七年大旱，令王國多處農耕陷入困頓。這正是食物價格如此高昂的原因。不過若沒有皇家國庫的補貼，物價只會更加驚人。」")
            remove_answer("農業")
        elseif answer == "道路" then
            add_dialogue("「貨車的使用量日增，導致不列顛尼亞各地的許多道路迅速損毀。修築新路與維持既有道路的修繕需要耗費龐大資金。」")
            remove_answer("道路")
        elseif answer == "水源" then
            add_dialogue("「確保民眾擁有潔淨的飲水對王國而言至關重要，這需要定期開鑿新的水井來維持水源供應。」")
            remove_answer("水源")
        elseif answer == "健康" then
            add_dialogue("「過去兩百年間，不列顛尼亞的人口大幅增長，傳染病的風險也隨之攀升——例如那種會侵蝕銀蛇毒液服用者皮膚的神秘潰爛症。王國對治療師的需求因此急遽增加。」")
            remove_answer("健康")
        elseif answer == "領地" then
            add_dialogue("「各地領主與市長的官邸，皆由王國出資維護與資助。」")
            remove_answer("領地")
        elseif answer == "守衛" then
            add_dialogue("「軍事訓練是在 Serpent's Hold 進行的，守護不列顛尼亞各大城鎮的衛兵都在那裡受訓。這筆經費同樣由皇家國庫撥付。」")
            remove_answer("守衛")
        elseif answer == "體系" then
            add_dialogue("「這套體系不只適用於黃金，也涵蓋所有礦產。我們負責監督不列顛尼亞礦業公司開採出的珍貴礦石之買賣與兌換匯率。不過我們不經手寶石交易，城裡有位珠寶商專門處理那類業務。」")
            remove_answer("體系")
        elseif answer == "兌換" then
            var_0003 = get_schedule_type(get_npc_name(42))
            if var_0003 == 30 then
                add_dialogue("「你手上有想要兌換的黃金嗎？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    var_0005 = utility_party_has_items_1073(359, 359, 645, 1, 357)
                    var_0006 = utility_party_has_items_1073(359, 359, 646, 1, 357)
                    var_0007 = var_0005 or var_0006
                    if not var_0007 then
                        add_dialogue("「我看你身上並沒有金塊或金條。你擁有的黃金都已經是王國的流通金幣了，這方面我也愛莫能助。」")
                    else
                        add_dialogue("「我們可以將你的金塊與金條兌換成流通的金幣。每塊金塊可兌換十枚金幣，每條金條可兌換一百枚金幣。」")
                        var_0008 = count_objects(359, 359, 645, 357)
                        var_0009 = count_objects(359, 359, 646, 357)
                        var_000A = 10 * var_0008
                        var_000B = 100 * var_0009
                        var_000C = var_000A + var_000B
                        var_000D = add_party_items(true, 359, 359, 644, var_000C)
                        if not var_000D then
                            add_dialogue("「天哪，你根本拿不動這麼多金幣。請等你的行囊空出更多空間後再回來吧。」")
                        else
                            var_000E = remove_party_items(var_0008, 645, -359, -359)
                            var_000F = remove_party_items(var_0009, 646, -359, -359)
                            add_dialogue("「這兒是給你的 " .. var_000C .. " 枚金幣，作為兌換之用， " .. var_0000 .. "。感謝你的光臨。」")
                        end
                    end
                else
                    add_dialogue("「好吧，或許改天再談。」")
                end
            else
                add_dialogue("「請在白天的正常營業時間內前來鑄幣廠。」")
            end
            remove_answer("兌換")
        elseif answer == "James" then
            add_dialogue("「James 是我的丈夫，我非常擔心他。我知道他近來心情一直很鬱悶，也很討厭自己的工作。如果你有機會和他說話，請轉告他：儘管我們最近很少交談，但我心裡一直掛念著他，也依然關心著他。」")
            remove_answer("James")
            set_flag(146, true)
        elseif answer == "告辭" then
            break
        end
    end
    return
end