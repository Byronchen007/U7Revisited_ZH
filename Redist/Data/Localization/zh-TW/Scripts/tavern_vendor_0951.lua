-- Start tavern_vendor_0951.lua
local strings = {
    [0x0000] = "麥酒",
    [0x0004] = "葡萄酒",
    [0x0009] = "蛋糕",
    [0x000E] = "銀葉",
    [0x0019] = "鱒魚",
    [0x001F] = "蜂蜜酒",
    [0x0024] = "麵包",
    [0x002A] = "羊肉",
    [0x0031] = "再看看",
    [0x003A] = " （一瓶）",
    [0x004A] = " （一瓶）",
    [0x005A] = " （一塊）",
    [0x0069] = " （一份）",
    [0x007A] = " （一份）",
    [0x008B] = " （一瓶）",
    [0x009B] = " （一條）",
    [0x00A9] = " （一份）",
    [0x00BB] = "「你想點些什麼？」",
    [0x00D5] = "「好吧。」",
    [0x00DD] = "「我很遺憾地告訴你，本小店今後再也無法向尊貴的顧客們供應銀葉了。為我供貨這道珍饈的夥伴再也取得不了原料。實在萬分抱歉， ",
    [0x01C2] = ".\"",
    [0x01C5] = "^",
    [0x01C8] = " 這價格很公道，不是嗎？」",
    [0x01EB] = "「你想要幾份？」",
    [0x0209] = "「成交！」",
    [0x0211] = "「你不可能帶得動那麼多東西！」",
    [0x0239] = "「你身上的金幣不夠買那個！」",
    [0x0264] = "「還想要點些別的嗎？」"
}
answers = {}
answer = nil
local debug = true
function log(...) if debug then print(...) end end

function tavern_vendor_0951(eventid, objectref)
    log("tavern_vendor_0951 called with objectref:", objectref, "eventid:", eventid)
    local items = {
        strings[0x0000], strings[0x0004], strings[0x0009], strings[0x000E],
        strings[0x0019], strings[0x001F], strings[0x0024], strings[0x002A], strings[0x0031]
    }
    local object_ids = {616, 616, 377, 377, 377, 616, 377, 377, 0}
    local prices = {3, 5, 5, 31, 12, 0, 1, 8, -359}
    local suffixes = {
        strings[0x003A], strings[0x004A], strings[0x005A], strings[0x0069],
        strings[0x007A], strings[0x008B], strings[0x009B], strings[0x00A9], ""
    }
    local continue = true
    save_answers()
    answers = items
    log("Initial answers: ", table.concat(answers, ", "))

    while continue do
        add_dialogue( strings[0x00BB])
        local choice = get_answer()
        if choice == 1 then
            add_dialogue(strings[0x00D5])
            continue = false
        elseif choice == 6 and not get_flag(0x012B) then
            add_dialogue(strings[0x00DD] .. (get_player_name() or "聖者") .. strings[0x01C2])
        else
            local price = prices[choice]
            local object_id = object_ids[choice]
            local suffix = suffixes[choice]
            local result = buy_object(suffix, object_id, 1, price, items[choice])
            add_dialogue(strings[0x01C5] .. result .. strings[0x01C8])
            local buy_response = get_answer()
            if price == 377 then
                add_dialogue(strings[0x01EB])
                buy_response = buy_object(suffix, object_id, math.random(1, 20), price, items[choice])
            else
                buy_response = buy_object(suffix, object_id, 1, price, items[choice])
            end
            if buy_response == 1 then
                add_dialogue(strings[0x0209])
            elseif buy_response == 2 then
                add_dialogue(strings[0x0211])
            elseif buy_response == 3 then
                add_dialogue(strings[0x0239])
            end
        end
        add_dialogue(strings[0x0264])
        continue = get_answer()
    end
    restore_answers()
    log("tavern_vendor_0951 completed")
end
-- End tavern_vendor_0951.lua