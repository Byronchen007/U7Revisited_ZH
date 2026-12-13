--- 格式化石像鬼商店販售價格字串
function utility_shop_1052(P0, P1, P2, P3, P4)
    local suffix = (P0 and P0 ~= "") and P0 or ""
    return "欲售 " .. P3 .. " ，價格 " .. P1 .. " 枚金幣" .. suffix .. "。"
end
