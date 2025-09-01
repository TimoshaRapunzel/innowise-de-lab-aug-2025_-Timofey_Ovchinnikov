prices = [1000, 3499, 250]
nds = 0.20
def add_vat(a): #создаем функцию с одним возможным параметром
    for price in prices:
        nds_price = price + price * nds #создаем переменную, которая принимает в себя расчет ндс'а
        print(nds_price)
add_vat(prices) #вызываем функцию с аргументом prices