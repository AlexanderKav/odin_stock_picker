def stock_picker(prices)
  lowest_price = Float::INFINITY
  
  best_value = 0

  indexes =[]
  prices.each_with_index do |price_to_buy, index|
    highest_price = 0
    if price_to_buy < lowest_price
      lowest_price = price_to_buy
    end
    prices.each_with_index do |price_to_sell, index2|
      if index2 <= index
          next
      else
        if price_to_sell > highest_price
            highest_price = price_to_sell
        end
        temp = highest_price - lowest_price
        if  temp > best_value
            best_value =  temp
            indexes[0] = prices.index(lowest_price)
            indexes[1] = prices.index(highest_price)
        end
      end
      end
    end
puts best_value
puts indexes.inspect
end

#prices = [100,17,3,6,9,15,8,6,1,10]
prices = [20,1,2,3,55,46,4,77,0,5,5,6,7,21,100,0]
stock_picker(prices)
