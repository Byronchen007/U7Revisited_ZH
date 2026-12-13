--- 格式化商店價格提示字串（忽略英文單複數冠詞，輸出自然中文價格句式）
function utility_shop_1051(P0, P1, P2, P3, P4)
    local suffix = (P0 and P0 ~= "") and P0 or ""
    return P3 .. " 售價 " .. P1 .. " 枚金幣" .. suffix .. "。"
end
