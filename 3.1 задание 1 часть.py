str_name = "Python Programming" #задаем переменную со строкой
print(str_name)
print(f"Длина строки {str_name} = {len(str_name)} символов") #считаем кол-во символов в строке
symbol_index = str_name[7]
print(f"Седьмой символ в {str_name} - {symbol_index}") #находим 7 символ в строке
symbol_index = str_name[-3], str_name[-2], str_name[-1] #переназываем переменную и находим 3 последних символа
print(f"Последние три символа: {symbol_index}")
print("gram" in str_name) #проверяем, есть ли gram в строке
