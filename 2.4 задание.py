scores = [75, 88, -10, 95, 100, -25, 89]
total_score = 0 #переменная для суммирования элементов массива
for score in scores: #пробегаем по массиву
    if score < 0: continue
    if score == 0: break #условия цикла
    else: total_score += score
    print(f'Добавлен балл: {score}')
print('Все данные успешно обработаны')
print(f"\nИтоговая сумма баллов: {total_score}")


scores = [75, 88, 95, 0, 100]
total_score = 0
for score in scores:
    if score < 0: continue
    if score == 0: break
    else: total_score += score
    print(f'Добавлен балл: {score}')
print('Все данные успешно обработаны')
print(f"\nИтоговая сумма баллов: {total_score}")
