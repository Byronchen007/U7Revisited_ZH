--- Best guess: Handles dialogue with a Wisp (Xorinia) for trading Alagner's notebook for information about the Time Lord and the Guardian's Black Gate.
function npc_guard_0256(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 0 then
        abort()
    end
    var_0000 = get_party_members()
    var_0001 = get_schedule_type(get_npc_name(objectref)) --- Guess: Gets schedule
    switch_talk_to(256)
    if var_0001 ~= 3 then
        add_dialogue("鬼火沒有回應。")
        abort()
    end
    add_answer({"告辭", "職業", "姓名"})
    var_0002 = utility_party_has_items_1073(359, 2, 642, 1, 357) --- Guess: Checks inventory items
    if var_0002 then
        add_answer("筆記本")
    end
    if not get_flag(304) then
        add_answer("時間領主")
    end
    if not get_flag(336) then
        add_dialogue("一團光球向你靠近。")
        add_dialogue("「『你』並非名為『Trellek』的個體。『你』以稱為『森靈』的物種之方式呼喚。『Xorinia』原本預期的是個體『Trellek』。")
        add_dialogue("「但這並不重要。根據『我』所掌握的資訊，『我』眼前的這個本地顯化體，正是名為『聖者』的個體。")
        add_dialogue("鬼火明亮地閃爍了一兩秒。")
        add_dialogue("「『Xorinia』希望能與人類個體交換資訊。」")
        set_flag(336, true)
        utility_set_party_quest_prop8_1041(500) --- Guess: Triggers quest event
    else
        add_dialogue("「又一次，一個本地顯化體向 Xorinite 維度發出訊息。」")
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            add_dialogue("「極高的機率顯示，來自 Xorinite 維度的顯化體會被稱為『人類』的個體稱作『鬼火』。而 Xorinite 維度的其他顯化體也稱呼我為『Xorinia』。」")
            remove_answer("姓名")
            add_answer("鬼火")
        elseif var_0003 == "鬼火" then
            add_dialogue("「自從 Xorinite 顯化體發現這個維度以來，人類個體便一直使用這個標籤來稱呼來自 Xorinite 維度的顯化體。另一個常見的稱呼是『磷火』。」")
            add_dialogue("「前述資訊樣本為免費提供。通常獲取資訊是需要付費的。」")
            remove_answer("鬼火")
        elseif var_0003 == "資訊" then
            add_dialogue("「Undrian 議會正在尋找關於某位名為『Alagner』之個體的資訊。『你』有途徑取得這份資訊。『我』則擁有『你』正在尋找之某個個體的資訊。Undrian 議會提議進行一筆交易。」")
            remove_answer("資訊")
            add_answer({"交易", "Alagner", "Undrian 議會"})
        elseif var_0003 == "Undrian 議會" then
            add_dialogue("「議會代表著『你們』語言中所定義的『政府』。」")
            remove_answer("Undrian 議會")
        elseif var_0003 == "職業" then
            add_dialogue("「『Xorinia』是不同位面與維度之間的資訊傳導者。『Xorinia』亦負責編錄對 Xorinite 社群成長而言不可或缺的資訊。『你』擁有可能對『我』極具價值的資訊，而『我』也掌握著『你』想要的資訊。」")
            add_answer("資訊")
        elseif var_0003 == "Alagner" then
            add_dialogue("「Undrian 議會掌握的資訊顯示，在『你們』的維度中有一位人類個體被譽為『不列顛尼亞最智者』。此個體名為『Alagner』，居住在『你們』的聚落『New Magincia』。這位『Alagner』擁有一件他稱之為『筆記本』的物品。那本『筆記本』是一份資訊的彙編。」")
            remove_answer("Alagner")
        elseif var_0003 == "交易" then
            add_dialogue("「『我』想要吸收 Alagner 的『筆記本』中的資訊。若『你』將那本『筆記本』帶到此處，Undrian 議會便會釋出對『你』有用的資訊。『你』同意這筆交易嗎？」")
            set_flag(307, true)
            var_0004 = select_option()
            if var_0004 then
                add_dialogue("「『Xorinia』認可『你』的用處。『我』將會留在此處。人類個體會將『我』目前的活動稱之為『等待』。」")
            else
                add_dialogue("「『Xorinia』察覺到『你』的敵意。若『你』重新審視『你』的決定並打算改變心意，『我』仍會留在此處。」")
                set_schedule_type(20, objectref) --- Guess: Sets object behavior
                abort()
            end
            remove_answer("交易")
        elseif var_0003 == "時間領主" then
            if not get_flag(307) then
                add_dialogue("「名為『時間領主』的個體請求與『你』會面。在『我』能向『你』提供更多相關資訊之前，『我』必須先提出一筆交易。」")
                add_answer("資訊")
            else
                add_dialogue("「名為『時間領主』的個體是來自時空維度的存在。Xorinite 維度與『時間領主』之間的通訊，已持續了『人類』所稱的『數個世紀』之久。」")
            end
            remove_answer("時間領主")
        elseif var_0003 == "筆記本" then
            add_dialogue("「『Xorinia』歡迎人類個體的到來。『你』帶來了物品『筆記本』。『我』現在將吸收其中所含的資訊。」")
            add_dialogue("鬼火明亮地閃耀了幾秒鐘。筆記本依然留在你的身上。")
            add_dialogue("「『我』已完成對該資訊的吸收。『你』現在可以將物品『筆記本』歸還給個體『Alagner』了。」")
            add_dialogue("「現在，開始進行資訊交換與訊息傳遞。」")
            set_flag(343, true)
            utility_set_party_quest_prop8_1041(700) --- Guess: Triggers quest event
            remove_answer("筆記本")
            add_answer({"訊息", "交換"})
        elseif var_0003 == "訊息" then
            add_dialogue("「『Xorinia』必須向『你』傳達一則訊息。名為『時間領主』的個體請求與『你』會面。『時間領主』正被困在名為靈性神殿的位面中。『你』可以在位於『你』正『西北方』的位置使用『你』的物品『月之寶珠』來抵達『他』那裡。」")
            set_flag(308, true)
            remove_answer("訊息")
            add_answer("時間領主")
        elseif var_0003 == "交換" then
            add_dialogue("「現在提供『你』所尋求的資訊。這個名為『不列顛尼亞』的維度正遭到一個稱為『守護者』的個體之攻擊。」")
            add_dialogue("「『守護者』居住在另一個維度。『Xorinia』有時會與該個體進行資訊交易。『你』想了解更多關於『守護者』的事嗎？」")
            var_0004 = select_option()
            if var_0004 then
                add_dialogue("「『Xorinia』已消化關於『守護者』的資訊，並可陳述以下事實：」")
                add_dialogue("「『守護者』具備人類個體貼上『虛榮』、『貪婪』、『自我中心』與『惡毒』等標籤的特質。『守護者』仰賴權力與支配為生。『守護者』從征服其他世界中獲取『愉悅』。他的感官器官如今正聚焦於這個名為『不列顛尼亞』的維度。」")
                add_dialogue("「『守護者』正試圖透過一種人類個體稱之為『月之門』的物品進入這個維度。這座『月之門』既非『紅色』亦非『藍色』的『月之門』——據『Xorinia』所知，那才是此物品的標準形態。『守護者』正在建造一座『黑色』的『月之門』。」")
                remove_answer("交換")
                add_answer("黑月之門")
            else
                add_dialogue("「『Xorinia』一向回應免費資訊。交易完成。」")
            end
            remove_answer("交換")
        elseif var_0003 == "黑月之門" then
            add_dialogue("「當名為『天體連珠』的現象下一次發生時，『黑月之門』便會完全運作。」")
            add_dialogue("「儘管『Xorinia』通常不會試圖影響其他顯化體的行動，『Xorinia』仍要警告『你』：一旦『守護者』進入這個維度，這將是名為『不列顛尼亞』的維度之終結。『守護者』在『他』自身的維度中便極為強大，而在『你們』的維度裡，『他』將會勢不可擋。」")
            add_dialogue("「Undrian 議會衷心希望這份資訊有所助益。交易完成。」")
            set_flag(295, true)
            remove_answer("黑月之門")
        elseif var_0003 == "告辭" then
            break
        end
    end
    add_dialogue("「『Xorinia』隨時歡迎進行資訊交換。再會。」")
    set_schedule_type(20, objectref) --- Guess: Sets object behavior
end