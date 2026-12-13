-- Start weapon_vendor_0952.lua
local strings = {
    [0x0000] = "雙手斧",
    [0x000D] = "雙手劍",
    [0x001C] = "長劍",
    [0x0022] = "釘頭錘",
    [0x0027] = "匕首",
    [0x002E] = "飛斧",
    [0x003B] = "再看看",
    [0x0043] = "「閣下想買些什麼？」",
    [0x0064] = "「好吧。」",
    [0x006C] = "a ",
    [0x006F] = "",
    [0x0070] = "^",
    [0x0073] = " 這個價格閣下可願意買下？」",
    [0x0095] = "「成交！」",
    [0x009D] = "「閣下絕不可能帶得動這麼多東西！」",
    [0x00C5] = "「閣下的金幣不夠買這個！」",
    [0x00F0] = "「還需要別的東西嗎？」"
}
answers = {}
answer = nil
local debug = true
function log(...) if debug then print(...) end end

function weapon_vendor_0952(eventid, objectref)
    log("weapon_vendor_0952 called with objectref:", objectref, "eventid:", eventid)
    local items = {
        strings[0x0000], strings[0x000D], strings[0x001C], strings[0x0022],
        strings[0x0027], strings[0x002E], strings[0x003B]
    }
    local object_ids = {601, 602, 599, 659, 594, 593, 0}
    local prices = {70, 125, 70, 15, 12, 20, 0}
    local prefixes = {
        strings[0x006C], strings[0x006C], strings[0x006C], strings[0x006C],
        strings[0x006C], strings[0x006C], strings[0x006F]
    }
    local continue = true
    save_answers()
    answers = items
    log("Initial answers: ", table.concat(answers, ", "))

    while continue do
        add_dialogue(strings[0x0043])
        local choice = get_answer()
        if choice == 1 then
            add_dialogue(strings[0x0064])
            continue = false
        else
            local price = prices[choice]
            local object_id = object_ids[choice]
            local prefix = prefixes[choice]
            local result = buy_object(prefix, objectref, 1, price, items[choice])
            add_dialogue(strings[0x0070] .. result .. strings[0x0073])
            local buy_response = get_answer()
            buy_response = buy_object(prefix, object_id, 1, price, items[choice])
            if buy_response == 1 then
                add_dialogue(strings[0x0095])
            elseif buy_response == 2 then
                add_dialogue(strings[0x009D])
            elseif buy_response == 3 then
                add_dialogue(strings[0x00C5])
            end
        end
        add_dialogue(strings[0x00F0])
        continue = get_answer()
    end
    restore_answers()
    log("weapon_vendor_0952 completed")
end
-- End weapon_vendor_0952.lua