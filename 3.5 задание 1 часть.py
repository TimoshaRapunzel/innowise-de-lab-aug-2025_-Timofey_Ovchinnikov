nums = [2, 7, 11, 15]
target = 9
for num in nums: #внешний цикл проходит по списку и выбирает значение для первой переменной
    for num2 in nums: #внутренний выбирает значение для второй переменной
        if num + num2 == target and num < num2: #условия для проверки равенства с таргетом и отсеивания ВСЕХ возможных вариантов
            print(nums.index(num), nums.index(num2))


nums = [3, 2, 4]
target = 6
for num in nums:
    for num2 in nums:
        if num + num2 == target and num < num2:
            print(nums.index(num), nums.index(num2))