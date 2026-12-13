-- Start armor_vendor_0953.lua
local strings = {
    [0x0000] = "羽飾頭盔",
    [0x000D] = "板甲護腿",
    [0x001C] = "板甲",
    [0x0029] = "大頭盔",
    [0x0034] = "護手",
    [0x003E] = "鎖甲護腿",
    [0x004D] = "鎖子甲",
    [0x005A] = "鎖甲頭巾",
    [0x0065] = "再看看",
    [0x006D] = "a ",
    [0x0070] = "",
    [0x0071] = "",
    [0x0072] = "a ",
    [0x0075] = "",
    [0x0076] = "",
    [0x0077] = "",
    [0x0078] = "a ",
    [0x007B] = "",
    [0x007C] = "",
    [0x007D] = " 每副",
    [0x0089] = "",
    [0x008A] = "",
    [0x008B] = " 每副",
    [0x0097] = " 每副",
    [0x00A3] = "",
    [0x00A4] = "",
    [0x00A5] = "",
    [0x00A6] = "「閣下想買些什麼？」",
    [0x00C7] = "「好的。」",
    [0x00CF] = "^",
    [0x00D2] = " 這價錢你能接受嗎？」",
    [0x00E8] = "「成交！」",
    [0x00F0] = "「你根本帶不動那麼多東西！」",
    [0x0118] = "「你的金幣不足以購買此物！」",
    [0x0143] = "「還需要其他東西嗎？」"
}
answers = {}
answer = nil
local debug = true
function log(...) if debug then print(...) end end

function armor_vendor_0953(eventid, objectref)
    log("armor_vendor_0953 called with objectref:", objectref, "eventid:", eventid)
    local items = {
        strings[0x0000], strings[0x000D], strings[0x001C], strings[0x0029],
        strings[0x0034], strings[0x003E], strings[0x004D], strings[0x005A], strings[0x0065]
    }
    local object_ids = {542, 576, 573, 541, 580, 575, 571, 539, 0}
    local prices = {60, 120, 300, 150, 20, 50, 100, 80, 0}
    local prefixes = {
        strings[0x006D], strings[0x0070], strings[0x0071], strings[0x0072],
        strings[0x0075], strings[0x0076], strings[0x0077], strings[0x0078], strings[0x007B]
    }
    local suffixes = {
        strings[0x007C], strings[0x007D], strings[0x0089], strings[0x008A],
        strings[0x008B], strings[0x0097], strings[0x00A3], strings[0x00A4], strings[0x00A5]
    }
    local continue = true
    save_answers()
    answers = items
    log("Initial answers: ", table.concat(answers, ", "))

    while continue do
        add_dialogue(strings[0x00A6])
        local choice = get_answer()
        if choice == 1 then
            add_dialogue(strings[0x00C7])
            continue = false
        else
            local price = prices[choice]
            local object_id = object_ids[choice]
            local prefix = prefixes[choice]
            local suffix = suffixes[choice]
            local result = buy_object(prefix, objectref, 1, price, items[choice])
            add_dialogue(strings[0x00CF] .. result .. strings[0x00D2])
            local buy_response = get_answer()
            buy_response = buy_object(prefix, objectref, 1, price, items[choice])
            if buy_response == 1 then
                add_dialogue(strings[0x00E8])
            elseif buy_response == 2 then
                add_dialogue(strings[0x00F0])
            elseif buy_response == 3 then
                add_dialogue(strings[0x0118])
            end
        end
        add_dialogue(strings[0x0143])
        continue = get_answer()
    end
    restore_answers()
    log("armor_vendor_0953 completed")
end
-- End armor_vendor_0953.lua