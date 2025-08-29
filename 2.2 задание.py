print('Введите число для обратного отсчета:')
number = int(input()) #пользовательское число
for i in range(number, 0, -1): #цикл с шагом минус один до нуля
    print(f'{i}...')
print('Go!')