def stock_picker(prices)
    best_profit = 0
    best_sell_date = 0
    best_buy_date = 0
    prices.each_with_index do |buy_price , buy_date|
        prices.each_with_index do |sell_price , sell_date|
            if sell_date > buy_date
                profit = sell_price - buy_price
                if profit > best_profit 
                    best_profit = profit 
                    best_buy_date = buy_date
                    best_sell_date = sell_date
                end
            end
        end
    end
   [best_buy_date, best_sell_date]
end

p stock_picker([17,3,6,9,15,8,6,1,10])